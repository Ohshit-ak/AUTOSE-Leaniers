import ContractForge
open ContractForge

-- 3.4.3/S3: The customer will then receive a confirmation email with the specific order details.
-- compiles: True · rejects_bad_example: True · checked: True

structure Order where
  id         : Nat
  items      : List String
  totalPrice : Nat
  status     : String
  deriving DecidableEq, Repr

structure Input where
  customerEmail : String
  orderDetails  : Order
  deriving DecidableEq, Repr

structure Output where
  sentEmail : Bool
  orderDetails : Order
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customerEmail ≠ ""
  post := fun i o =>
    o.sentEmail = true ↔
    (i.orderDetails.status = "confirmed" ∧
     i.orderDetails.id < 10000 ∧
     i.orderDetails.items.length > 0 ∧
     i.orderDetails.totalPrice > 0)

example : Spec.pre { customerEmail := "customer@example.com", 
                     orderDetails := { id := 1234, 
                                       items := ["item1", "item2"], 
                                       totalPrice := 100, 
                                       status := "confirmed" } } ∧
          Spec.post { customerEmail := "customer@example.com", 
                      orderDetails := { id := 1234, 
                                        items := ["item1", "item2"], 
                                        totalPrice := 100, 
                                        status := "confirmed" } }
                    { sentEmail := true, orderDetails := { id := 1234, 
                                                           items := ["item1", "item2"], 
                                                           totalPrice := 100, 
                                                           status := "confirmed" } } := by
  unfold Spec; decide
