import LeanGaia

/-!
# Verificación de las pruebas

Se corre con `lake env lean scripts/Verificar.lean` (lo hace la CI). Falla si
algún teorema de `LeanGaia.Pruebas.*`:

- usa un axioma fuera de `propext`, `Classical.choice` y `Quot.sound`
  (atrapa `sorry`, `axiom` y `native_decide` aunque estén escondidos), o
- no prueba directamente un enunciado: su tipo tiene que ser una constante
  `Nombre : Prop` definida en un módulo `LeanGaia.Enunciados.*`.
-/

open Lean Elab Command

namespace LeanGaia.Verificar

def axiomasPermitidos : List Name := [``propext, ``Classical.choice, ``Quot.sound]

def moduloDe (env : Environment) (n : Name) : Option Name :=
  env.getModuleIdxFor? n |>.map fun i => env.header.moduleNames[i.toNat]!

def esDe (prefijo : Name) (m : Name) : Bool := prefijo.isPrefixOf m

/-- Devuelve la lista de problemas encontrados. -/
def problemas : CommandElabM (Array String) := do
  let env ← getEnv
  let mut errores := #[]
  for (n, c) in env.constants.toList do
    let some m := moduloDe env n | continue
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
          unless esDe `LeanGaia.Enunciados me do
            errores := errores.push s!"{n}: prueba {e}, que no está en LeanGaia/Enunciados"
        | none => errores := errores.push s!"{n}: prueba {e}, que no está en LeanGaia/Enunciados"
    | _ => errores := errores.push s!"{n}: su tipo no es un enunciado de LeanGaia/Enunciados"
  return errores

elab "#verificar_pruebas" : command => do
  let errores ← problemas
  if errores.isEmpty then
    logInfo "Verificación OK: todas las pruebas usan sólo axiomas estándar y prueban enunciados."
  else
    logError (String.intercalate "\n" errores.toList)

end LeanGaia.Verificar

#verificar_pruebas
