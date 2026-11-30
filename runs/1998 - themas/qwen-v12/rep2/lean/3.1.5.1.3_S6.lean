import ContractForge
open ContractForge

-- 3.1.5.1.3/S6: When a request to turn off a heating or cooling unit is received, this process shall check the queue of waiting heating and cooling requests.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  unitId : Nat
  queue  : List Nat
  deriving DecidableEq, Repr

structure Output where
  unitId : Nat
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.unitId ∈ i.queue
  post := fun i o => o.unitId = i.unitId ∧
                     (o.status = "Off" ↔ i.queue.contains i.unitId)

example : Spec.pre { unitId := 3, queue := [1, 3, 5] } ∧
          Spec.post { unitId := 3, queue := [1, 3, 5] }
                    { unitId := 3, status := "Off" } := by
  unfold Spec; decide
