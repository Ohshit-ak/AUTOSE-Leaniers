import ContractForge
open ContractForge

-- 3.4.3/I12: On-line version control must be implemented. That is, the version control system must be available to recover/restore versions at all times.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  versionHistory : List String
  deriving DecidableEq, Repr

structure Output where
  versionHistory : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.versionHistory.Nodup
  post := fun i o => o.versionHistory = i.versionHistory

example : Spec.pre { versionHistory := ["v1", "v2", "v3"] } ∧
          Spec.post { versionHistory := ["v1", "v2", "v3"] } { versionHistory := ["v1", "v2", "v3"] } := by
  unfold Spec; decide
