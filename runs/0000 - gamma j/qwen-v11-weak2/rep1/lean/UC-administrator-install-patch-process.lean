import ContractForge
open ContractForge

-- UC-administrator-install-patch-process: Install patch process: Install patches or software updates to the web store.
-- compiles: True · rejects_bad_example: None · checked: True

structure Patch where
  version : Nat
  deriving DecidableEq, Repr

structure Software where
  version : Nat
  deriving DecidableEq, Repr

structure Input where
  currentVersion : Nat
  patches        : List Patch
  deriving DecidableEq, Repr

structure Output where
  updatedVersion : Nat
  success        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.patches.length > 0
  post := fun i o => o.success = true ↔
    (o.updatedVersion = i.currentVersion + 1 ∧
     (∃ p ∈ i.patches, p.version = i.currentVersion + 1) ∧
     o.updatedVersion = i.currentVersion + 1)

example : Spec.pre { currentVersion := 10, patches := [{ version := 11 }] } ∧
          Spec.post { currentVersion := 10, patches := [{ version := 11 }] }
                    { updatedVersion := 11, success := true } := by
  unfold Spec; decide
