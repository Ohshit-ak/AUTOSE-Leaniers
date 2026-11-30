import ContractForge
open ContractForge

-- 9.2.1.2: 9.2.1.2 Each mobile shall be identified by a unique telephone number. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  phoneNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  phoneNumbers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.phoneNumbers.Nodup
  post := fun i o => o.phoneNumbers.Nodup ∧
                     (∀ pn ∈ o.phoneNumbers, pn ∈ i.phoneNumbers) ∧
                     o.phoneNumbers.length = i.phoneNumbers.length

example : Spec.pre { phoneNumbers := ["1234567890", "2345678901"] } ∧
          Spec.post { phoneNumbers := ["1234567890", "2345678901"] }
                    { phoneNumbers := ["1234567890", "2345678901"] } := by
  unfold Spec; decide
