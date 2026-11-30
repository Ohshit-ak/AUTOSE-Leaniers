import ContractForge
open ContractForge

-- UC-customer-add-item-to-cart: Add Item To Cart: Customer adds item(s) in the cart

-- L0 spec

structure CartItem where
  name   : String
  price  : Nat
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  signedIn : Bool
  items    : List CartItem
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  items    : List CartItem
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = i.signedIn ∧
                     o.items.length = i.items.length ∧
                     (∀ it ∈ o.items, it ∈ i.items) ∧
                     o.cookie ≠ ""

example : Spec.pre { signedIn := true, items := [{ name := "book", price := 10, quantity := 1 }] } ∧
          Spec.post { signedIn := true, items := [{ name := "book", price := 10, quantity := 1 }] }
                     { signedIn := true, items := [{ name := "book", price := 10, quantity := 1 }], cookie := "cartDetails" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { signedIn := x.signedIn,
    items := x.items,
    cookie := "uniqueCartCookie" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
