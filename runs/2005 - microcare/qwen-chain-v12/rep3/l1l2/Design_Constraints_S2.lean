import ContractForge
open ContractForge

-- Design Constraints/S2: All the level of details will have a master table in order to update as per the program requirements.

-- L0 spec

structure Input where
  distributorId : Nat
  details       : String
  deriving DecidableEq, Repr

structure Output where
  updated       : Bool
  newDetails    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributorId ≠ 0
  post := fun i o => o.updated = true ∧
                     o.newDetails = if i.details = "active" then "inactive" else "active"

example : Spec.pre { distributorId := 1, details := "active" } ∧
          Spec.post { distributorId := 1, details := "active" }
                    { updated := true, newDetails := "inactive" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { updated := true,
    newDetails := if x.details = "active" then "inactive" else "active" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
