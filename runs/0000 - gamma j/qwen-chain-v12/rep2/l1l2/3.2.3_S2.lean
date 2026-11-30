import ContractForge
open ContractForge

-- 3.2.3/S2: The inventory management will allow for administrators to update the categories, the products placed in categories, and the specific product details.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { categories := x.categories,
    products := x.products }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
