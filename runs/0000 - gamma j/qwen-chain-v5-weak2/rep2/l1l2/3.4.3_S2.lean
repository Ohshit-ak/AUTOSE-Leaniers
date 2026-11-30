import ContractForge
open ContractForge

-- 3.4.3/S2: If the order is incorrect, the customer will be able to revise and update their order.

-- L0 spec

structure Order where
  items    : List String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  currentOrder : Order
  revisedItems : List String
  revisedQuantity : Nat
  deriving DecidableEq, Repr

structure Output where
  updatedOrder : Option Order
  success     : Bool
  message     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentOrder.quantity ≠ 0
  post := fun i o => (o.success = true ↔
    (o.updatedOrder.isSome ∧
     o.updatedOrder.getD { items := i.revisedItems, quantity := i.revisedQuantity } = { items := i.revisedItems, quantity := i.revisedQuantity })) ∧
    (o.success = false → o.message = "Order could not be updated.")

example : Spec.pre { currentOrder := { items := ["item1", "item2"], quantity := 5 },
                     revisedItems := ["item2", "item3"],
                     revisedQuantity := 7 } ∧
          Spec.post { currentOrder := { items := ["item1", "item2"], quantity := 5 },
                      revisedItems := ["item2", "item3"],
                      revisedQuantity := 7 }
                    { updatedOrder := some { items := ["item2", "item3"], quantity := 7 },
                      success := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  updatedOrder : Option Order
  deriving DecidableEq, Repr

def ComputeUpdatedOrderContract : Contract Input Mid where
  pre  := fun i => i.currentOrder.quantity ≠ 0
  post := fun i m => m.updatedOrder.isSome ∧
                     m.updatedOrder.getD { items := i.revisedItems, quantity := i.revisedQuantity } = { items := i.revisedItems, quantity := i.revisedQuantity }

def DetermineSuccessContract : Contract Mid Output where
  pre  := fun m => m.updatedOrder.isSome
  post := fun m o => o.success = true ∧
                     o.updatedOrder = m.updatedOrder ∧
                     o.message = "" ∧
                     (o.success = false → o.message = "Order could not be updated.")

theorem po1 : Contract.Compatible ComputeUpdatedOrderContract DetermineSuccessContract := by
  discharge_po1 [ComputeUpdatedOrderContract, DetermineSuccessContract, Spec]

theorem po2 : Contract.Refines (ComputeUpdatedOrderContract.seq DetermineSuccessContract) Spec := by
  discharge_po2 [ComputeUpdatedOrderContract, DetermineSuccessContract, Spec]

-- L2 ComputeUpdatedOrderContract (success=True)

def ComputeUpdatedOrderContractImpl (x : Input) : Mid :=
  { updatedOrder := some { items := x.revisedItems, quantity := x.revisedQuantity } }

theorem ComputeUpdatedOrderContractImpl_ok : ComputeUpdatedOrderContract.Satisfies ComputeUpdatedOrderContractImpl := by
  discharge_po3 [ComputeUpdatedOrderContract, ComputeUpdatedOrderContractImpl]

-- L2 DetermineSuccessContract (success=True)

def DetermineSuccessContractImpl (x : Mid) : Output :=
  { updatedOrder := x.updatedOrder,
    success := true,
    message := "" }

theorem DetermineSuccessContractImpl_ok : DetermineSuccessContract.Satisfies DetermineSuccessContractImpl := by
  discharge_po3 [DetermineSuccessContract, DetermineSuccessContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DetermineSuccessContractImpl ∘ ComputeUpdatedOrderContractImpl) :=
  Contract.system_sound po1 po2 ComputeUpdatedOrderContractImpl_ok DetermineSuccessContractImpl_ok
