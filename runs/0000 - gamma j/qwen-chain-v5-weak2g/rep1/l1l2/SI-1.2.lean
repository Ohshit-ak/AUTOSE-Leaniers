import ContractForge
open ContractForge

-- SI-1.2: Through programmatic interface, WebOrder will transmit information of items ordered by customers to the Inventory management system.

-- L0 spec

structure Item where
  name   : String
  amount : Nat
  deriving DecidableEq, Repr

structure Input where
  items : List Item
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items.Nodup
  post := fun i o => (o.accepted = true ↔
    ∀ it ∈ i.items, 0 < it.amount) ∧
    (o.accepted = false → o.message = "Order rejected: one or more items have zero or negative amounts")

example : Spec.pre { items := [{ name := "book", amount := 5 }, { name := "pen", amount := 3 }] } ∧
          Spec.post { items := [{ name := "book", amount := 5 }, { name := "pen", amount := 3 }] }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def CheckItemsContract : Contract Input Mid where
  pre  := fun i => i.items.Nodup
  post := fun i m => m.accepted = true ∧
                     (∀ it ∈ i.items, 0 < it.amount) ∧
                     (m.accepted = false → m.message = "Order rejected: one or more items have zero or negative amounts")

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.accepted = m.accepted ∧
                     o.message = if m.accepted then "" else m.message

theorem po1 : Contract.Compatible CheckItemsContract FormatMessageContract := by
  discharge_po1 [CheckItemsContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (CheckItemsContract.seq FormatMessageContract) Spec := by
  discharge_po2 [CheckItemsContract, FormatMessageContract, Spec]

-- L2 CheckItemsContract (success=False)

def CheckItemsContractImpl (x : Input) : Mid :=
  { accepted := ∀ it ∈ x.items, 0 < it.amount,
    message := if ∀ it ∈ x.items, 0 < it.amount then "" else "Order rejected: one or more items have zero or negative amounts" }

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { accepted := x.accepted,
    message := if x.accepted then "" else x.message }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]
