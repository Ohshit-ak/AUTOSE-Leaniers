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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (∀ it ∈ x.items, 0 < it.amount),
    message := if decide (∀ it ∈ x.items, 0 < it.amount) = true then "" else "Order rejected: one or more items have zero or negative amounts" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
