import ContractForge
open ContractForge

-- 3.2.3/S2: The inventory management will allow for administrators to update the categories, the products placed in categories, and the specific product details.
-- compiles: True · rejects_bad_example: None · checked: True

structure Category where
  id : Nat
  name : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Product where
  id : Nat
  name : String
  price : Nat
  category : Nat
  details : String
  deriving DecidableEq, Repr

structure Input where
  categories : List Category
  products : List Product
  deriving DecidableEq, Repr

structure Output where
  categories : List Category
  products : List Product
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.categories.Nodup ∧ i.products.Nodup ∧
                 (∀ p ∈ i.products, p.details ≠ "default")
  post := fun i o => o.categories = i.categories ∧
                     o.products = i.products.filter (fun p => p.details ≠ "default")

example : Spec.pre { categories := [{ id := 1, name := "Electronics", parent := none },
                                     { id := 2, name := "Books", parent := none }],
                     products := [{ id := 1, name := "Smartphone", price := 500, category := 1, details := "High-end smartphone" },
                                  { id := 2, name := "Novel", price := 20, category := 2, details := "Fiction novel" }] } ∧
          Spec.post { categories := [{ id := 1, name := "Electronics", parent := none },
                                      { id := 2, name := "Books", parent := none }],
                      products := [{ id := 1, name := "Smartphone", price := 500, category := 1, details := "High-end smartphone" },
                                   { id := 2, name := "Novel", price := 20, category := 2, details := "Fiction novel" }] }
                    { categories := [{ id := 1, name := "Electronics", parent := none },
                                     { id := 2, name := "Books", parent := none }],
                      products := [{ id := 1, name := "Smartphone", price := 500, category := 1, details := "High-end smartphone" },
                                   { id := 2, name := "Novel", price := 20, category := 2, details := "Fiction novel" }] } := by
  unfold Spec; decide
