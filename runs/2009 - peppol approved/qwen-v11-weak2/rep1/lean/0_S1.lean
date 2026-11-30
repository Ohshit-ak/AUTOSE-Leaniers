import ContractForge
open ContractForge

-- 0/S1: This preface provides a short overview about the comments received from the EC and other sources and how these comments and remarks will be taken into consideration in future/ongoing work.
-- compiles: True · rejects_bad_example: None · checked: True

structure Comment where
  text : String
  deriving DecidableEq, Repr

structure Input where
  comments : List Comment
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  message : String
  comments : List Comment
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.comments.length > 0
  post := fun i o => o.updated = true ∧
                     (o.message = "Comments received and processed." ↔ i.comments.length = o.comments.length) ∧
                     (o.message = "No new comments." ↔ o.comments.length = 0)

example : Spec.pre { comments := [{ text := "EC comments" }] } ∧
          Spec.post { comments := [{ text := "EC comments" }] }
                    { updated := true, message := "Comments received and processed.", comments := [{ text := "EC comments" }] } := by
  unfold Spec; decide
