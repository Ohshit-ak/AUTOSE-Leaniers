import ContractForge
open ContractForge

-- 5.2.2.37: 5.2.2.37 For calls between a controller and the lead cab, it shall be possible to add the controller to the multi-driver call. Either the lead driver calls the controller or the controller calls the lead driver. In the latter case, the controller is automatically added into the multi- driver call. Functional identity of the controller shall be displayed in the leading cab. (M) Call train staff
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  leadDriverId : String
  controllerId : String
  multiCall : List String
  added : Bool
  deriving DecidableEq, Repr

structure Output where
  leadDriverId : String
  controllerId : String
  multiCall : List String
  added : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriverId ≠ "" ∧ i.controllerId ≠ "" ∧ i.multiCall.length < 5
  post := fun i o => (o.added = true ↔
    (i.multiCall.contains i.controllerId ∧ i.multiCall.length + 1 ≤ 5) ∨
    (i.multiCall.contains i.leadDriverId ∧ i.multiCall.length + 1 ≤ 5)) ∧
    (o.added = false → o.multiCall = i.multiCall) ∧
    o.leadDriverId = i.leadDriverId ∧ o.controllerId = i.controllerId ∧
    o.multiCall.length ≤ 5

example : Spec.pre { leadDriverId := "LD123", controllerId := "C456", multiCall := ["C789"], added := false } ∧
          Spec.post { leadDriverId := "LD123", controllerId := "C456", multiCall := ["C789", "C456"], added := true }
                    { leadDriverId := "LD123", controllerId := "C456", multiCall := ["C789", "C456"], added := true } := by
  unfold Spec; decide
