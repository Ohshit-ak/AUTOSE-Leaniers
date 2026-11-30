import ContractForge
open ContractForge

-- 5.3.9/S2: Each of the other cabs on the train will be contacted using its functional number (registered by the other drivers prior to the establishment of the call).
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  callerNumber : Nat
  functionalNumbers : List FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  contacted : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callerNumber ≠ 0 ∧ i.functionalNumbers.Nodup
  post := fun i o => o.contacted.length = i.functionalNumbers.length ∧
                     o.contacted.all (fun fn => ∃ fn' ∈ i.functionalNumbers, fn.number = fn'.number) ∧
                     o.contacted.Nodup

example : Spec.pre { callerNumber := 5, functionalNumbers := [{ number := 10 }, { number := 20 }] } ∧
          Spec.post { callerNumber := 5, functionalNumbers := [{ number := 10 }, { number := 20 }] }
                    { contacted := [{ number := 10 }, { number := 20 }] } := by
  unfold Spec; decide
