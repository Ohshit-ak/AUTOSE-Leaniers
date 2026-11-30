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
  name   : String
  price  : Nat
  stock  : Nat
  deriving DecidableEq, Repr

structure Output where
  name   : String
  price  : Nat
  stock  : Nat
  newProduct : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ 0 < i.price
  post := fun i o => o.newProduct = true ∧
                     (o.name = i.name ∧ o.price = i.price ∧ o.stock = i.stock)

example : Spec.pre { name := "Coffee", price := 50, stock := 100 } ∧
          Spec.post { name := "Coffee", price := 50, stock := 100 }
                    { newProduct := true, name := "Coffee", price := 50, stock := 100 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { name := x.name,
    price := x.price,
    stock := x.stock,
    newProduct := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
