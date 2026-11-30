import ContractForge
open ContractForge

-- 9.5.1: 9.5.1 Authorised users within the EIRENE network shall be able to receive calls from calling parties outside the EIRENE network. (M)

-- L0 spec

structure Input where
  callerNumber : String
  callerNetwork : String
  eireneUser    : String
  eireneNetwork : String
  deriving DecidableEq, Repr

structure Output where
  callAccepted : Bool
  deriving DecidableEq, Repr

def eireneUsers : List String := ["user123", "user456"] -- Example list of authorised users

def Spec : Contract Input Output where
  pre  := fun i => i.callerNetwork ≠ i.eireneNetwork ∧
                   i.eireneUser ≠ ""
  post := fun i o => (o.callAccepted = true ↔
    i.callerNetwork = "external" ∧ i.eireneUser ∈ eireneUsers) ∧
                    (o.callAccepted = false →
    i.callerNetwork ≠ "external" ∨ i.eireneUser = "")

example : Spec.pre { callerNumber := "1234567890", callerNetwork := "external",
                     eireneUser := "user123", eireneNetwork := "eirene" } ∧
          Spec.post { callerNumber := "1234567890", callerNetwork := "external",
                      eireneUser := "user123", eireneNetwork := "eirene" }
                    { callAccepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { callAccepted := decide (x.callerNetwork = "external" ∧ x.eireneUser ∈ eireneUsers) }
