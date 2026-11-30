import ContractForge
open ContractForge

-- 3.2.3/S1: Products will be stored in multi-tiered categories; a category can contain sub categories or products.
-- compiles: False · rejects_bad_example: None · checked: False

structure Category where
  id    : Nat
  name  : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Product where
  id    : Nat
  name  : String
  price : Nat
  category : Nat
  deriving DecidableEq, Repr

structure Input where
  categories : List Category
  products   : List Product
  deriving DecidableEq, Repr

structure Output where
  categories : List Category
  products   : List Product
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.categories.Nodup ∧ i.products.Nodup
  post := fun i o =>
    o.categories = i.categories ∧
    o.products = i.products ∧
    ∀ c ∈ o.categories, c.id ∈ i.categories.map (.id) ∧
    ∀ p ∈ o.products, p.id ∈ i.products.map (.id) ∧
    ∀ p ∈ o.products, p.category ∈ o.categories.map (.id)

example : Spec.pre { categories := [{ id := 1, name := "Electronics", parent := none },
                                     { id := 2, name := "Computers", parent := some 1 }],
                     products := [{ id := 1, name := "Laptop", price := 1000, category := 2 },
                                  { id := 2, name := "Smartphone", price := 500, category := 1 }] } ∧
          Spec.post { categories := [{ id := 1, name := "Electronics", parent := none },
                                      { id := 2, name := "Computers", parent := some 1 }],
                      products := [{ id := 1, name := "Laptop", price := 1000, category := 2 },
                                   { id := 2, name := "Smartphone", price := 500, category := 1 }] }
                    { categories := [{ id := 1, name := "Electronics", parent := none },
                                     { id := 2, name := "Computers", parent := some 1 }],
                      products := [{ id := 1, name := "Laptop", price := 1000, category := 2 },
                                   { id := 2, name := "Smartphone", price := 500, category := 1 }] } := by
  unfold Spec; decide
