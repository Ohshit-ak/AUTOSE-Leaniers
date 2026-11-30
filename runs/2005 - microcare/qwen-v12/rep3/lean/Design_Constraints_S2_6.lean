import ContractForge
open ContractForge

-- Design Constraints/S2#6: The following part will explain how the systems will validate every information during claim entry.
-- compiles: True · rejects_bad_example: True · checked: True

structure Claim where
  claimId   : Nat
  patientId : Nat
  doctorId  : Nat
  amount    : Nat
  status    : String
  deriving DecidableEq, Repr

structure Input where
  claims     : List Claim
  patientIds : List Nat
  doctorIds  : List Nat
  deriving DecidableEq, Repr

structure Output where
  validClaims : List Claim
  invalidClaims : List Claim
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.patientIds.Nodup ∧ i.doctorIds.Nodup
  post := fun i o => 
    o.validClaims.length + o.invalidClaims.length = i.claims.length ∧
    o.validClaims.all (fun c => ∃ p ∈ i.patientIds, ∃ d ∈ i.doctorIds, p = c.patientId ∧ d = c.doctorId) ∧
    o.invalidClaims.all (fun c => ¬ (∃ p ∈ i.patientIds, ∃ d ∈ i.doctorIds, p = c.patientId ∧ d = c.doctorId))

example : Spec.pre { claims := [{ claimId := 1, patientId := 101, doctorId := 201, amount := 500, status := "new" },
                                 { claimId := 2, patientId := 102, doctorId := 202, amount := 600, status := "new" }],
                     patientIds := [101, 102, 103],
                     doctorIds := [201, 202, 203] } ∧
          Spec.post { claims := [{ claimId := 1, patientId := 101, doctorId := 201, amount := 500, status := "new" },
                                  { claimId := 2, patientId := 102, doctorId := 202, amount := 600, status := "new" }],
                      patientIds := [101, 102, 103],
                      doctorIds := [201, 202, 203] }
                    { validClaims := [{ claimId := 1, patientId := 101, doctorId := 201, amount := 500, status := "new" },
                                      { claimId := 2, patientId := 102, doctorId := 202, amount := 600, status := "new" }],
                      invalidClaims := [] } := by
  unfold Spec; decide
