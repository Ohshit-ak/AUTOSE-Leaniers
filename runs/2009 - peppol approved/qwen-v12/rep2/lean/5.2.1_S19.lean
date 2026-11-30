import ContractForge
open ContractForge

-- 5.2.1/S19: Structural data of evidence will provide guidance for foreign contracting authorities to understand the evidences contained within a VCD and they can trust that general information since it is provided by national VCD service providers that take the role of trusted parties.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vcdServiceProvider : String
  evidence           : String
  deriving DecidableEq, Repr

structure Output where
  trusted           : Bool
  guidanceProvided  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcdServiceProvider ≠ "" ∧ i.evidence ≠ ""
  post := fun i o => (o.trusted = true ↔ i.vcdServiceProvider = "trustedParty") ∧
                     (o.guidanceProvided = true ↔
                      i.evidence.toList.all (fun c => c.isAlphanum) = true)

example : Spec.pre { vcdServiceProvider := "trustedParty", evidence := "abc123" } ∧
          Spec.post { vcdServiceProvider := "trustedParty", evidence := "abc123" }
                    { trusted := true, guidanceProvided := true } := by
  unfold Spec; decide
