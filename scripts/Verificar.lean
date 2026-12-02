import LeanGaia

/-!
# Verificación de las pruebas

Se corre con `lake env lean scripts/Verificar.lean` (lo hace la CI). Falla si
algún teorema de `LeanGaia.Pruebas.*`:

- usa un axioma fuera de `propext`, `Classical.choice` y `Quot.sound`
  (atrapa `sorry`, `axiom` y `native_decide` aunque estén escondidos), o
- no prueba directamente un enunciado: su tipo tiene que ser una constante
  `Nombre : Prop` definida en un módulo `LeanGaia.Enunciados.*`.

Si `LEAN_GAIA_CATALOGO` contiene una ruta, escribe allí el inventario JSON
una vez que pasan los controles. Lo consume `scripts/hoja_de_ruta.py`.
-/

open Lean Elab Command

namespace LeanGaia.Verificar

def axiomasPermitidos : List Name := [``propext, ``Classical.choice, ``Quot.sound]

def moduloDe (env : Environment) (n : Name) : Option Name :=
  env.getModuleIdxFor? n |>.map fun i => env.header.moduleNames[i.toNat]!

def esDe (prefijo : Name) (m : Name) : Bool := prefijo.isPrefixOf m

structure Declaracion where
  nombre : String
  archivo : String
  deriving ToJson

structure Prueba extends Declaracion where
  objetivo : String
  deriving ToJson

structure Catalogo where
  enunciados : Array Declaracion := #[]
  pruebas : Array Prueba := #[]
  deriving ToJson

def declaracion (n m : Name) : Declaracion :=
  ⟨n.toString, String.intercalate "/" (m.components.map (·.toString false)) ++ ".lean"⟩

def verificar : CommandElabM (Catalogo × Array String) := do
  let env ← getEnv
  let mut catalogo : Catalogo := {}
  let mut errores := #[]
  for (n, c) in env.constants.toList do
    let some m := moduloDe env n | continue
    if esDe `LeanGaia.Enunciados m then
      if let .defnInfo info := c then
        if info.type.isProp && !n.isInternal then
          catalogo := { catalogo with enunciados := catalogo.enunciados.push (declaracion n m) }
      continue
    unless esDe `LeanGaia.Pruebas m do continue
    let .thmInfo info := c | continue
    if n.isInternal then continue
    -- 1. axiomas
    let axs ← liftCoreM (Lean.collectAxioms n)
    let malos := axs.filter (· ∉ axiomasPermitidos)
    unless malos.isEmpty do
      errores := errores.push s!"{n} usa axiomas no permitidos: {malos.toList}"
    -- 2. el tipo es un enunciado (o su negación `¬ Enunciado` en caso DISPROVED)
    let targetExpr :=
      match info.type.getAppFn, info.type.getAppArgs with
      | .const ``Not _, #[inner] => inner
      | _, _ => info.type
    match targetExpr.getAppFn with
    | .const e _ =>
      if targetExpr.getAppNumArgs != 0 then
        errores := errores.push s!"{n}: su tipo no es un enunciado sin argumentos"
      else match moduloDe env e with
        | some me =>
          if esDe `LeanGaia.Enunciados me then
            let prueba : Prueba := { declaracion n m with objetivo := e.toString }
            catalogo := { catalogo with pruebas := catalogo.pruebas.push prueba }
          else
            errores := errores.push s!"{n}: prueba {e}, que no está en LeanGaia/Enunciados"
        | none => errores := errores.push s!"{n}: prueba {e}, que no está en LeanGaia/Enunciados"
    | _ => errores := errores.push s!"{n}: su tipo no es un enunciado de LeanGaia/Enunciados"
  return (catalogo, errores)

elab "#verificar_pruebas" : command => do
  let (catalogo, errores) ← verificar
  if errores.isEmpty then
    if let some ruta ← IO.getEnv "LEAN_GAIA_CATALOGO" then
      IO.FS.writeFile ruta (toJson catalogo).compress
    logInfo "Verificación OK: todas las pruebas usan sólo axiomas estándar y prueban enunciados."
  else
    logError (String.intercalate "\n" errores.toList)

end LeanGaia.Verificar

#verificar_pruebas
