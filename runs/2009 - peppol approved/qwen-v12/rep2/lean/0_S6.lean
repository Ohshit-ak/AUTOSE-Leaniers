import ContractForge
open ContractForge

-- 0/S6: First of all, D2.1 will be updated and improved in the following respects:
-- compiles: True · rejects_bad_example: None · checked: True

structure UserProfile where
  name   : String
  email  : String
  age    : Nat
  gender : String
  deriving DecidableEq, Repr

structure Input where
  profile : UserProfile
  changes : UserProfile
  deriving DecidableEq, Repr

structure Output where
  updatedProfile : UserProfile
  success        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.profile.name ≠ "" ∧ i.profile.email ≠ "" ∧ 10 ≤ i.profile.age ∧ i.profile.age ≤ 100
  post := fun i o =>
    (o.success = true ↔
      o.updatedProfile.name = i.profile.name ∧
      o.updatedProfile.email = i.profile.email ∧
      o.updatedProfile.age = i.profile.age + i.changes.age ∧
      o.updatedProfile.gender = i.profile.gender) ∧
    (o.success = false →
      o.updatedProfile = i.profile)

example : Spec.pre { profile := { name := "Alice", email := "alice@example.com", age := 30, gender := "F" },
                     changes := { age := 5, name := "Alice", email := "alice@example.com", gender := "F" } } ∧
          Spec.post { profile := { name := "Alice", email := "alice@example.com", age := 30, gender := "F" },
                      changes := { age := 5, name := "Alice", email := "alice@example.com", gender := "F" } }
                    { updatedProfile := { name := "Alice", email := "alice@example.com", age := 35, gender := "F" },
                      success := true } := by
  unfold Spec; decide
