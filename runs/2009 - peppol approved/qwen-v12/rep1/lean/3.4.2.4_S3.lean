import ContractForge
open ContractForge

-- 3.4.2.4/S3: In the public procurement business process, as in other electronic business processes, electronic identity is a key element for two main purposes: Avoiding unauthorized use of individuals identity Assuring to administrations that individuals are the persons they claim to be and have the mandate they claim to have" (Bausa O. and Boujraf A. 2009) Requirement Every party participating MUST be uniquely identifiable
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  partyId : String
  party   : String
  mandate : Bool
  deriving DecidableEq, Repr

structure Output where
  partyId : String
  party   : String
  mandate : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.partyId ≠ ""
  post := fun i o => (o.partyId = i.partyId) ∧
                     (o.party = i.party) ∧
                     (o.mandate = i.mandate)

example : Spec.pre { partyId := "ID123", party := "Company X", mandate := true } ∧
          Spec.post { partyId := "ID123", party := "Company X", mandate := true }
                     { partyId := "ID123", party := "Company X", mandate := true } := by
  unfold Spec; decide
