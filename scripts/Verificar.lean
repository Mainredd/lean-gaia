import LeanGaia

/-!
# Verificación de las pruebas

`lake env lean scripts/Verificar.lean` comprueba los axiomas de cada teorema público
de `LeanGaia.Pruebas.*`. Su tipo debe ser exactamente una definición pública
`E : Prop` de `LeanGaia.Enunciados.*`, o su negación `¬ E`.
Con `LEAN_GAIA_INVENTARIO=1` emite el inventario verificado como JSON.
-/

open Lean Elab Command

namespace LeanGaia.Verificar

def axiomasPermitidos : List Name := [``propext, ``Classical.choice, ``Quot.sound]

def moduloDe (env : Environment) (n : Name) : Option Name :=
  env.getModuleIdxFor? n |>.map fun i => env.header.modules[i.toNat]!.module

/-- Sólo los módulos situados debajo del prefijo corresponden a archivos de esa carpeta. -/
def bajo (prefijo modulo : Name) : Bool :=
  prefijo != modulo && prefijo.isPrefixOf modulo

structure Prueba where
  nombre : String
  modulo : String
  enunciado : String
  refutacion : Bool
  deriving ToJson

def esEnunciado (c : ConstantInfo) : Bool :=
  match c with
  | .defnInfo d => !d.name.isInternal && d.type.isProp
  | _ => false

elab "#verificar_pruebas" : command => do
  let env ← getEnv
  let mut modulos : Array String := #[]
  let mut enunciados : Array (String × String) := #[]
  let mut pruebas : Array Prueba := #[]
  let mut errores : Array String := #[]
  for imp in env.header.modules, datos in env.header.moduleData do
    let m := imp.module
    let esModuloEnunciados := bajo `LeanGaia.Enunciados m
    unless esModuloEnunciados || bajo `LeanGaia.Pruebas m do continue
    modulos := modulos.push m.toString
    for c in datos.constants do
      let n := c.name
      if esModuloEnunciados then
        if esEnunciado c then
          enunciados := enunciados.push (n.toString, m.toString)
        continue
      if n.isInternal then continue
      let .thmInfo info := c | continue
      let malos := (← liftCoreM (Lean.collectAxioms n)).filter (· ∉ axiomasPermitidos)
      unless malos.isEmpty do
        errores := errores.push s!"{n} usa axiomas no permitidos: {malos.toList}"
      let (tipo, refutacion) := match info.type with
        | .app (.const ``Not _) e => (e, true)
        | e => (e, false)
      let .const e _ := tipo | do
        errores := errores.push s!"{n}: se esperaba un enunciado sin argumentos o su negación"
        continue
      if (moduloDe env e).any (bajo `LeanGaia.Enunciados) &&
          (env.find? e).any esEnunciado then
        pruebas := pruebas.push ⟨n.toString, m.toString, e.toString, refutacion⟩
      else
        errores := errores.push s!"{n}: {e} debe ser una definición pública de tipo Prop en LeanGaia.Enunciados"
  if !errores.isEmpty then
    logError (String.intercalate "\n" errores.toList)
  else if (← IO.getEnv "LEAN_GAIA_INVENTARIO") == some "1" then
    let inventario := Json.mkObj [
      ("modulos", toJson (modulos.qsort (· < ·))),
      ("enunciados", toJson (enunciados.qsort (·.1 < ·.1))),
      ("pruebas", toJson (pruebas.qsort (·.nombre < ·.nombre)))]
    IO.println inventario.compress
  else
    logInfo "Verificación OK: todas las pruebas usan sólo axiomas estándar y prueban enunciados."

end LeanGaia.Verificar

#verificar_pruebas
