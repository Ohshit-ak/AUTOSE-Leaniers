import ContractForge
open ContractForge

-- REQ-8: Results will be arranged in length/date/alphabetical order by clicking on the column headers.
-- compiles: True · rejects_bad_example: True · checked: True

structure Video where
  title   : String
  length  : Nat
  date    : Nat  -- in days since epoch
  deriving DecidableEq, Repr

structure Input where
  videos : List Video
  deriving DecidableEq, Repr

structure Output where
  videos : List Video
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => List.Pairwise (fun a b => a.length ≤ b.length) o.videos ∧
                     List.Pairwise (fun a b => a.date ≤ b.date) o.videos ∧
                     List.Pairwise (fun a b => a.title ≤ b.title) o.videos ∧
                     List.Perm i.videos o.videos

example : Spec.pre { videos := [] } ∧ Spec.post { videos := [] } { videos := [] } := by
  unfold Spec; decide
