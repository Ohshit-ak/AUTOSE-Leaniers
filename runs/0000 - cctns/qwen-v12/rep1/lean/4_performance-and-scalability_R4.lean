import ContractForge
open ContractForge

-- 4/performance-and-scalability/R4: The System must be able to retrieve and display within 20 seconds the case which has not been accessed within the previous 2 months, regardless of storage capacity or number of cases in the system. This requirement is intended to allow for cases where cases used infrequently are stored on slower media than more active records.
-- compiles: False · rejects_bad_example: None · checked: False

structure Case where
  id : Nat
  lastAccessed : Nat
  deriving DecidableEq, Repr

structure Input where
  cases : List Case
  deriving DecidableEq, Repr

structure Output where
  case : Option Case
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => (o.case ≠ none ↔
    ∃ c ∈ i.cases, c.lastAccessed < i.cases.map (fun c' => c'.lastAccessed).min - 60 * 24 * 60 * 60) ∧
    o.elapsedMicros ≤ 20000000

example : Spec.pre { cases := [{ id := 1, lastAccessed := 1577836800 },
                                { id := 2, lastAccessed := 1577836801 }] } ∧
          Spec.post { cases := [{ id := 1, lastAccessed := 1577836800 },
                                { id := 2, lastAccessed := 1577836801 }],
                      elapsedMicros := 10000000 } := by
  unfold Spec; decide
