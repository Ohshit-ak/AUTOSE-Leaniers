import ContractForge
open ContractForge

-- 4.2/S10: Since the VCD implementation also touches national demands for existing infrastructures to access and retrieve evidences from issuing bodies (see the lower part of Country A in Figure 21), such infrastructures and required identity and access management for accessing local issuing bodies are considered as parts of national infrastructures where PEPPOL will embark on.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  infrastructures : List String
  identityManagement : Bool
  deriving DecidableEq, Repr

structure Output where
  infrastructures : List String
  identityManagement : Bool
  evidencesAccessible : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.identityManagement = true
  post := fun i o => o.infrastructures = i.infrastructures ∧
                     o.identityManagement = i.identityManagement ∧
                     o.evidencesAccessible = true

example : Spec.pre { infrastructures := ["A", "B", "C"], identityManagement := true } ∧
          Spec.post { infrastructures := ["A", "B", "C"], identityManagement := true }
                     { infrastructures := ["A", "B", "C"], identityManagement := true, evidencesAccessible := true } := by
  unfold Spec; decide
