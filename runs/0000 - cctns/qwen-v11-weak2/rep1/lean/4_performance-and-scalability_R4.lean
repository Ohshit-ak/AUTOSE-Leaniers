import ContractForge
open ContractForge

-- 4/performance-and-scalability/R4: The System must be able to retrieve and display within 20 seconds the case which has not been accessed within the previous 2 months, regardless of storage capacity or number of cases in the system. This requirement is intended to allow for cases where cases used infrequently are stored on slower media than more active records.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  cases : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  caseId        : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => o.elapsedMicros ≤ 20000000 ∧
                     (o.caseId = i.cases.getLastD "" ∧
                      ∃ c ∈ i.cases, c ≠ o.caseId ∧
                      (c.length < o.caseId.length ∨
                       (c.length = o.caseId.length ∧
                        (c < o.caseId ↔
                         ∃ j ∈ i.cases, j ≠ c ∧ j < c ∧
                         (j.length < c.length ∨
                          (j.length = c.length ∧ j < c))))))

example : Spec.pre { cases := ["case1", "case2", "case3"], elapsedMicros := 15000000 } ∧
          Spec.post { cases := ["case1", "case2", "case3"], elapsedMicros := 15000000 }
                    { elapsedMicros := 15000000, caseId := "case3" } := by
  unfold Spec; decide
