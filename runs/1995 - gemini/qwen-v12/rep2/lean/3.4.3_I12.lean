import ContractForge
open ContractForge

-- 3.4.3/I12: On-line version control must be implemented. That is, the version control system must be available to recover/restore versions at all times.
-- compiles: True · rejects_bad_example: True · checked: True

structure VersionControlRecord where
  version : Nat
  content : String
  deriving DecidableEq, Repr

structure Input where
  records : List VersionControlRecord
  deriving DecidableEq, Repr

structure Output where
  version : Nat
  content : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.records.Nodup
  post := fun i o => o.version ≤ i.records.length ∧
                     ∃ r ∈ i.records, r.version = o.version ∧ r.content = o.content

example : Spec.pre { records := [{ version := 1, content := "v1" },
                                  { version := 2, content := "v2" }] } ∧
          Spec.post { records := [{ version := 1, content := "v1" },
                                   { version := 2, content := "v2" }] }
                    { version := 2, content := "v2" } := by
  unfold Spec; decide
