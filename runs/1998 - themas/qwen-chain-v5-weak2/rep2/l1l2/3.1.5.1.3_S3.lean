import ContractForge
open ContractForge

-- 3.1.5.1.3/S3: When a request to turn on a heating or cooling unit is received, the system shall determine if the request can be honored.

-- L0 spec

structure Input where
  unitId : Nat
  request : Bool
  status : String
  deriving DecidableEq, Repr

structure Output where
  canBeHonored : Bool
  status       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.request = true
  post := fun i o => o.canBeHonored ↔
    (o.status = "ON" ↔ i.status = "ON") ∧
    (o.status = "ON" ↔ i.status = "OFF" ∧ o.canBeHonored = true) ∧
    (o.status = "ERROR" ↔ i.status = "ERROR" ∧ o.canBeHonored = false)

example : Spec.pre { unitId := 1, request := true, status := "OFF" } ∧ Spec.post { unitId := 1, request := true, status := "OFF" } { canBeHonored := false, status := "ON" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { canBeHonored := (x.status = "ON" ∧ x.request = true) ∨
                    (x.status = "OFF" ∧ x.request = true),
    status := if x.status = "ON" ∧ x.request = true then "ON"
              else if x.status = "OFF" ∧ x.request = true then "ON"
              else "ERROR" }
