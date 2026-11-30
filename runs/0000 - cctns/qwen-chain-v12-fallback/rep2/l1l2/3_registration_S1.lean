import ContractForge
open ContractForge

-- 3/registration/S1: Citizens can register their complaints with police and then based on the evidence, facts and following investigation, police shall take the complaint forward.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { complaintId := x.citizenId * 1000 + 1,
    status := "Forwarded" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
