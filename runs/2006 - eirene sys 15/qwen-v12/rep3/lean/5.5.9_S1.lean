import ContractForge
open ContractForge

-- 5.5.9/S1: The driver shall be able to initiate a call by selecting a name/number from stored number information in the radio.
-- compiles: False · rejects_bad_example: None · checked: False

structure StoredNumber where
  name  : String
  number : String
  deriving DecidableEq, Repr

structure Input where
  selected : Option StoredNumber
  calls    : List String
  deriving DecidableEq, Repr

structure Output where
  initiated : Bool
  call      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.isSome
  post := fun i o => (o.initiated = true ↔ i.selected.getD { name := "", number := "" }.number ≠ "") ∧
                     (o.initiated = true → o.call = i.selected.getD { name := "", number := "" }.number)

example : Spec.pre { selected := some { name := "John", number := "1234567890" }, calls := [] } ∧
          Spec.post { selected := some { name := "John", number := "1234567890" }, calls := [] }
                    { initiated := true, call := "1234567890" } := by
  unfold Spec; decide
