import ContractForge
open ContractForge

-- 2.5.9/S1: Systems supporting OM must be able to receive, parse and process messages for countermeasures that have been administered.

-- L0 spec

structure Countermeasure where
  id     : Nat
  name   : String
  dose   : Nat
  status : String
  deriving DecidableEq, Repr

structure Message where
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

structure Input where
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasures.Nodup
  post := fun i o => o.processed = true ↔
    i.countermeasures.all (fun cm => cm.status = "administered")

example : Spec.pre { countermeasures := [{ id := 1, name := "VaxA", dose := 2, status := "administered" }, { id := 2, name := "VaxB", dose := 1, status := "not administered" }] } ∧ Spec.post { countermeasures := [{ id := 1, name := "VaxA", dose := 2, status := "administered" }, { id := 2, name := "VaxB", dose := 1, status := "not administered" }] } { processed := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { processed := decide (x.countermeasures.all (fun cm => cm.status = "administered")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
