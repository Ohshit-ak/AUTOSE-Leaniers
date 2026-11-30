import ContractForge
open ContractForge

-- 3.1.3/S3: Furthermore, Customer profiles will also include payment information, such as the ability to store credit card information, and address information.
-- compiles: True · rejects_bad_example: None · checked: True

structure CreditCard where
  number : String
  expire : String
  cvv    : Nat
  deriving DecidableEq, Repr

structure Address where
  street  : String
  city    : String
  state   : String
  zip     : String
  country : String
  deriving DecidableEq, Repr

structure Input where
  username   : String
  password   : String
  creditCard : Option CreditCard
  address    : Option Address
  deriving DecidableEq, Repr

structure Output where
  username   : String
  password   : String
  creditCard : Option CreditCard
  address    : Option Address
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ ""
  post := fun i o =>
    o.username   = i.username ∧
    o.password   = i.password ∧
    o.creditCard = i.creditCard ∧
    o.address    = i.address

example : Spec.pre { username := "john", password := "pass123", creditCard := none, address := none } ∧
          Spec.post { username := "john", password := "pass123", creditCard := none, address := none }
                    { username := "john", password := "pass123", creditCard := none, address := none } := by
  unfold Spec; decide
