import ContractForge
open ContractForge

-- 1./S2: The created unique numbers are then printed out in the form of bar-codes, which will complement (or stuck on the voucher) the voucher.
-- compiles: True · rejects_bad_example: None · checked: True

structure Voucher where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  numbers : List Nat
  deriving DecidableEq, Repr

structure Output where
  barCodes : List Voucher
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.Nodup
  post := fun i o => o.barCodes.length = i.numbers.length ∧
                     (∀ n ∈ i.numbers, ∃ v ∈ o.barCodes, v.number = n)

example : Spec.pre { numbers := [12345, 67890] } ∧
          Spec.post { numbers := [12345, 67890] }
                    { barCodes := [{ number := 12345 }, { number := 67890 }] } := by
  unfold Spec; decide
