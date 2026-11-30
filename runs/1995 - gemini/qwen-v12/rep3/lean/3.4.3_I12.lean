import ContractForge
open ContractForge

-- 3.4.3/I12: On-line version control must be implemented. That is, the version control system must be available to recover/restore versions at all times.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  version : Nat
  versionControlAvailable : Bool
  deriving DecidableEq, Repr

structure Output where
  versionControlAvailable : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.versionControlAvailable
  post := fun i o => o.versionControlAvailable = i.versionControlAvailable

example : Spec.pre { version := 5, versionControlAvailable := true } ∧
          Spec.post { version := 5, versionControlAvailable := true }
                    { versionControlAvailable := true } := by
  unfold Spec; decide
