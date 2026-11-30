import ContractForge
open ContractForge

-- 5.2.2.3i: 5.2.2.3i The functional identity includes the following: the train number, if available; (M) the engine number, if no train number is available; (M) the coach number of the leading cab, if neither a train number nor an engine number is available. (O)
-- compiles: True · rejects_bad_example: True · checked: True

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
  pre  := fun i => true
  post := fun i o => (o.trainNumber = i.trainNumber) ∧
                     (o.engineNumber = i.engineNumber) ∧
                     (o.coachNumber = i.coachNumber) ∧
                     (o.trainNumber = none → o.engineNumber = i.engineNumber) ∧
                     (o.trainNumber = none ∧ o.engineNumber = none → o.coachNumber = i.coachNumber)

example : Spec.pre { trainNumber := none, engineNumber := some "E123", coachNumber := none } ∧
          Spec.post { trainNumber := none, engineNumber := some "E123", coachNumber := none }
                    { trainNumber := none, engineNumber := some "E123", coachNumber := none } := by
  unfold Spec; decide
