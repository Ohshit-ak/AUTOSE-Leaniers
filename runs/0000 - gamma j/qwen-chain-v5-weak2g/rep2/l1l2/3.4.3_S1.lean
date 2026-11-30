import ContractForge
open ContractForge

-- 3.4.3/S1: Customers will be able to confirm the order after checkout.

-- L0 spec

structure Cart where
  items : List String
  deriving DecidableEq, Repr

structure Customer where
  name : String
  address : String
  deriving DecidableEq, Repr

structure Input where
  cart : Cart
  customer : Customer
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cart.items.Nodup
  post := fun i o => (o.confirmed = true ↔ i.cart.items.length > 0) ∧
                     (o.confirmed = false → o.message = "Cart is empty.")

example : Spec.pre { cart := { items := ["item1", "item2"] }, customer := { name := "John Doe", address := "123 Main St" } } ∧
          Spec.post { cart := { items := ["item1", "item2"] }, customer := { name := "John Doe", address := "123 Main St" } }
                    { confirmed := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  confirmed : Bool
  message   : String
  deriving DecidableEq, Repr

def ConfirmCartContract : Contract Input Mid where
  pre  := fun i => i.cart.items.Nodup
  post := fun i m => m.confirmed = true ↔ i.cart.items.length > 0

def GenerateMessageContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => (m.confirmed = true → o.confirmed = true) ∧
                     (m.confirmed = false → o.confirmed = false ∧ o.message = "Cart is empty.")



theorem po1 : Contract.Compatible ConfirmCartContract GenerateMessageContract := by
  discharge_po1 [ConfirmCartContract, GenerateMessageContract, Spec]

theorem po2 : Contract.Refines (ConfirmCartContract.seq GenerateMessageContract) Spec := by
  discharge_po2 [ConfirmCartContract, GenerateMessageContract, Spec]

-- L2 ConfirmCartContract (success=True)

def ConfirmCartContractImpl (x : Input) : Mid :=
  { confirmed := decide (x.cart.items.length > 0),
    message := "" }

theorem ConfirmCartContractImpl_ok : ConfirmCartContract.Satisfies ConfirmCartContractImpl := by
  discharge_po3 [ConfirmCartContract, ConfirmCartContractImpl]

-- L2 GenerateMessageContract (success=True)

def GenerateMessageContractImpl (x : Mid) : Output :=
  { confirmed := if x.confirmed = true then true else if x.confirmed = false then false else false,
    message := if x.confirmed = false then "Cart is empty." else "" }

theorem GenerateMessageContractImpl_ok : GenerateMessageContract.Satisfies GenerateMessageContractImpl := by
  discharge_po3 [GenerateMessageContract, GenerateMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (GenerateMessageContractImpl ∘ ConfirmCartContractImpl) :=
  Contract.system_sound po1 po2 ConfirmCartContractImpl_ok GenerateMessageContractImpl_ok
