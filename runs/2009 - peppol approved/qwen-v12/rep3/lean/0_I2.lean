import ContractForge
open ContractForge

-- 0/I2: The goals of chapter 3 will be described in more detail. The term "framework" thereby seems to be misleading and will be replaced by a more suitable expression. The general descriptions and structure of chapter 3 will be maintained. Responding to criticism from the review, strong interconnections will be added to the subsequent deliverable D2.2, which will give a more detailed description of the organisational, semantic, technical and legal specifications of the VCD concept. In D2.2., the requirements stated in D 2.1 will be reconsidered and transformed into a tabular collection of functional and non-functional requirements grouped for different components of the overall VCD concept (see subsequent contents of D 2.2)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  requirements : List String
  deriving DecidableEq, Repr

structure Output where
  functionalRequirements : List String
  nonFunctionalRequirements : List String
  components : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.requirements ≠ []
  post := fun i o => 
    (∀ r ∈ i.requirements, r ∈ o.functionalRequirements ∨ r ∈ o.nonFunctionalRequirements) ∧
    (o.functionalRequirements.length + o.nonFunctionalRequirements.length = i.requirements.length) ∧
    (o.components.length = 4) ∧
    (o.components = ["organisational", "semantic", "technical", "legal"])

example : Spec.pre { requirements := ["requirement1", "requirement2"] } ∧
          Spec.post { requirements := ["requirement1", "requirement2"],
                      functionalRequirements := ["requirement1", "requirement2"],
                      nonFunctionalRequirements := [],
                      components := ["organisational", "semantic", "technical", "legal"] } := by
  unfold Spec; decide
