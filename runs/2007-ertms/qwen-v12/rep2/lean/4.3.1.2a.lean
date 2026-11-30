import ContractForge
open ContractForge

-- 4.3.1.2a: ETCS shall calculate the permitted speed for the train for all locations of the authorised movement.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  location : Nat
  speedLimit : Nat
  permittedSpeed : Nat
  deriving DecidableEq, Repr

structure Output where
  permittedSpeed : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.location < i.speedLimit
  post := fun i o => o.permittedSpeed = if i.location < i.speedLimit / 2 then i.permittedSpeed * 2
                                           else if i.location < i.speedLimit then i.permittedSpeed
                                           else 0

example : Spec.pre { location := 0, speedLimit := 10, permittedSpeed := 80 } ∧ Spec.post { location := 0, speedLimit := 10, permittedSpeed := 80 } { permittedSpeed := 160 } := by
  unfold Spec; decide
