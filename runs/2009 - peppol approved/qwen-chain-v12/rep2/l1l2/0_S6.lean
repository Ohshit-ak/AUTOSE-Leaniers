import ContractForge
open ContractForge

-- 0/S6: First of all, D2.1 will be updated and improved in the following respects:

-- L0 spec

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

-- L1 architecture (mode=chain, success=True)

structure Mid where
  updatedAge : Nat
  updatedProfile : UserProfile
  deriving DecidableEq, Repr

def ComputeUpdatedProfileContract : Contract Input Mid where
  pre  := fun i => i.profile.name ≠ "" ∧ i.profile.email ≠ "" ∧ 10 ≤ i.profile.age ∧ i.profile.age ≤ 100
  post := fun i m => m.updatedAge = i.profile.age + i.changes.age ∧
                     m.updatedProfile.name = i.profile.name ∧
                     m.updatedProfile.email = i.profile.email ∧
                     m.updatedProfile.age = m.updatedAge ∧
                     m.updatedProfile.gender = i.profile.gender

def ApplyChangesContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o =>
    (o.success = true ↔
      o.updatedProfile.name = m.updatedProfile.name ∧
      o.updatedProfile.email = m.updatedProfile.email ∧
      o.updatedProfile.age = m.updatedAge ∧
      o.updatedProfile.gender = m.updatedProfile.gender) ∧
    (o.success = false →
      o.updatedProfile = m.updatedProfile)

theorem po1 : Contract.Compatible ComputeUpdatedProfileContract ApplyChangesContract := by
  discharge_po1 [ComputeUpdatedProfileContract, ApplyChangesContract, Spec]

theorem po2 : Contract.Refines (ComputeUpdatedProfileContract.seq ApplyChangesContract) Spec := by
  discharge_po2 [ComputeUpdatedProfileContract, ApplyChangesContract, Spec]

-- L2 ComputeUpdatedProfileContract (success=True)

def ComputeUpdatedProfileContractImpl (x : Input) : Mid :=
  { updatedAge := x.profile.age + x.changes.age,
    updatedProfile := { name := x.profile.name, email := x.profile.email, age := x.profile.age + x.changes.age, gender := x.profile.gender } }

theorem ComputeUpdatedProfileContractImpl_ok : ComputeUpdatedProfileContract.Satisfies ComputeUpdatedProfileContractImpl := by
  discharge_po3 [ComputeUpdatedProfileContract, ComputeUpdatedProfileContractImpl]

-- L2 ApplyChangesContract (success=False)

def ApplyChangesContractImpl (x : Mid) : Output :=
  { updatedProfile := x.updatedProfile, success := true }
