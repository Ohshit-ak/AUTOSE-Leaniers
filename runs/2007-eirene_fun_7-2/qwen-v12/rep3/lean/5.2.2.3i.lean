import ContractForge
open ContractForge

-- 5.2.2.3i: 5.2.2.3i The functional identity includes the following: the train number, if available; (M) the engine number, if no train number is available; (M) the coach number of the leading cab, if neither a train number nor an engine number is available. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  trainNumber : Option String
  engineNumber : Option String
  cabNumber : Nat
  deriving DecidableEq, Repr

structure Output where
  trainNumber : Option String
  engineNumber : Option String
  cabNumber : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => 
    (o.trainNumber = i.trainNumber) ∧
    (o.engineNumber = 
      if i.trainNumber.isSome then none
      else i.engineNumber) ∧
    (o.cabNumber = 
      if i.trainNumber.isSome ∨ i.engineNumber.isSome then i.cabNumber
      else i.cabNumber)

example : Spec.pre { trainNumber := some "1234", engineNumber := none, cabNumber := 5 } ∧
          Spec.post { trainNumber := some "1234", engineNumber := none, cabNumber := 5 }
                    { trainNumber := some "1234", engineNumber := none, cabNumber := 5 } := by
  unfold Spec; decide

example : Spec.pre { trainNumber := none, engineNumber := some "5678", cabNumber := 10 } ∧
          Spec.post { trainNumber := none, engineNumber := some "5678", cabNumber := 10 }
                    { trainNumber := none, engineNumber := some "5678", cabNumber := 10 } := by
  unfold Spec; decide

example : Spec.pre { trainNumber := none, engineNumber := none, cabNumber := 15 } ∧
          Spec.post { trainNumber := none, engineNumber := none, cabNumber := 15 }
                    { trainNumber := none, engineNumber := none, cabNumber := 15 } := by
  unfold Spec; decide
