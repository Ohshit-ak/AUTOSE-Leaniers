import ContractForge
open ContractForge

-- 3.11.4/I3: TPM denotes Total Preventative Maintenance
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  TPM : Nat
  failures : Nat
  deriving DecidableEq, Repr

structure Output where
  TPM : Nat
  successfulMaintenances : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 ≤ i.TPM ∧ 0 ≤ i.failures
  post := fun i o => o.TPM = i.TPM ∧
                     (o.successfulMaintenances = i.TPM - i.failures →
                      o.TPM = i.TPM ∧ o.successfulMaintenances = i.TPM - i.failures) ∧
                     (o.successfulMaintenances = i.TPM - i.failures →
                      o.TPM = i.TPM ∧ o.successfulMaintenances = i.TPM - i.failures)

example : Spec.pre { TPM := 10, failures := 3 } ∧
          Spec.post { TPM := 10, failures := 3 }
                    { TPM := 10, successfulMaintenances := 7 } := by
  unfold Spec; decide
