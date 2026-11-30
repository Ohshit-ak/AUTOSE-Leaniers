import ContractForge
open ContractForge

-- 4.1.1.3b: It shall also be possible, to allow the driver to change the adhesion conditions; in this case information from trackside has priority.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  adhesion : String
  tracksideAdhesion : String
  deriving DecidableEq, Repr

structure Output where
  adhesion : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.adhesion ≠ "" ∧ i.tracksideAdhesion ≠ ""
  post := fun i o => o.adhesion = i.tracksideAdhesion ∧
                     (i.tracksideAdhesion ≠ i.adhesion → o.adhesion = i.tracksideAdhesion)

example : Spec.pre { adhesion := "normal", tracksideAdhesion := "low" } ∧
          Spec.post { adhesion := "normal", tracksideAdhesion := "low" }
                    { adhesion := "low" } := by
  unfold Spec; decide
