import ContractForge
open ContractForge

-- 4.3.1.2.1/I3: Databases Scanning Database scanning is the mechanism for deciding when to process a record. Four types of scanning are possible: Periodic, Event, I/O Event, and Passive. Periodic: A request can be made to process a record periodically. A number of time intervals are supported. Event: Event scanning is based on the posting of an event by any IOC software component. The actual subroutine call is: post_event(event_num) I/O Event: The I/O event scanning system processes records based on external interrupts. An IOC device driver interrupt routine must be available to accept the external interrupts. Passive: Passive records are processed as a result of linked records being processed or as a result of external changes such as channel access puts.

-- L0 spec

structure Input where
  record_type : String
  interval    : Nat
  event_num   : Nat
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.record_type ∈ ["Event", "I/O Event", "Passive"]
  post := fun i o => 
    (i.record_type = "Event" → o.processed = true ∧ i.event_num > 0) ∧
    (i.record_type = "I/O Event" → o.processed = true) ∧
    (i.record_type = "Passive" → o.processed = true)

example : Spec.pre { record_type := "Event", interval := 5, event_num := 10 } ∧
          Spec.post { record_type := "Event", interval := 5, event_num := 10 }
                    { processed := true } := by
  unfold Spec; decide

example : Spec.pre { record_type := "I/O Event", interval := 10, event_num := 20 } ∧
          Spec.post { record_type := "I/O Event", interval := 10, event_num := 20 }
                    { processed := true } := by
  unfold Spec; decide

example : Spec.pre { record_type := "Passive", interval := 15, event_num := 30 } ∧
          Spec.post { record_type := "Passive", interval := 15, event_num := 30 }
                    { processed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { processed := if x.record_type = "Event" then true else if x.record_type = "I/O Event" then true else if x.record_type = "Passive" then true else false }
