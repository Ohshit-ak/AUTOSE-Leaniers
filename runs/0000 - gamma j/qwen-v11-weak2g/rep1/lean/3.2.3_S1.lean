import ContractForge
open ContractForge

-- 3.2.3/S1: Products will be stored in multi-tiered categories; a category can contain sub categories or products.
-- compiles: True · rejects_bad_example: True · checked: True

structure Category where
  id     : Nat
  name   : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Product where
  id       : Nat
  name     : String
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
  post := fun i o => o.categories = i.categories.filter (fun c => c.parent.getD 0 ∈ o.categories.map (·.id)) ∧
                     o.products = i.products.filter (fun p => p.category ∈ o.categories.map (·.id))

example : Spec.pre { categories := [], products := [{ id := 1, name := "Laptop", category := 2 }] } ∧ Spec.post { categories := [], products := [{ id := 1, name := "Laptop", category := 2 }] } { categories := [], products := [] } := by
  unfold Spec; decide
