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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (x.items.all ValidItem),
    message := if x.items.any (fun i => i.quantity = 0) then "Invalid order: negative or zero quantity" else if not (x.items.all ValidItem) then "Invalid order: negative or zero quantity" else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
