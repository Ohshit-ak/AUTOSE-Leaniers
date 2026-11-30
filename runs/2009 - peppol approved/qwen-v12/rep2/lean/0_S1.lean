import ContractForge
open ContractForge

-- 0/S1: This preface provides a short overview about the comments received from the EC and other sources and how these comments and remarks will be taken into consideration in future/ongoing work.
-- compiles: True · rejects_bad_example: True · checked: True

structure Preface where
  commentsReceived : String
  remarksConsidered : String
  futureWork : String
  deriving DecidableEq, Repr

def Spec : Contract Preface Preface where
  pre  := fun _ => True
  post := fun p o => (o.futureWork.length ≤ 50 ↔ o.futureWork = p.futureWork) ∧
                     (o.futureWork.length > 50 ↔ o.futureWork = "Long detailed plan for future work")

example : Spec.pre { commentsReceived := "Comments from EC", remarksConsidered := "Remarks to be considered", futureWork := "Short overview" } ∧
          Spec.post { commentsReceived := "Comments from EC", remarksConsidered := "Remarks to be considered", futureWork := "Short overview" }
                    { commentsReceived := "Comments from EC", remarksConsidered := "Remarks to be considered", futureWork := "Short overview" } := by
  unfold Spec; decide
