import ContractForge
open ContractForge

-- 5.5.2/S1: The sequence of actions for a mobile terminated call to a driver shall be as follows: (M)

-- L0 spec

structure Call where
  callerId : String
  recipientId : String
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  newCall : Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  newCall : Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length < 100
  post := fun i o =>
    o.calls = i.calls ++ [o.newCall] ∧
    o.newCall.callerId ≠ "" ∧
    o.newCall.recipientId ≠ "" ∧
    o.newCall.status = "initiated"

example : Spec.pre { calls := [{ callerId := "123", recipientId := "456", status := "active" }],
                     newCall := { callerId := "789", recipientId := "012", status := "initiated" } }
          ∧ Spec.post { calls := [{ callerId := "123", recipientId := "456", status := "active" }],
                        newCall := { callerId := "789", recipientId := "012", status := "initiated" } }
                     { calls := [{ callerId := "123", recipientId := "456", status := "active" },
                                 { callerId := "789", recipientId := "012", status := "initiated" }],
                       newCall := { callerId := "789", recipientId := "012", status := "initiated" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { calls := x.calls ++ [x.newCall], 
    newCall := x.newCall }
