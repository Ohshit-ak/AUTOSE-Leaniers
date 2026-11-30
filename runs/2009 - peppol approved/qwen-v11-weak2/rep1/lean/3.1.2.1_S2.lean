import ContractForge
open ContractForge

-- 3.1.2.1/S2: Requirement A list of recognized public authorities that are able to issue certain attestations in a particular Member State MUST be established.
-- compiles: True · rejects_bad_example: None · checked: False

structure RecognizedAuthority where
  name : String
  memberState : String
  attestationType : String
  deriving DecidableEq, Repr

structure Input where
  authorities : List RecognizedAuthority
  memberState : String
  attestationType : String
  deriving DecidableEq, Repr

structure Output where
  recognized : List RecognizedAuthority
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorities.Nodup ∧
                 i.memberState ≠ "" ∧
                 i.attestationType ≠ ""
  post := fun i o => o.recognized.length ≤ i.authorities.length ∧
                     ∀ a ∈ o.recognized, a.memberState = i.memberState ∧
                     a.attestationType = i.attestationType ∧
                     a ∈ i.authorities

example : Spec.pre { authorities := [{ name := "Body A", memberState := "MS1", attestationType := "Type X" },
                                      { name := "Body B", memberState := "MS1", attestationType := "Type X" }],
                     memberState := "MS1", attestationType := "Type X" } ∧
          Spec.post { authorities := [{ name := "Body A", memberState := "MS1", attestationType := "Type X" },
                                       { name := "Body B", memberState := "MS1", attestationType := "Type X" }],
                      memberState := "MS1", attestationType := "Type X" }
                    { recognized := [{ name := "Body A", memberState := "MS1", attestationType := "Type X" },
                                     { name := "Body B", memberState := "MS1", attestationType := "Type X" }] } := by
  unfold Spec; decide
