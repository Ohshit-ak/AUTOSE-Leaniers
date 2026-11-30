import ContractForge
open ContractForge

-- 3.1.1.3.1/S1: There shall be a maximum number of heating or cooling u nits that can be on at any given time.

-- L0 spec

structure Input where
  maxUnits : Nat
  unitStatus : List Bool
  deriving DecidableEq, Repr

structure Output where
  unitStatus : List Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.maxUnits > 0 ∧ i.unitStatus.Nodup
  post := fun i o => o.unitStatus.length ≤ i.maxUnits ∧
                     (∀ b ∈ o.unitStatus, b = i.unitStatus.contains b) ∧
                     (o.unitStatus.length < i.unitStatus.length →
                      o.unitStatus.length = i.maxUnits ∧
                      o.unitStatus.Nodup)

example : Spec.pre { maxUnits := 5, unitStatus := [] } ∧ Spec.post { maxUnits := 5, unitStatus := [] } { unitStatus := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { unitStatus := (x.unitStatus.filter (fun b => decide (b = x.unitStatus.contains b))).take x.maxUnits
    | result =>
      let len := result.unitStatus.length;
      let orig_len := x.unitStatus.length;
      if len < orig_len then
        { len = x.maxUnits, result.unitStatus.Nodup }
      else
        true }
