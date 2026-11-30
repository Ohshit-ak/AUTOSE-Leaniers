import ContractForge
open ContractForge

-- UC-administrator-change-user-properties: Change User Properties: Alter properties such as passwords and privileges of the user.

-- L0 spec

structure User where
  username : String
  password : String
  privileges : Nat
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  privileges : Nat
  deriving DecidableEq, Repr

structure Output where
  username : String
  password : String
  privileges : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o => o.username = i.username ∧
                     (o.password = i.password → o.privileges = i.privileges) ∧
                     (o.password ≠ i.password → 0 < o.privileges)

example : Spec.pre { username := "admin", password := "pw123", privileges := 5 } ∧
          Spec.post { username := "admin", password := "pw123", privileges := 5 }
                    { username := "admin", password := "pw123", privileges := 5 } := by
  unfold Spec; decide

example : Spec.pre { username := "admin", password := "pw123", privileges := 5 } ∧
          Spec.post { username := "admin", password := "pw123", privileges := 5 }
                    { username := "admin", password := "newpw", privileges := 10 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { username := x.username,
    password := x.password,
    privileges := if x.password = x.password then x.privileges else 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
