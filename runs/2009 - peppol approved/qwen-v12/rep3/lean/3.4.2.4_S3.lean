import ContractForge
open ContractForge

-- 3.4.2.4/S3: In the public procurement business process, as in other electronic business processes, electronic identity is a key element for two main purposes: Avoiding unauthorized use of individuals identity Assuring to administrations that individuals are the persons they claim to be and have the mandate they claim to have" (Bausa O. and Boujraf A. 2009) Requirement Every party participating MUST be uniquely identifiable
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  parties : List String
  deriving DecidableEq, Repr

structure Output where
  parties : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.parties.Nodup
  post := fun i o => o.parties = i.parties ∧ o.parties.Nodup

example : Spec.pre { parties := ["Alice", "Bob", "Charlie"] } ∧
          Spec.post { parties := ["Alice", "Bob", "Charlie"] }
                     { parties := ["Alice", "Bob", "Charlie"] } := by
  unfold Spec; decide
