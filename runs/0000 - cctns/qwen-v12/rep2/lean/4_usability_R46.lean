import ContractForge
open ContractForge

-- 4/usability/R46: Allowing users to see and change profiles: If user-specified profiles are used, users should be able to see, modify and delete that profile on demand.
-- compiles: True · rejects_bad_example: True · checked: True

structure Profile where
  name   : String
  email  : String
  age    : Nat
  gender : String
  deriving DecidableEq, Repr

structure Input where
  profiles : List Profile
  profileName : String
  deriving DecidableEq, Repr

structure Output where
  profiles : List Profile
  modified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.profileName ≠ ""
  post := fun i o =>
    (∀ p ∈ o.profiles, p ∈ i.profiles) ∧
    (o.modified = true ↔
      ∃ p ∈ i.profiles, p.name = i.profileName ∧
      (o.profiles.contains p ∧ o.profiles.count p = i.profiles.count p + 1) ∨
      o.profiles.contains p ∧ o.profiles.count p = i.profiles.count p - 1) ∧
    (o.modified = false ↔
      o.profiles = i.profiles)

example : Spec.pre { profiles := [{ name := "Alice", email := "a@example.com", age := 25, gender := "F" }, { name := "Bob", email := "b@example.com", age := 30, gender := "M" }], profileName := "Alice" } ∧
          Spec.post { profiles := [{ name := "Alice", email := "a@example.com", age := 25, gender := "F" }, { name := "Bob", email := "b@example.com", age := 30, gender := "M" }], profileName := "Alice" }
                    { profiles := [{ name := "Alice", email := "a@example.com", age := 25, gender := "F" }, { name := "Bob", email := "b@example.com", age := 30, gender := "M" }], modified := false } := by
  unfold Spec; decide
