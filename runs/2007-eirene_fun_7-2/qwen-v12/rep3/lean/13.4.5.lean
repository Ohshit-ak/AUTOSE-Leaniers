import ContractForge
open ContractForge

-- 13.4.5: 13.4.5 For Railway emergency calls initiated by a mobile, the automatic confirmation message of the initiating mobile shall contain: (M) the time at call establishment; the time at clear down; the functional number of the call originator; the train number and engine number of the call originator, if a train.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  callEstablishedTime : Nat -- time at call establishment
  callClearDownTime : Nat -- time at clear down
  functionalNumber : String -- functional number of the call originator
  trainNumber : Option String -- train number of the call originator
  engineNumber : Option String -- engine number of the call originator
  deriving DecidableEq, Repr

structure Output where
  confirmationMessage : String -- the automatic confirmation message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.confirmationMessage = 
    s!"Time at call establishment: {i.callEstablishedTime}\n" ++
    s!"Time at clear down: {i.callClearDownTime}\n" ++
    s!"Functional number: {i.functionalNumber}\n" ++
    (if i.trainNumber.isSome then
       s!"Train number: {i.trainNumber.getD ""}\n" ++
       s!"Engine number: {i.engineNumber.getD ""}\n"
     else
       s!"\n")

example : Spec.pre { callEstablishedTime := 1452, callClearDownTime := 1500,
                     functionalNumber := "1234567890", trainNumber := some "12345", engineNumber := some "67890" } ∧
          Spec.post { callEstablishedTime := 1452, callClearDownTime := 1500,
                      functionalNumber := "1234567890", trainNumber := some "12345", engineNumber := some "67890" }
                    { confirmationMessage := "Time at call establishment: 1452\nTime at clear down: 1500\nFunctional number: 1234567890\nTrain number: 12345\nEngine number: 67890\n" } := by
  set_option maxRecDepth 1000 in
  unfold Spec; decide
