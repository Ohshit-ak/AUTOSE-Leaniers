import ContractForge
open ContractForge

-- UC-sales-person-update-product-attributes: Update Product Attributes: Update Product attributes within the system.
-- compiles: True · rejects_bad_example: True · checked: True

structure Product where
  name   : String
  price  : Nat
  stock  : Nat
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  name   : String
  price  : Nat
  stock  : Nat
  rating : Nat
  deriving DecidableEq, Repr

structure Output where
  name   : String
  price  : Nat
  stock  : Nat
  rating : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ 0 < i.price ∧ 0 < i.stock ∧ 0 < i.rating
  post := fun i o => o.name = i.name ∧
                     (o.price = i.price → false) ∧
                     (o.stock = i.stock → false) ∧
                     (o.rating = i.rating → false) ∧
                     (o.price ≠ i.price ∨ o.stock ≠ i.stock ∨ o.rating ≠ i.rating)

example : Spec.pre { name := "Laptop", price := 1000, stock := 50, rating := 4 } ∧
          Spec.post { name := "Laptop", price := 1000, stock := 50, rating := 4 }
                    { name := "Laptop", price := 1001, stock := 51, rating := 5 } := by
  unfold Spec; decide
