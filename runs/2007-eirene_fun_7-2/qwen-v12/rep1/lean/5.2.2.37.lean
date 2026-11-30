import ContractForge
open ContractForge

-- 5.2.2.37: 5.2.2.37 For calls between a controller and the lead cab, it shall be possible to add the controller to the multi-driver call. Either the lead driver calls the controller or the controller calls the lead driver. In the latter case, the controller is automatically added into the multi- driver call. Functional identity of the controller shall be displayed in the leading cab. (M) Call train staff
-- compiles: False · rejects_bad_example: None · checked: False

structure Driver where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  leadDriverId : Nat
  controllerId : Nat
  multiCall : List Driver
  deriving DecidableEq, Repr

structure Output where
  leadDriverId : Nat
  controllerId : Nat
  multiCall : List Driver
  added : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriverId ≠ 0 ∧ i.controllerId ≠ 0
  post := fun i o => (o.added = true ↔
    (i.multiCall.contains { id := i.leadDriverId, name := "Lead Driver" } ∧
     (i.multiCall.contains { id := i.controllerId, name := "Controller" } ∨
      i.multiCall.contains { id := i.controllerId, name := "Controller" } ∧
      i.multiCall.count (fun d => d.id = i.leadDriverId) = 1)) ∧
    o.leadDriverId = i.leadDriverId ∧
    o.controllerId = i.controllerId ∧
    o.multiCall.length = i.multiCall.length ∧
    o.multiCall.all (fun d => d.id = i.multiCall.find? (fun d' => d'.id = d.id).get.id) ∧
    (o.added = true →
     o.multiCall.contains { id := i.controllerId, name := "Controller" } ∧
     o.multiCall.count (fun d => d.id = i.leadDriverId) = 1)

example : Spec.pre { leadDriverId := 1, controllerId := 2, multiCall := [{ id := 1, name := "Lead Driver" }, { id := 2, name := "Controller" }] } ∧
          Spec.post { leadDriverId := 1, controllerId := 2, multiCall := [{ id := 1, name := "Lead Driver" }, { id := 2, name := "Controller" }] }
                    { leadDriverId := 1, controllerId := 2, multiCall := [{ id := 1, name := "Lead Driver" }, { id := 2, name := "Controller" }], added := true } := by
  unfold Spec; decide
