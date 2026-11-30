import ContractForge
open ContractForge

-- 3.2.3/S2: The inventory management will allow for administrators to update the categories, the products placed in categories, and the specific product details.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { categories := x.categories,
    products := x.products.filter (fun p => p.details ≠ "default") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
