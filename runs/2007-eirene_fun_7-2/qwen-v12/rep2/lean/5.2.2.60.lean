import ContractForge
open ContractForge

-- 5.2.2.60: 5.2.2.60 The Cab radio shall provide a means for the driver to terminate calls which he is authorised to terminate (ie all calls except Railway emergency calls not initiated by the driver and shunting group calls). (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  initiatedByDriver : Bool
  isEmergency      : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  terminatedCalls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.Nodup
  post := fun i o => 
    (∀ c ∈ o.terminatedCalls, c.initiatedByDriver = true ∧ ¬c.isEmergency) ∧
    (o.terminatedCalls.length ≤ i.calls.length) ∧
    (o.terminatedCalls = [] ↔ ∀ c ∈ i.calls, c.initiatedByDriver = false ∨ c.isEmergency)

example : Spec.pre { calls := [{ initiatedByDriver := true, isEmergency := false },
                                { initiatedByDriver := false, isEmergency := false },
                                { initiatedByDriver := true, isEmergency := true }] } ∧
          Spec.post { calls := [{ initiatedByDriver := true, isEmergency := false },
                                 { initiatedByDriver := false, isEmergency := false },
                                 { initiatedByDriver := true, isEmergency := true }] }
                    { terminatedCalls := [{ initiatedByDriver := true, isEmergency := false }] } := by
  unfold Spec; decide
