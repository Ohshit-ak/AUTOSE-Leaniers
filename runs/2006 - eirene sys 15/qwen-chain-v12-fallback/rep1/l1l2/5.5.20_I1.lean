import ContractForge
open ContractForge

-- 5.5.20/I1: an incoming call is received whilst the Cab radio is in an on-going call; (M)

-- L0 spec

structure Call where
  caller   : String
  receiver : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  ongoingCall : Option Call
  incomingCall: Option Call
  deriving DecidableEq, Repr

structure Output where
  ongoingCall : Option Call
  incomingCall: Option Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ongoingCall ≠ none ∧ i.incomingCall ≠ none ∧
                  (i.ongoingCall.getD { caller := "", receiver := "", status := "ongoing" }).status = "ongoing" ∧
                  (i.incomingCall.getD { caller := "", receiver := "", status := "incoming" }).status = "incoming"
  post := fun i o => 
    (o.ongoingCall = i.ongoingCall ∧ o.incomingCall = i.incomingCall) ∧
    (o.ongoingCall.getD { caller := "", receiver := "", status := "ongoing" }).status = "ongoing" ∧
    (o.incomingCall.getD { caller := "", receiver := "", status := "incoming" }).status = "incoming"

example : Spec.pre { ongoingCall := some { caller := "John", receiver := "Jane", status := "ongoing" },
                     incomingCall := some { caller := "Bob", receiver := "Alice", status := "incoming" } } ∧
          Spec.post { ongoingCall := some { caller := "John", receiver := "Jane", status := "ongoing" },
                      incomingCall := some { caller := "Bob", receiver := "Alice", status := "incoming" } }
                    { ongoingCall := some { caller := "John", receiver := "Jane", status := "ongoing" },
                      incomingCall := some { caller := "Bob", receiver := "Alice", status := "incoming" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { ongoingCall := x.ongoingCall,
    incomingCall := x.incomingCall }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
