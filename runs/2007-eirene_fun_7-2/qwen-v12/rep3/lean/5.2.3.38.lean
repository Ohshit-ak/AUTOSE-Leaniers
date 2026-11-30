import ContractForge
open ContractForge

-- 5.2.3.38: 5.2.3.38 It shall be possible to register and deregister a stock number in one or both of the following ways: (M) automatically using information from on-board systems; automatically via a fixed interface between the locomotive/coach and the radio. Store/retrieve numbers and their details
-- compiles: True · rejects_bad_example: True · checked: True

structure StockNumber where
  number : Nat
  details : String
  deriving DecidableEq, Repr

structure Input where
  numbers : List Nat
  details  : String
  deriving DecidableEq, Repr

structure Output where
  registered : List StockNumber
  deriving DecidableEq, Repr

-- IMPL: The system uses information from on-board systems and a fixed interface
-- to register and deregister stock numbers.

def Spec : Contract Input Output where
  pre  := fun i => i.details ≠ ""
  post := fun i o => (∀ n ∈ i.numbers, ∃ s ∈ o.registered, s.number = n) ∧
                     (o.registered.length = i.numbers.length)

example : Spec.pre { numbers := [1234, 5678], details := "Details" } ∧
          Spec.post { numbers := [1234, 5678], details := "Details" }
                    { registered := [{ number := 1234, details := "Details" },
                                     { number := 5678, details := "Details" }] } := by
  unfold Spec; decide
