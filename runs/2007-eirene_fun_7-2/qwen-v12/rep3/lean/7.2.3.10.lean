import ContractForge
open ContractForge

-- 7.2.3.10: 7.2.3.10 It shall be possible to register and deregister a functional number in the following way: Initiated by the user and transmitted to the ground: user enters functional number which is transmitted to the network. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  userAction : Bool
  functionalNumber : Option FunctionalNumber
  networkStatus : Bool
  deregister : Bool
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  functionalNumber : Option FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userAction = true ∧ i.networkStatus = true
  post := fun i o =>
    (o.registered = true ↔ i.functionalNumber.isSome ∧ ¬i.deregister) ∧
    (o.registered = false ↔ i.functionalNumber.isNone ∨ i.deregister) ∧
    o.functionalNumber = i.functionalNumber

example : Spec.pre { userAction := true, functionalNumber := some { number := 1234 }, networkStatus := true, deregister := false } ∧
          Spec.post { userAction := true, functionalNumber := some { number := 1234 }, networkStatus := true, deregister := false }
                    { registered := true, functionalNumber := some { number := 1234 } } := by
  unfold Spec; decide

example : Spec.pre { userAction := true, functionalNumber := none, networkStatus := true, deregister := true } ∧
          Spec.post { userAction := true, functionalNumber := none, networkStatus := true, deregister := true }
                    { registered := false, functionalNumber := none } := by
  unfold Spec; decide
