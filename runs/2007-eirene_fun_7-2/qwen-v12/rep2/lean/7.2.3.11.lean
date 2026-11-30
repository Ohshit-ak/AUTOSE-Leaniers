import ContractForge
open ContractForge

-- 7.2.3.11: 7.2.3.11 Where a change of functional number is required, it shall be possible for the user to initiate the change. (M) Store/retrieve numbers and their details
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionalNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  functionalNumbers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumbers.Nodup ∧ i.functionalNumbers.all (·.length > 0)
  post := fun i o =>
    o.functionalNumbers = i.functionalNumbers

example : Spec.pre { functionalNumbers := ["001", "002", "003"] } ∧
          Spec.post { functionalNumbers := ["001", "002", "003"] }
                    { functionalNumbers := ["001", "002", "003"] } := by
  unfold Spec; decide
