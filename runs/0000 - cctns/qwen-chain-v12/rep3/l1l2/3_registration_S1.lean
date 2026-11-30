import ContractForge
open ContractForge

-- 3/registration/S1: Citizens can register their complaints with police and then based on the evidence, facts and following investigation, police shall take the complaint forward.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { caseID := if ∃ c ∈ x.casesOpen, c = x.citizenID then 0 else 0,
    forwarded := decide (∃ c ∈ x.casesOpen, c = x.citizenID) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
