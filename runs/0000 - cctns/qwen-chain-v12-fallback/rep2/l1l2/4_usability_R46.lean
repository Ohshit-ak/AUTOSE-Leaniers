import ContractForge
open ContractForge

-- 4/usability/R46: Allowing users to see and change profiles: If user-specified profiles are used, users should be able to see, modify and delete that profile on demand.

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  modified : Bool
  profile  : Option Profile
  profiles : List Profile
  deriving DecidableEq, Repr

def FindProfileContract : Contract Input Mid where
  pre  := fun i => i.profileName ≠ ""
  post := fun i m => (m.modified = true ↔
                     ∃ p ∈ i.profiles, p.name = i.profileName ∧
                     (m.profile = some p ∧
                      (m.profiles.contains p ∨
                       m.profiles.count p = i.profiles.count p + 1) ∨
                      m.profiles.contains p ∧
                      m.profiles.count p = i.profiles.count p - 1)) ∧
                     ∀ p ∈ m.profiles, p ∈ i.profiles

def UpdateProfilesContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => o.modified = true ∧
                     (o.profiles = m.profiles) ∧
                     (o.modified = false ↔
                      o.profiles = m.profiles)



theorem po1 : Contract.Compatible FindProfileContract UpdateProfilesContract := by
  discharge_po1 [FindProfileContract, UpdateProfilesContract, Spec]

theorem po2 : Contract.Refines (FindProfileContract.seq UpdateProfilesContract) Spec := by
  discharge_po2 [FindProfileContract, UpdateProfilesContract, Spec]

-- L2 FindProfileContract (success=False)

def FindProfileContractImpl (x : Input) : Mid :=
  { modified := decide (∃ p ∈ x.profiles, p.name = x.profileName ∧
                        (x.profiles.contains p ∨ x.profiles.count p = x.profiles.count p + 1) ∨
                        x.profiles.contains p ∧ x.profiles.count p = x.profiles.count p - 1),
    profile := match decide (∃ p ∈ x.profiles, p.name = x.profileName ∧
                             (x.profiles.contains p ∨ x.profiles.count p = x.profiles.count p + 1) ∨
                             x.profiles.contains p ∧ x.profiles.count p = x.profiles.count p - 1) with
               | tt => some (x.profiles.find? (fun p => p.name = x.profileName))
               | ff => none,
    profiles := x.profiles.filter (fun p => p.name = x.profileName) }

-- L2 UpdateProfilesContract (success=False)

def UpdateProfilesContractImpl (x : Mid) : Output :=
  { profiles := x.profiles,
    modified := false }
