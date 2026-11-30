import ContractForge
open ContractForge

-- UC-sales-person-add-product: Add Product: Add a product to the system.
-- compiles: False · rejects_bad_example: None · checked: False

structure Product where
  name   : String
  price  : Nat
  stock  : Nat
  deriving DecidableEq, Repr

structure Input where
  name   : String
  price  : Nat
  stock  : Nat
  deriving DecidableEq, Repr

structure Output where
  name   : String
  price  : Nat
  stock  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ 0 < i.price ∧ 0 ≤ i.stock
  post := fun i o => o.name = i.name ∧ o.price = i.price ∧ o.stock = i.stock ∧
                     (∃ p in o :: p.name = i.name ∧ p.price = i.price ∧ p.stock = i.stock)

example : Spec.pre { name := "Laptop", price := 1000, stock := 50 } ∧
          Spec.post { name := "Laptop", price := 1000, stock := 50 }
                    { name := "Laptop", price := 1000, stock := 50 } := by
  unfold Spec; decide
