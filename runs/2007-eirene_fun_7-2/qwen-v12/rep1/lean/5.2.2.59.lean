import ContractForge
open ContractForge

-- 5.2.2.59: 5.2.2.59 Automatic confirmation of receipt of Railway emergency calls will be used to provide a means of determining which trains have received a Railway emergency call (see section 13). (I) Terminate calls
-- compiles: False · rejects_bad_example: None · checked: False

structure Call where
  trainId : Nat
  isEmergency : Bool
  isConfirmed : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  confirmed : List Call
  terminated : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => 
    o.confirmed.length + o.terminated.length = i.calls.length ∧
    (∀ c ∈ i.calls, 
      (c.isEmergency = true → 
        (c.isConfirmed = true ↔ c ∈ o.confirmed) ∧
        (c ∈ o.terminated ↔ c.isConfirmed = false)) ∧
      (c.isEmergency = false → 
        c ∈ o.terminated ∧ 
        c.isConfirmed = false))

example : Spec.pre { calls := [{ trainId := 1, isEmergency := true, isConfirmed := false },
                                { trainId := 2, isEmergency := false, isConfirmed := false }] } ∧
          Spec.post { calls := [{ trainId := 1, isEmergency := true, isConfirmed := false },
                                 { trainId := 2, isEmergency := false, isConfirmed := false }] }
                    { confirmed := [{ trainId := 1, isEmergency := true, isConfirmed := true }],
                      terminated := [{ trainId := 2, isEmergency := false, isConfirmed := false }] } := by
  unfold Spec; decide
