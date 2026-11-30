import ContractForge
open ContractForge

-- 3.3.3/S1: Customers will also be able to add products into the shopping cart.

-- L0 spec

structure Product where
  name   : String
  price  : Nat
  deriving DecidableEq, Repr

structure Input where
  cart    : List Product
  product : Product
  deriving DecidableEq, Repr

structure Output where
  cart    : List Product
  added   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.added = true ↔ ∃ p ∈ i.cart, p.name = i.product.name) ∧
                     (o.added = true → o.cart.length = i.cart.length + 1) ∧
                     (o.added = false → o.cart = i.cart)

example : Spec.pre { cart := [], product := { name := "Test Product", price := 10 } } ∧ Spec.post { cart := [], product := { name := "Test Product", price := 10 } } { cart := [], added := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  found : Bool
  cart : List Product
  deriving DecidableEq, Repr

def FindProductContract : Contract Input Mid where
  pre  := fun i => true
  post := fun i m => (m.found = (∃ p ∈ i.cart, p.name = i.product.name)) ∧ m.cart = i.cart

def UpdateCartContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.added = true ↔ m.found) ∧
                     (o.added = true → o.cart.length = m.cart.length + 1) ∧
                     (o.added = false → o.cart = m.cart)



theorem po1 : Contract.Compatible FindProductContract UpdateCartContract := by
  discharge_po1 [FindProductContract, UpdateCartContract, Spec]

theorem po2 : Contract.Refines (FindProductContract.seq UpdateCartContract) Spec := by
  discharge_po2 [FindProductContract, UpdateCartContract, Spec]

-- L2 FindProductContract (success=True)

def FindProductContractImpl (x : Input) : Mid :=
  { found := ∃ p ∈ x.cart, p.name = x.product.name,
    cart := x.cart }

theorem FindProductContractImpl_ok : FindProductContract.Satisfies FindProductContractImpl := by
  discharge_po3 [FindProductContract, FindProductContractImpl]

-- L2 UpdateCartContract (success=False)

def UpdateCartContractImpl (x : Mid) : Output :=
  { cart := x.cart,
    added := decide (x.found) }
