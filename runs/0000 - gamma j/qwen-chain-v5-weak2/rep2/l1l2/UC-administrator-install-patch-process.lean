import ContractForge
open ContractForge

-- UC-administrator-install-patch-process: Install patch process: Install patches or software updates to the web store.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { updatedVersion := x.currentVersion + 1,
    success := x.patches.any (fun p => p.version = x.currentVersion + 1) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
