import ContractForge
open ContractForge

-- 3.4.2/S7: In any case, remote operation must include remote monitoring from the Gemini 8m Telescopes base facilities, together with access tools for diagnostic and test use.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  remoteMonitoring : Bool
  diagnosticAccess  : Bool
  testAccess        : Bool
  deriving DecidableEq, Repr

structure Output where
  remoteMonitoring : Bool
  diagnosticAccess  : Bool
  testAccess        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.remoteMonitoring = true
  post := fun i o => o.remoteMonitoring = true ∧
                     o.diagnosticAccess = i.diagnosticAccess ∧
                     o.testAccess = i.testAccess

example : Spec.pre { remoteMonitoring := true, diagnosticAccess := true, testAccess := true } ∧
          Spec.post { remoteMonitoring := true, diagnosticAccess := true, testAccess := true }
                     { remoteMonitoring := true, diagnosticAccess := true, testAccess := true } := by
  unfold Spec; decide
