import ContractForge
open ContractForge

-- 13.4.5: 13.4.5 For Railway emergency calls initiated by a mobile, the automatic confirmation message of the initiating mobile shall contain: (M) the time at call establishment; the time at clear down; the functional number of the call originator; the train number and engine number of the call originator, if a train.
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  timeEstablished : Nat
  timeClearDown   : Nat
  functionalNumber : String
  trainNumber     : Option String
  engineNumber    : Option String
  deriving DecidableEq, Repr

structure Input where
  timeEstablished : Nat
  timeClearDown   : Nat
  functionalNumber : String
  trainNumber     : Option String
  engineNumber    : Option String
  deriving DecidableEq, Repr

structure Output where
  timeEstablished : Nat
  timeClearDown   : Nat
  functionalNumber : String
  trainNumber     : Option String
  engineNumber    : Option String
  deriving DecidableEq, Repr

-- Define a helper to check if a train call is present
def IsTrainCall (i : Input) : Bool :=
  i.trainNumber ≠ none

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.timeEstablished = i.timeEstablished ∧
                     o.timeClearDown = i.timeClearDown ∧
                     o.functionalNumber = i.functionalNumber ∧
                     (o.trainNumber = none ∨
                      (IsTrainCall i ∧
                       o.trainNumber = i.trainNumber ∧
                       o.engineNumber = i.engineNumber))

example : Spec.pre { timeEstablished := 1234, timeClearDown := 5678, functionalNumber := "1234567890", trainNumber := some "123456789", engineNumber := some "A1" } ∧
          Spec.post { timeEstablished := 1234, timeClearDown := 5678, functionalNumber := "1234567890", trainNumber := some "123456789", engineNumber := some "A1" }
                    { timeEstablished := 1234, timeClearDown := 5678, functionalNumber := "1234567890", trainNumber := some "123456789", engineNumber := some "A1" } := by
  unfold Spec; decide
