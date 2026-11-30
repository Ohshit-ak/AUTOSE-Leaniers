import ContractForge
open ContractForge

-- 3/registration/S1: Citizens can register their complaints with police and then based on the evidence, facts and following investigation, police shall take the complaint forward.
-- compiles: True · rejects_bad_example: True · checked: True

structure Complaint where
  citizenID : Nat
  complaint : String
  evidence   : String
  deriving DecidableEq, Repr

structure Input where
  citizenID : Nat
  complaint : String
  evidence  : String
  casesOpen : List Nat
  deriving DecidableEq, Repr

structure Output where
  caseID   : Nat
  forwarded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.citizenID ≠ 0 ∧ i.complaint ≠ "" ∧ i.evidence ≠ ""
  post := fun i o => (o.forwarded = true ↔
    ∃ c ∈ i.casesOpen, c = i.citizenID) ∧
    (o.forwarded = false → o.caseID = 0)

example : Spec.pre { citizenID := 1, complaint := "Theft at home", evidence := "Police report", casesOpen := [1, 2] } ∧
          Spec.post { citizenID := 1, complaint := "Theft at home", evidence := "Police report", casesOpen := [1, 2] }
                    { caseID := 3, forwarded := true } := by
  unfold Spec; decide
