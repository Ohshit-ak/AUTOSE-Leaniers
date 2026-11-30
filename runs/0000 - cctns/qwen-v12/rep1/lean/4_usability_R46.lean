import ContractForge
open ContractForge

-- 4/usability/R46: Allowing users to see and change profiles: If user-specified profiles are used, users should be able to see, modify and delete that profile on demand.
-- compiles: True · rejects_bad_example: None · checked: False

structure Profile where
  name   : String
  email  : String
  phone  : String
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
  pre  := fun i => i.profiles.Nodup ∧ i.profileName ≠ ""
  post := fun i o =>
    (∀ p ∈ o.profiles, p ∈ i.profiles ∧
      (p.name = i.profileName → o.modified = true ∧
       (p.name = p.name ∧ p.email = p.email ∧ p.phone = p.phone) ∨
       (p.name = i.profileName ∧
        (o.modified = true ∧
         (p.name = p.name ∧ p.email = p.email ∧ p.phone = p.phone) ∨
         (p.name = p.name ∧ p.email = p.email ∧ p.phone = p.phone))))) ∧
    (o.modified = false → o.profiles = i.profiles)

example : Spec.pre { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }],
                     profileName := "Alice" } ∧
          Spec.post { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }],
                      profileName := "Alice" }
                    { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }],
                      modified := false } := by
  unfold Spec; decide

example : Spec.pre { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }],
                     profileName := "Alice" } ∧
          Spec.post { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }],
                      profileName := "Alice" }
                    { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }],
                      modified := true } := by
  unfold Spec; decide
