import ContractForge
open ContractForge

-- 8.3.4/S1: Any group call controller who wishes to stop talking shall indicate his wish, for example by releasing the PTT button, whereupon the 3-digit DTMF sequence "#**" shall be transferred.
-- compiles: True · rejects_bad_example: True · checked: True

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
