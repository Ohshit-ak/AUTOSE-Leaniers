import ContractForge
open ContractForge

-- Design Constraints/S2#6: The following part will explain how the systems will validate every information during claim entry.
-- compiles: True · rejects_bad_example: None · checked: True

structure Claim where
  patientID : String
  doctorID  : String
  amount    : Nat
  deriving DecidableEq, Repr

structure Input where
  claims : List Claim
  deriving DecidableEq, Repr

structure Output where
  validClaims : List Claim
  invalidClaims : List Claim
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.Nodup
  post := fun i o =>
    (o.validClaims.length + o.invalidClaims.length = i.claims.length) ∧
    (∀ c ∈ o.validClaims, 0 < c.amount ∧ c.patientID.toList.all Char.isAlpha = true ∧ c.doctorID.toList.all Char.isAlpha = true) ∧
    (∀ c ∈ o.invalidClaims, c.patientID.toList.all Char.isAlpha = true ∧ c.doctorID.toList.all Char.isAlpha = true ∧ (c.amount = 0 ∨ c.amount < 0))

example : Spec.pre { claims := [] } ∧ Spec.post { claims := [] } { validClaims := [], invalidClaims := [] } := by
  unfold Spec; decide
