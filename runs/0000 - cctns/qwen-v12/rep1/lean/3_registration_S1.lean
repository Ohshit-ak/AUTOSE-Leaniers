import ContractForge
open ContractForge

-- 3/registration/S1: Citizens can register their complaints with police and then based on the evidence, facts and following investigation, police shall take the complaint forward.
-- compiles: False · rejects_bad_example: None · checked: False

structure Complaint where
  complaintId : Nat
  citizenId   : Nat
  description : String
  evidence    : String
  status      : String
  deriving DecidableEq, Repr

structure Input where
  complaints : List Complaint
  citizenId  : Nat
  description: String
  evidence   : String
  deriving DecidableEq, Repr

structure Output where
  complaintId : Nat
  status      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.citizenId ≠ 0 ∧ i.description ≠ "" ∧ i.evidence ≠ ""
  post := fun i o => o.complaintId = i.complaints.length + 1 ∧
                     o.status = "Forwarded" ∧
                     i.complaints.count (fun c => c.citizenId = i.citizenId ∧
                                                  c.description = i.description ∧
                                                  c.evidence = i.evidence) = 0

example : Spec.pre { complaints := [{ complaintId := 1, citizenId := 101, description := "Theft", evidence := "Witness" }],
                     citizenId := 101, description := "Theft", evidence := "Witness" } ∧
          Spec.post { complaints := [{ complaintId := 1, citizenId := 101, description := "Theft", evidence := "Witness" }],
                      citizenId := 101, description := "Theft", evidence := "Witness" }
                    { complaintId := 2, status := "Forwarded" } := by
  unfold Spec; decide
