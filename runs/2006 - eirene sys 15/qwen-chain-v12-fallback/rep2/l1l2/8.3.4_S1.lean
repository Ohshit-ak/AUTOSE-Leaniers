import ContractForge
open ContractForge

-- 8.3.4/S1: Any group call controller who wishes to stop talking shall indicate his wish, for example by releasing the PTT button, whereupon the 3-digit DTMF sequence "#**" shall be transferred.

-- L0 spec

structure Input where
  pttReleased : Bool
  dtmfSequence : String
  deriving DecidableEq, Repr

structure Output where
  muted : Bool
  dtmfSequence : String
  deriving DecidableEq, Repr

-- Helper def to check the DTMF sequence
def DTMFSequenceCorrect (i : Input) : Prop :=
  i.pttReleased ∧ i.dtmfSequence = "#**"

def Spec : Contract Input Output where
  pre  := fun i => i.pttReleased
  post := fun i o => (o.muted = true ↔ i.pttReleased) ∧
                     (o.dtmfSequence = "#**" ↔ i.pttReleased)

example : Spec.pre { pttReleased := true, dtmfSequence := "#**" } ∧
          Spec.post { pttReleased := true, dtmfSequence := "#**" }
                    { muted := true, dtmfSequence := "#**" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { muted := decide (x.pttReleased),
    dtmfSequence := if x.pttReleased then "#**" else "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
