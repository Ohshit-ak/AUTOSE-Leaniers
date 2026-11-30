import ContractForge
open ContractForge

-- 4.14.7/I5: The COE Data Engineering Team's Role. Tags and semantics will be analyzed to identify opportunities to consolidate tags towards a single or a minimal number of representations. A "market forces" model can also guide COE Data Engineering in identifying the weak candidates from the strong.8
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  tags : List String
  deriving DecidableEq, Repr

structure Output where
  consolidatedTags : List String
  weakCandidates : List String
  deriving DecidableEq, Repr

def isStrongTag (tag : String) : Bool :=
  tag.length ≥ 5

def isWeakTag (tag : String) : Bool :=
  tag.length < 3

def consolidateTags (tags : List String) : List String :=
  let strongTags := tags.filter (fun t => isStrongTag t)
  let weakTags := tags.filter (fun t => isWeakTag t)
  strongTags ++ weakTags

def Spec : Contract Input Output where
  pre  := fun i => i.tags.Nodup
  post := fun i o =>
    o.consolidatedTags = consolidateTags i.tags ∧
    o.weakCandidates = i.tags.filter isWeakTag

example : Spec.pre { tags := ["tag1", "tag2", "tag3"] } ∧ Spec.post { tags := ["tag1", "tag2", "tag3"] } { consolidatedTags := [], weakCandidates := [] } := by
  unfold Spec; decide
