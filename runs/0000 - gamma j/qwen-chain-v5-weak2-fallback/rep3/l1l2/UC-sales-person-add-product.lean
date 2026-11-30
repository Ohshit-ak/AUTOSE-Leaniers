import ContractForge
open ContractForge

-- UC-sales-person-add-product: Add Product: Add a product to the system.

-- L0 spec

structure Product where
  name : String
  price : Nat
  description : String
  deriving DecidableEq, Repr

structure Input where
  name : String
  price : Nat
  description : String
  deriving DecidableEq, Repr

structure Output where
  name : String
  price : Nat
  description : String
  productCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.price > 0 ∧ i.description ≠ ""
  post := fun i o => o.productCreated = true ∧
                     (o.name = i.name ↔ i.name ≠ "default") ∧
                     (o.price = i.price ↔ i.price ≠ 0) ∧
                     (o.description = i.description ↔ i.description ≠ "default description") ∧
                     o.name ≠ "default" ∧
                     o.price ≠ 0 ∧
                     o.description ≠ "default description"

example : Spec.pre { name := "Coffee", price := 50, description := "Hot beverage" } ∧
          Spec.post { name := "Coffee", price := 50, description := "Hot beverage" }
                    { productCreated := true, name := "Coffee", price := 50, description := "Hot beverage" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { name := if x.name ≠ "default" then x.name else "uniqueName",
    price := if x.price ≠ 0 then x.price else 1,
    description := if x.description ≠ "default description" then x.description else "uniqueDescription",
    productCreated := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
