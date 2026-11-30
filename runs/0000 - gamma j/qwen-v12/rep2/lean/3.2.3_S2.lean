import ContractForge
open ContractForge

-- 3.2.3/S2: The inventory management will allow for administrators to update the categories, the products placed in categories, and the specific product details.
-- compiles: True · rejects_bad_example: True · checked: True

structure Category where
  id : Nat
  parent : Option Nat
  name : String
  deriving DecidableEq, Repr

structure Product where
  id : Nat
  category : Nat
  name : String
  details : String
  stock : Nat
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
  pre  := fun i => i.categories.Nodup ∧ i.products.Nodup
  post := fun i o => o.categories = i.categories ∧
                     o.products = i.products

example : Spec.pre { categories := [{ id := 1, parent := none, name := "Electronics" },
                                     { id := 2, parent := some 1, name := "Laptops" }],
                     products := [{ id := 1, category := 2, name := "MacBook", details := "13-inch", stock := 50 },
                                  { id := 2, category := 2, name := "Surface", details := "15-inch", stock := 30 }] } ∧
          Spec.post { categories := [{ id := 1, parent := none, name := "Electronics" },
                                      { id := 2, parent := some 1, name := "Laptops" }],
                      products := [{ id := 1, category := 2, name := "MacBook", details := "13-inch", stock := 50 },
                                   { id := 2, category := 2, name := "Surface", details := "15-inch", stock := 30 }] }
                    { categories := [{ id := 1, parent := none, name := "Electronics" },
                                     { id := 2, parent := some 1, name := "Laptops" }],
                      products := [{ id := 1, category := 2, name := "MacBook", details := "13-inch", stock := 50 },
                                   { id := 2, category := 2, name := "Surface", details := "15-inch", stock := 30 }] } := by
  unfold Spec; decide
