import ContractForge
open ContractForge

-- 3/registration/S1: Citizens can register their complaints with police and then based on the evidence, facts and following investigation, police shall take the complaint forward.

-- L0 spec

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
  post := fun i o => (o.complaintId = i.complaints.length + 1 ∧ o.status = "forwarded") ↔
                     ∃ c ∈ i.complaints, c.citizenId = i.citizenId ∧
                     c.description = i.description ∧
                     c.evidence = i.evidence ∧
                     c.status = "new"

example : Spec.pre { complaints := [{ complaintId := 1, citizenId := 1, description := "Theft", evidence := "Witness", status := "new" }], citizenId := 1, description := "Theft", evidence := "Witness" } ∧ Spec.post { complaints := [{ complaintId := 1, citizenId := 1, description := "Theft", evidence := "Witness", status := "new" }], citizenId := 1, description := "Theft", evidence := "Witness" } { complaintId := 2, status := "forwarded" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { complaintId := x.complaints.length + 1, status := "forwarded" }
