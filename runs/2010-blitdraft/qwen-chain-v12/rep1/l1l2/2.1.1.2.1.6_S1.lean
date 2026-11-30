import ContractForge
open ContractForge

-- 2.1.1.2.1.6/S1: The user record shall inherit all specified role(s) settings in the template when the user record is created from the user template

-- L0 spec

structure Role where
  name : String
  settings : String
  deriving DecidableEq, Repr

structure Input where
  template : String
  user     : String
  roles    : List Role
  deriving DecidableEq, Repr

structure Output where
  userRecord : String
  roles      : List Role
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.template ≠ "" ∧ i.user ≠ "" ∧ i.roles.Nodup
  post := fun i o => o.userRecord = i.template ∧
                     o.roles = i.roles

example : Spec.pre { template := "Admin", user := "newUser", roles := [{ name := "Admin", settings := "Setting1" }] } ∧
          Spec.post { template := "Admin", user := "newUser", roles := [{ name := "Admin", settings := "Setting1" }] }
                     { userRecord := "Admin", roles := [{ name := "Admin", settings := "Setting1" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { userRecord := x.template,
    roles := x.roles }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
