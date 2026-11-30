import ContractForge
open ContractForge

-- UC-administrator-install-patch-process: Install patch process: Install patches or software updates to the web store.

-- L0 spec

structure Patch where
  version : String
  deriving DecidableEq, Repr

structure Input where
  webStoreVersion : String
  patches         : List Patch
  deriving DecidableEq, Repr

structure Output where
  webStoreVersion : String
  patchVersion    : String
  success         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.webStoreVersion ≠ ""
  post := fun i o => o.success ↔
    ∃ p ∈ i.patches, p.version = i.webStoreVersion ∧
    (o.webStoreVersion = p.version ∧ o.patchVersion = p.version)

example : Spec.pre { webStoreVersion := "1.2.3", patches := [{ version := "1.2.3" },
                                                              { version := "1.2.4" }] } ∧
          Spec.post { webStoreVersion := "1.2.3", patches := [{ version := "1.2.3" },
                                                               { version := "1.2.4" }] }
                    { webStoreVersion := "1.2.3", patchVersion := "1.2.3", success := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { webStoreVersion := x.webStoreVersion,
    patchVersion := match x.patches.find? fun p => p.version = x.webStoreVersion with
                    | some p => p.version
                    | none => "",
    success := x.patches.any fun p => p.version = x.webStoreVersion }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
