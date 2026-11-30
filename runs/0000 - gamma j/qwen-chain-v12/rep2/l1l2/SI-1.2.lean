import ContractForge
open ContractForge

-- SI-1.2: Through programmatic interface, WebOrder will transmit information of items ordered by customers to the Inventory management system.

-- L0 spec

structure Item where
  name   : String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  items : List Item
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

-- an item is valid if its quantity is positive
def ValidItem (i : Item) : Bool :=
  0 < i.quantity

def Spec : Contract Input Output where
  pre  := fun i => i.items.Nodup
  post := fun i o => (o.accepted = true ↔ i.items.all ValidItem) ∧
                     (o.accepted = false → o.message = "Invalid order: negative or zero quantity")

example : Spec.pre { items := [{ name := "book", quantity := 5 }, { name := "pen", quantity := 10 }] } ∧
          Spec.post { items := [{ name := "book", quantity := 5 }, { name := "pen", quantity := 10 }] }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  valid : Bool
  deriving DecidableEq, Repr

def CheckItemsContract : Contract Input Mid where
  pre  := fun i => i.items.Nodup
  post := fun i m => m.valid = (i.items.all ValidItem)

def GenerateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.accepted = true ↔ m.valid) ∧
                     (o.accepted = false → o.message = "Invalid order: negative or zero quantity")

theorem po1 : Contract.Compatible CheckItemsContract GenerateOutputContract := by
  discharge_po1 [CheckItemsContract, GenerateOutputContract, Spec]

theorem po2 : Contract.Refines (CheckItemsContract.seq GenerateOutputContract) Spec := by
  discharge_po2 [CheckItemsContract, GenerateOutputContract, Spec]

-- L2 CheckItemsContract (success=True)

def CheckItemsContractImpl (x : Input) : Mid :=
  { valid := x.items.all ValidItem }

theorem CheckItemsContractImpl_ok : CheckItemsContract.Satisfies CheckItemsContractImpl := by
  discharge_po3 [CheckItemsContract, CheckItemsContractImpl]

-- L2 GenerateOutputContract (success=True)

def GenerateOutputContractImpl (x : Mid) : Output :=
  { accepted := decide (x.valid),
    message := if x.valid then "" else "Invalid order: negative or zero quantity" }

theorem GenerateOutputContractImpl_ok : GenerateOutputContract.Satisfies GenerateOutputContractImpl := by
  discharge_po3 [GenerateOutputContract, GenerateOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (GenerateOutputContractImpl ∘ CheckItemsContractImpl) :=
  Contract.system_sound po1 po2 CheckItemsContractImpl_ok GenerateOutputContractImpl_ok
