import ContractForge
open ContractForge

-- 5.2.2.15: 5.2.2.15 The call shall continue until terminated by the calling driver, an authorised controller or the network. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  driverId   : Nat
  controllerId : Option Nat
  terminated : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => o.calls.length > 0 ∧
    ∀ c ∈ o.calls, 
      (c.terminated = false ↔ 
        ∃ c' ∈ i.calls, 
          c'.driverId = c.driverId ∧
          (c'.controllerId.isNone ∨
           c'.controllerId.getD 0 = c.controllerId.getD 0) ∧
          c'.terminated = false)

example : Spec.pre { calls := [{ driverId := 1, controllerId := none, terminated := false }] } ∧
          Spec.post { calls := [{ driverId := 1, controllerId := none, terminated := false }] }
                    { calls := [{ driverId := 1, controllerId := none, terminated := false }] } := by
  unfold Spec; decide
