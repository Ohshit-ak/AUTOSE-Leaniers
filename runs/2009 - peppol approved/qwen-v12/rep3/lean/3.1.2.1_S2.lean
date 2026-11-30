import ContractForge
open ContractForge

-- 3.1.2.1/S2: Requirement A list of recognized public authorities that are able to issue certain attestations in a particular Member State MUST be established.
-- compiles: True · rejects_bad_example: True · checked: True

structure RecognizedAuthority where
  name       : String
  jurisdiction: String
  attestationType: String
  deriving DecidableEq, Repr

structure Input where
  authorities : List RecognizedAuthority
  jurisdiction: String
  attestationType : String
  deriving DecidableEq, Repr

structure Output where
  authorities : List RecognizedAuthority
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorities.Nodup ∧
                 (i.authorities.all (fun a => a.jurisdiction = i.jurisdiction)) ∧
                 (i.authorities.all (fun a => a.attestationType = i.attestationType))
  post := fun i o => o.authorities = i.authorities

example : Spec.pre { authorities := [{ name := "Body A", jurisdiction := "MS1", attestationType := "Type X" },
                                      { name := "Body B", jurisdiction := "MS1", attestationType := "Type X" }],
                     jurisdiction := "MS1", attestationType := "Type X" } ∧
          Spec.post { authorities := [{ name := "Body A", jurisdiction := "MS1", attestationType := "Type X" },
                                       { name := "Body B", jurisdiction := "MS1", attestationType := "Type X" }],
                      jurisdiction := "MS1", attestationType := "Type X" }
                    { authorities := [{ name := "Body A", jurisdiction := "MS1", attestationType := "Type X" },
                                      { name := "Body B", jurisdiction := "MS1", attestationType := "Type X" }] } := by
  unfold Spec; decide
