import ContractForge
open ContractForge

-- 3.4.3/I12: On-line version control must be implemented. That is, the version control system must be available to recover/restore versions at all times.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { version := x.records.map (fun r => r.version).max,
    content := x.records.find (fun r => r.version = x.records.map (fun r' => r'.version).max).content }
