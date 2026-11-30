import ContractForge
open ContractForge

-- 3/registration/S1: Citizens can register their complaints with police and then based on the evidence, facts and following investigation, police shall take the complaint forward.
-- compiles: True · rejects_bad_example: True · checked: True

structure Complaint where
  complaintId : Nat
  citizenId   : Nat
  description : String
  evidence    : List String
  status      : String
  deriving DecidableEq, Repr

structure Input where
  citizenId   : Nat
  description : String
  evidence    : List String
  deriving DecidableEq, Repr

structure Output where
  complaintId : Nat
  status      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.citizenId ≠ 0 ∧ i.description ≠ "" ∧ i.evidence.Nodup
  post := fun i o => o.complaintId = i.citizenId * 1000 + 1 ∧
                     o.status = "Forwarded" ∧
                     o.complaintId ≠ 0

example : Spec.pre { citizenId := 123, description := "Theft from my house", evidence := ["Witness statement", "Security camera footage"] } ∧
          Spec.post { citizenId := 123, description := "Theft from my house", evidence := ["Witness statement", "Security camera footage"] }
                    { complaintId := 123001, status := "Forwarded" } := by
  unfold Spec; decide
