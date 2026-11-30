import ContractForge
open ContractForge

-- UC-sales-person-add-product: Add Product: Add a product to the system.

-- L0 spec

structure Product where
  name   : String
  price  : Nat
  stock  : Nat
  deriving DecidableEq, Repr

structure Input where
  product : Product
  deriving DecidableEq, Repr

structure Output where
  product : Product
  newPage : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.product.name ≠ "" ∧ 0 < i.product.price ∧ 0 ≤ i.product.stock
  post := fun i o => o.product = i.product ∧ o.newPage = true

example : Spec.pre { product := { name := "Laptop", price := 1000, stock := 50 } } ∧
          Spec.post { product := { name := "Laptop", price := 1000, stock := 50 } }
                    { product := { name := "Laptop", price := 1000, stock := 50 }, newPage := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { product := x.product,
    newPage := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
