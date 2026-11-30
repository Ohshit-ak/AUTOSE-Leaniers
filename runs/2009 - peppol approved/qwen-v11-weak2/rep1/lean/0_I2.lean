import ContractForge
open ContractForge

-- 0/I2: The goals of chapter 3 will be described in more detail. The term "framework" thereby seems to be misleading and will be replaced by a more suitable expression. The general descriptions and structure of chapter 3 will be maintained. Responding to criticism from the review, strong interconnections will be added to the subsequent deliverable D2.2, which will give a more detailed description of the organisational, semantic, technical and legal specifications of the VCD concept. In D2.2., the requirements stated in D 2.1 will be reconsidered and transformed into a tabular collection of functional and non-functional requirements grouped for different components of the overall VCD concept (see subsequent contents of D 2.2)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  requirements : List String
  deriving DecidableEq, Repr

structure Output where
  transformedRequirements : List (String × String)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requirements.length > 0
  post := fun i o => o.transformedRequirements.length = i.requirements.length ∧
                     ∀ r ∈ i.requirements, ∃ (func, nonFunc) ∈ o.transformedRequirements, r = func ∧ nonFunc = ""

example : Spec.pre { requirements := ["Goal 1: Describe chapter 3 in detail", "Goal 2: Replace 'framework' with a suitable term"] } ∧
          Spec.post { requirements := ["Goal 1: Describe chapter 3 in detail", "Goal 2: Replace 'framework' with a suitable term"] }
                    { transformedRequirements := [("Describe chapter 3 in detail", ""), ("Replace 'framework' with a suitable term", "")] } := by
  unfold Spec; decide
