import ContractForge
open ContractForge

-- UC-sales-person-add-product: Add Product: Add a product to the system.
-- compiles: True · rejects_bad_example: True · checked: True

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
