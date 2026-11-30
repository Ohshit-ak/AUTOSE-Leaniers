import ContractForge
open ContractForge

-- 13.3.2: 13.3.2 For Railway emergency calls initiated by a mobile, the controllers display will indicate: location; (O) the functional identity of the originating mobile, which includes the following: the train number, if available; (M) the engine number, if no train number is available; (M) the coach number of the leading cab, if neither a train number nor an engine number is available. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure Location where
  trainNumber : Option String
  engineNumber : Option String
  coachNumber : Option String
  deriving DecidableEq, Repr

structure Input where
  location : Location
  deriving DecidableEq, Repr

structure Output where
  location : Location
  functionalIdentity : String
  deriving DecidableEq, Repr

-- Define the conditions for the functional identity
def FunctionalIdentity (l : Location) : String :=
  match l.trainNumber with
  | some tn => tn
  | none =>
    match l.engineNumber with
    | some en => en
    | none => l.coachNumber.getD ""

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.location = i.location ∧
                     o.functionalIdentity = FunctionalIdentity i.location

example : Spec.pre { location := { trainNumber := some "123", engineNumber := none, coachNumber := none } } ∧
          Spec.post { location := { trainNumber := some "123", engineNumber := none, coachNumber := none } }
                    { location := { trainNumber := some "123", engineNumber := none, coachNumber := none },
                      functionalIdentity := "123" } := by
  unfold Spec; decide
