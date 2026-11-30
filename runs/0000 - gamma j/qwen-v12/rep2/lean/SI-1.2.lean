import ContractForge
open ContractForge

-- SI-1.2: Through programmatic interface, WebOrder will transmit information of items ordered by customers to the Inventory management system.
-- compiles: True · rejects_bad_example: True · checked: True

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
