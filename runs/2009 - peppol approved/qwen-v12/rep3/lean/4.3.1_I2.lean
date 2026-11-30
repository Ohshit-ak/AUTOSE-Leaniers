import ContractForge
open ContractForge

-- 4.3.1/I2: flexibility to meet the dynamics of the organisational and legal changes and
-- compiles: True · rejects_bad_example: True · checked: True

structure Change where
  description : String
  impact      : String
  deriving DecidableEq, Repr

structure Input where
  changes : List Change
  deriving DecidableEq, Repr

structure Output where
  adapted : List Change
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.changes.Nodup
  post := fun i o => o.adapted.length = i.changes.length ∧
                     ∀ c ∈ i.changes, o.adapted.contains c ∧
                     (o.adapted = i.changes ↔ i.changes.all (fun c => c.impact = "Legal")) ∧
                     (o.adapted = i.changes ↔ i.changes.all (fun c => c.impact = "Organizational"))

example : Spec.pre { changes := [] } ∧ Spec.post { changes := [] } { adapted := [] } := by
  unfold Spec; decide
