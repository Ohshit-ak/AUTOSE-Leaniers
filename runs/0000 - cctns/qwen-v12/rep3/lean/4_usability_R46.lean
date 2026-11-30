import ContractForge
open ContractForge

-- 4/usability/R46: Allowing users to see and change profiles: If user-specified profiles are used, users should be able to see, modify and delete that profile on demand.
-- compiles: True · rejects_bad_example: True · checked: True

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
      (p.name = i.profileName → o.modified = true) ∧
      (p.name ≠ i.profileName → o.modified = false)) ∧
    o.profiles.length = i.profiles.length ∧
    (o.modified = true →
      ∃ p ∈ i.profiles, p.name = i.profileName ∧
      (o.profiles.count p = i.profiles.count p ∧
       o.profiles.count { name := p.name, email := p.email, phone := p.phone } = i.profiles.count { name := p.name, email := p.email, phone := p.phone }))

example : Spec.pre { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }, { name := "Bob", email := "bob@example.com", phone := "0987654321" }], profileName := "a" } ∧ Spec.post { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }, { name := "Bob", email := "bob@example.com", phone := "0987654321" }], profileName := "a" } { profiles := [{ name := "Alice", email := "alice@example.com", phone := "1234567890" }, { name := "Bob", email := "bob@example.com", phone := "0987654321" }], modified := false } := by
  unfold Spec; decide
