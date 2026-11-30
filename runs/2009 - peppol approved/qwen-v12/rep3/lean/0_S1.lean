import ContractForge
open ContractForge

-- 0/S1: This preface provides a short overview about the comments received from the EC and other sources and how these comments and remarks will be taken into consideration in future/ongoing work.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  commentsEC : List String
  otherSources : List String
  deriving DecidableEq, Repr

structure Output where
  preface : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.commentsEC ≠ [] ∧ i.otherSources ≠ []
  post := fun i o => o.preface = "This preface provides a short overview about the comments received from the EC and other sources and how these comments and remarks will be taken into consideration in future/ongoing work."

example : Spec.pre { commentsEC := ["Comment 1 from EC", "Comment 2 from EC"], otherSources := ["Source 1", "Source 2"] } ∧
          Spec.post { commentsEC := ["Comment 1 from EC", "Comment 2 from EC"], otherSources := ["Source 1", "Source 2"] }
                    { preface := "This preface provides a short overview about the comments received from the EC and other sources and how these comments and remarks will be taken into consideration in future/ongoing work." } := by
  set_option maxRecDepth 1000 in
  unfold Spec; decide
