import ContractForge
open ContractForge

-- 11.3.3.5: 11.3.3.5 An EIRENE mobile shall remove the displayed functional number and provide an indication to the user that deregistration has taken place. (M)

-- L0 spec

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  functionalNumber : FunctionalNumber
  display         : String
  indication      : String
  deriving DecidableEq, Repr

structure Output where
  display         : String
  indication      : String
  deregistered   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.display ≠ "" ∧ i.indication ≠ ""
  post := fun i o => (o.deregistered = true ↔ i.functionalNumber.number = i.display) ∧
                     (o.deregistered = true → o.display = "" ∧ o.indication = "Deregistration complete")

example : Spec.pre { functionalNumber := { number := "12345" }, display := "12345", indication := "Deregister" } ∧
          Spec.post { functionalNumber := { number := "12345" }, display := "12345", indication := "Deregister" }
                    { display := "", indication := "Deregistration complete", deregistered := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  deregistered : Bool
  deriving DecidableEq, Repr

def ComputeDeregistrationContract : Contract Input Mid where
  pre  := fun i => i.display ≠ "" ∧ i.indication ≠ ""
  post := fun i m => m.deregistered = true ↔ i.functionalNumber.number = i.display

def ApplyDeregistrationContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => m.deregistered → o.display = "" ∧ o.indication = "Deregistration complete"
