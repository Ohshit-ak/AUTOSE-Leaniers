import ContractForge
open ContractForge

-- UC-customer-add-item-to-cart: Add Item To Cart: Customer adds item(s) in the cart

-- L0 spec

structure CartItem where
  name : String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  signedIn : Bool
  itemsToAdd : List CartItem
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  itemsInCart : List CartItem
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = i.signedIn ∧
                     (List.Perm i.itemsToAdd o.itemsInCart)

example : Spec.pre { signedIn := true, itemsToAdd := [{ name := "book", quantity := 1 }] } ∧
          Spec.post { signedIn := true, itemsToAdd := [{ name := "book", quantity := 1 }] }
                    { signedIn := true, itemsInCart := [{ name := "book", quantity := 1 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { signedIn := x.signedIn,
    itemsInCart := x.itemsToAdd }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
