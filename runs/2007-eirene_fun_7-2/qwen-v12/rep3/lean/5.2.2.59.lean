import ContractForge
open ContractForge

-- 5.2.2.59: 5.2.2.59 Automatic confirmation of receipt of Railway emergency calls will be used to provide a means of determining which trains have received a Railway emergency call (see section 13). (I) Terminate calls
-- compiles: False · rejects_bad_example: None · checked: False

structure Call where
  trainId : Nat
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  confirmed : List Call
  terminated : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.Nodup
  post := fun i o => 
    o.confirmed.length = i.calls.length ∧
    o.terminated.length = 0 ∧
    ∀ c ∈ i.calls, 
      (c.trainId ∈ o.confirmed.trainId ∧ c.trainId ∉ o.terminated.trainId) ↔
      (c.trainId ∈ o.confirmed.trainId ∧ c.trainId ∉ o.terminated.trainId)

example : Spec.pre { calls := [{ trainId := 1 }, { trainId := 2 }] } ∧
          Spec.post { calls := [{ trainId := 1 }, { trainId := 2 }] }
                    { confirmed := [{ trainId := 1 }, { trainId := 2 }], terminated := [] } := by
  unfold Spec; decide
