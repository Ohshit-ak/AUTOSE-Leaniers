import ContractForge
open ContractForge

-- 3.2.4.9/S11: Instead such an attestation can be included into VCD stages 3 and 4 if it is sufficiently described through context specific data in multilingual versions (e.g.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  attestation : String
  contextData : List String
  language : String
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.attestation ≠ "" ∧ i.contextData.Nodup ∧ i.language ≠ ""
  post := fun i o => o.included = true ↔
    (i.contextData.any (fun cd => cd.length > 10 ∧ i.language = cd.splitOn ' '?.get 0) = true)

example : Spec.pre { attestation := "Example attestation", contextData := ["en Example data", "fr Données examples"], language := "en" } ∧
          Spec.post { attestation := "Example attestation", contextData := ["en Example data", "fr Données examples"], language := "en" }
                    { included := true } := by
  unfold Spec; decide
