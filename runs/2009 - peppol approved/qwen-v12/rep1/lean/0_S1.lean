import ContractForge
open ContractForge

-- 0/S1: This preface provides a short overview about the comments received from the EC and other sources and how these comments and remarks will be taken into consideration in future/ongoing work.
-- compiles: True · rejects_bad_example: True · checked: True

structure CommentSummary where
  commentsReceived : List String
  remarksAddressed : List String
  futureWorkPlan   : String
  deriving DecidableEq, Repr

structure OutputSummary where
  commentsReceived : List String
  remarksAddressed : List String
  futureWorkPlan   : String
  deriving DecidableEq, Repr

def Spec : Contract CommentSummary OutputSummary where
  pre  := fun i => True
  post := fun i o => o.commentsReceived = i.commentsReceived ∧
                     o.remarksAddressed = i.remarksAddressed ∧
                     o.futureWorkPlan = i.futureWorkPlan

example : Spec.pre { commentsReceived := ["EC comment 1", "EC comment 2"],
                     remarksAddressed := ["Remark 1"],
                     futureWorkPlan := "Plan completed" } ∧
          Spec.post { commentsReceived := ["EC comment 1", "EC comment 2"],
                      remarksAddressed := ["Remark 1"],
                      futureWorkPlan := "Plan completed" }
                    { commentsReceived := ["EC comment 1", "EC comment 2"],
                      remarksAddressed := ["Remark 1"],
                      futureWorkPlan := "Plan completed" } := by
  unfold Spec; decide
