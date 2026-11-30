import ContractForge
open ContractForge

-- 4.3.1.2.1/I3: Databases Scanning Database scanning is the mechanism for deciding when to process a record. Four types of scanning are possible: Periodic, Event, I/O Event, and Passive. Periodic: A request can be made to process a record periodically. A number of time intervals are supported. Event: Event scanning is based on the posting of an event by any IOC software component. The actual subroutine call is: post_event(event_num) I/O Event: The I/O event scanning system processes records based on external interrupts. An IOC device driver interrupt routine must be available to accept the external interrupts. Passive: Passive records are processed as a result of linked records being processed or as a result of external changes such as channel access puts.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  recordType : String
  period     : Option Nat
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.recordType ∈ ["Event", "I/O Event", "Passive"]
  post := fun i o => 
    (i.recordType = "Event" ↔ o.processed = true ∧ i.period = none) ∧
    (i.recordType = "I/O Event" ↔ o.processed = true ∧ i.period = none) ∧
    (i.recordType = "Passive" ↔ o.processed = true ∧ i.period = none)

example : Spec.pre { recordType := "Event", period := none } ∧
          Spec.post { recordType := "Event", period := none } { processed := true } := by
  unfold Spec; decide
