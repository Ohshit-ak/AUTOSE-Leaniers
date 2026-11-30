import ContractForge
open ContractForge

-- 0/S6: First of all, D2.1 will be updated and improved in the following respects:

-- L0 spec

structure UserProfile where
  name   : String
  email  : String
  age    : Nat
  active : Bool
  deriving DecidableEq, Repr

structure Input where
  userProfiles : List UserProfile
  name         : String
  email        : String
  age          : Nat
  active       : Bool
  deriving DecidableEq, Repr

structure Output where
  updatedUserProfiles : List UserProfile
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.email ≠ "" ∧ 0 < i.age
  post := fun i o =>
    (∀ up ∈ o.updatedUserProfiles, up.name = i.name ∧ up.email = i.email ∧ up.age = i.age ∧ up.active = i.active) ∧
    o.updatedUserProfiles.length = i.userProfiles.length ∧
    (∀ up ∈ i.userProfiles, ∃ up' ∈ o.updatedUserProfiles, up' = up)

example : Spec.pre { userProfiles := [{ name := "Alice", email := "alice@example.com", age := 25, active := true }],
                     name := "Alice", email := "alice@example.com", age := 25, active := true } ∧
          Spec.post { userProfiles := [{ name := "Alice", email := "alice@example.com", age := 25, active := true }],
                      name := "Alice", email := "alice@example.com", age := 25, active := true }
                     { updatedUserProfiles := [{ name := "Alice", email := "alice@example.com", age := 25, active := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { updatedUserProfiles := x.userProfiles.filter (fun up => up.name = x.name ∧ up.email = x.email ∧ up.age = x.age ∧ up.active = x.active) ++ x.userProfiles.filter (fun up => up.name ≠ x.name ∨ up.email ≠ x.email ∨ up.age ≠ x.age ∨ up.active ≠ x.active) }
