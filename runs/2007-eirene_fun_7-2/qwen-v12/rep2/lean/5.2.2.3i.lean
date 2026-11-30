import ContractForge
open ContractForge

-- 5.2.2.3i: 5.2.2.3i The functional identity includes the following: the train number, if available; (M) the engine number, if no train number is available; (M) the coach number of the leading cab, if neither a train number nor an engine number is available. (O)
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  trainNumber : Option String
  engineNumber : Option String
  coachNumber : Option String
  deriving DecidableEq, Repr

structure Output where
  trainNumber : Option String
  engineNumber : Option String
  coachNumber : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => 
    (o.trainNumber = i.trainNumber ∧
     o.engineNumber = i.engineNumber ∧
     o.coachNumber = i.coachNumber) ∧
    (match i.trainNumber with
     | some _ => true
     | none   => 
       (match i.engineNumber with
        | some _ => true
        | none   => 
          (match i.coachNumber with
           | some _ => true
           | none   => false)))

example : Spec.pre { trainNumber := some "1234", engineNumber := none, coachNumber := none } ∧
          Spec.post { trainNumber := some "1234", engineNumber := none, coachNumber := none }
                    { trainNumber := some "1234", engineNumber := none, coachNumber := none } := by
  unfold Spec; decide
