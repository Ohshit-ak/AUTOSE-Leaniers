import ContractForge
open ContractForge

-- 5.2.3.25x: 5.2.3.25x If directed network selection and/or automatic network selection are implemented, the driver shall be informed by means of an audible and visual indication of the new network identity whenever a network change takes place without user intervention. (M) Register and deregister train number
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainNumbers : List String
  networkIdentity : String
  deriving DecidableEq, Repr

structure Output where
  trainNumbers : List String
  networkIdentity : String
  indication : Bool
  deriving DecidableEq, Repr

-- IMPL: Network change indication

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumbers ≠ [] ∧ i.networkIdentity ≠ ""
  post := fun i o => (o.indication = true ↔
    (∃ train ∈ i.trainNumbers, train ≠ "" ∧
     (i.networkIdentity ≠ o.networkIdentity ∧
      (i.networkIdentity = "directed" ∨ i.networkIdentity = "automatic"))))

example : Spec.pre { trainNumbers := ["12345", "67890"], networkIdentity := "directed" } ∧
          Spec.post { trainNumbers := ["12345", "67890"], networkIdentity := "directed" }
                    { trainNumbers := ["12345", "67890"], networkIdentity := "automatic", indication := true } := by
  unfold Spec; decide
