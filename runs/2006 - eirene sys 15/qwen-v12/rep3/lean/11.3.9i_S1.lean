import ContractForge
open ContractForge

-- 11.3.9i/S1: In the event of a registration procedure failing owing to the functional number already being registered to another mobile, the Cab radio shall be capable of providing the user with the ability to perform automatically the forced de-registration of the previously registered mobile and the registration of this functional number to the user's mobile.
-- compiles: False · rejects_bad_example: None · checked: False

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Mobile where
  number : String
  fn     : Option FunctionalNumber
  deriving DecidableEq, Repr

structure Input where
  fn         : FunctionalNumber
  mobiles    : List Mobile
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  fn         : Option FunctionalNumber
  mobiles    : List Mobile
  failedAttempts : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < 3
  post := fun i o =>
    (o.registered = true ↔
      ∃ m ∈ i.mobiles, m.fn.isNone ∧ o.fn = some i.fn ∧
      ∀ m ∈ i.mobiles, m.fn.isSome → m.fn.get.number = i.fn.number) ∧
    o.failedAttempts = i.failedAttempts + 1 ∧
    o.mobiles = i.mobiles

example : Spec.pre { fn := { number := "12345" }, mobiles := [{ number := "67890", fn := none },
                                                             { number := "12345", fn := some { number := "67890" } }],
                    failedAttempts := 2 } ∧
          Spec.post { fn := { number := "12345" }, mobiles := [{ number := "67890", fn := none },
                                                             { number := "12345", fn := none }],
                      failedAttempts := 3 }
                    { registered := true, fn := some { number := "12345" }, mobiles := [{ number := "67890", fn := none },
                                                                 { number := "12345", fn := none }], failedAttempts := 3 } := by
  unfold Spec; decide
