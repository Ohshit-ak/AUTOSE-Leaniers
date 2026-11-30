import ContractForge
open ContractForge

-- 11.2.2.3: 11.2.2.3 If alphanumeric numbers are applied by a national railway, the railway will be responsible for the translation to unique numeric functional numbers compatible with the EIRENE specification. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  alphanumeric : String
  deriving DecidableEq, Repr

structure NumericFunctionalNumber where
  numeric : Nat
  deriving DecidableEq, Repr

structure Input where
  alphanumeric : String
  deriving DecidableEq, Repr

structure Output where
  numeric : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.alphanumeric ≠ ""
  post := fun i o => o.numeric = i.alphanumeric.length + 1000

example : Spec.pre { alphanumeric := "a" } ∧ Spec.post { alphanumeric := "a" } { numeric := 1001 } := by
  unfold Spec; decide
