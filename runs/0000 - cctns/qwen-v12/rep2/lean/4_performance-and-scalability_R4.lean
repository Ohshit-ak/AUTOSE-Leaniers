import ContractForge
open ContractForge

-- 4/performance-and-scalability/R4: The System must be able to retrieve and display within 20 seconds the case which has not been accessed within the previous 2 months, regardless of storage capacity or number of cases in the system. This requirement is intended to allow for cases where cases used infrequently are stored on slower media than more active records.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  cases : List String
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  caseNotAccessed : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.length > 0
  post := fun i o => o.elapsedMicros ≤ 20000000 ∧
                     (o.caseNotAccessed ∈ i.cases) ∧
                     (∃ c ∈ i.cases, c ≠ o.caseNotAccessed ∧
                      ∃ t : Nat, t < 60 * 24 * 30 ∧
                      ∀ c' ∈ i.cases, c' ≠ c →
                      (c' ∈ i.cases ∧ ∃ t' : Nat, t' < 60 * 24 * 30 ∧ t' > t))

example : Spec.pre { cases := ["case1", "case2", "case3"] } ∧
          Spec.post { cases := ["case1", "case2", "case3"], elapsedMicros := 15000000 }
                    { elapsedMicros := 15000000, caseNotAccessed := "case2" } := by
  unfold Spec; decide
