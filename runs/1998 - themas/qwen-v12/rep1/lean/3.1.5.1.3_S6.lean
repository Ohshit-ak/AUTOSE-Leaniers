import ContractForge
open ContractForge

-- 3.1.5.1.3/S6: When a request to turn off a heating or cooling unit is received, this process shall check the queue of waiting heating and cooling requests.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  unitId : Nat
  heatingQueue : List Nat
  coolingQueue : List Nat
  deriving DecidableEq, Repr

structure Output where
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.unitId < i.heatingQueue.length + i.coolingQueue.length
  post := fun i o => o.status = "Heating or cooling unit turned off" ↔
    (∃ id ∈ i.heatingQueue, id = i.unitId) ∨
    (∃ id ∈ i.coolingQueue, id = i.unitId)

example : Spec.pre { unitId := 3, heatingQueue := [1, 3, 5], coolingQueue := [2, 4] } ∧
          Spec.post { unitId := 3, heatingQueue := [1, 3, 5], coolingQueue := [2, 4] }
                    { status := "Heating or cooling unit turned off" } := by
  unfold Spec; decide
