import ContractForge
open ContractForge

-- 1.1/S4: When a contracting authority publishes a contract notice, it shall include the selection, qualification and nonexclusion criteria.

-- L0 spec

structure Input where
  criteria : List String
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  notice : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ []
  post := fun i o => (o.included = true ↔
    ∃ c ∈ i.criteria, c ≠ "") ∧
    (o.included = false → o.notice = "Contract Notice without selection criteria")

example : Spec.pre { criteria := ["Experience in public procurement", "Financial stability"] } ∧
          Spec.post { criteria := ["Experience in public procurement", "Financial stability"] }
                    { included := true, notice := "Contract Notice with selection criteria" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  included : Bool
  deriving DecidableEq, Repr

def ComputeIncludedContract : Contract Input Mid where
  pre  := fun i => i.criteria ≠ []
  post := fun i m => m.included = true ↔
    ∃ c ∈ i.criteria, c ≠ ""

def GenerateNoticeContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.included = true → o.included = true) ∧
                     (m.included = false → o.notice = "Contract Notice without selection criteria")
