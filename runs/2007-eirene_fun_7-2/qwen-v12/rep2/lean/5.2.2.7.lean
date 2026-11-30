import ContractForge
open ContractForge

-- 5.2.2.7: 5.2.2.7 If the functional identity of the connected party contains an alphanumeric description, this shall also be displayed. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionalIdentity : String
  deriving DecidableEq, Repr

structure Output where
  description : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalIdentity.toList.all (fun c => c.isAlphanum) = true
  post := fun i o => o.description = i.functionalIdentity

example : Spec.pre { functionalIdentity := "AB12" } ∧
          Spec.post { functionalIdentity := "AB12" } { description := "AB12" } := by
  unfold Spec; decide
