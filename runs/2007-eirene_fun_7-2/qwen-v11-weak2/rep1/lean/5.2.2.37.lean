import ContractForge
open ContractForge

-- 5.2.2.37: 5.2.2.37 For calls between a controller and the lead cab, it shall be possible to add the controller to the multi-driver call. Either the lead driver calls the controller or the controller calls the lead driver. In the latter case, the controller is automatically added into the multi- driver call. Functional identity of the controller shall be displayed in the leading cab. (M) Call train staff
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  leadDriverId : String
  controllerId : String
  multiCall : List String
  deriving DecidableEq, Repr

structure Output where
  multiCall : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriverId ≠ "" ∧ i.controllerId ≠ ""
  post := fun i o =>
    (o.multiCall.contains i.leadDriverId ↔ i.multiCall.contains i.leadDriverId) ∧
    (o.multiCall.contains i.controllerId ↔
      (i.multiCall.contains i.leadDriverId ∧ i.leadDriverId ≠ i.controllerId)) ∧
    (o.multiCall.length = i.multiCall.length) ∧
    (o.multiCall = i.multiCall → o.multiCall.contains i.leadDriverId)

example : Spec.pre { leadDriverId := "LD1", controllerId := "C1", multiCall := ["LD1"] } ∧
          Spec.post { leadDriverId := "LD1", controllerId := "C1", multiCall := ["LD1"] }
                    { multiCall := ["LD1", "C1"] } := by
  unfold Spec; decide
