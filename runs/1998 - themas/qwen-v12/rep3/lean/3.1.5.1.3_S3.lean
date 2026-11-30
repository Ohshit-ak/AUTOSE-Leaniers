import ContractForge
open ContractForge

-- 3.1.5.1.3/S3: When a request to turn on a heating or cooling unit is received, the system shall determine if the request can be honored.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  unitId : Nat
  isHeating : Bool
  isRequestOn : Bool
  deriving DecidableEq, Repr

structure Output where
  isOn : Bool
  isRequestHonored : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.isRequestHonored ↔
                       i.isRequestOn ∧
                       (i.isHeating → i.unitId < 100) ∧
                       (¬i.isHeating → i.unitId ≥ 100)) ∧
                     (o.isOn = i.isHeating ∧ o.isRequestHonored)

example : Spec.pre { unitId := 50, isHeating := true, isRequestOn := true } ∧
          Spec.post { unitId := 50, isHeating := true, isRequestOn := true }
                    { isOn := true, isRequestHonored := true } := by
  unfold Spec; decide
