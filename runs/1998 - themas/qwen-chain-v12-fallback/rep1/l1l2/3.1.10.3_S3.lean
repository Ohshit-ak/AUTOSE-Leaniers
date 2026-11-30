import ContractForge
open ContractForge

-- 3.1.10.3/S3: If the operational history report is selected, the THEMAS system shall select all the events from the event database, sort the events by date and time, and create the ASCII report file.

-- L0 spec

structure Event where
  date  : String
  time  : String
  event : String
  deriving DecidableEq, Repr

structure Input where
  selectedReport : Bool
  events         : List Event
  deriving DecidableEq, Repr

structure Output where
  reportFile     : String
  eventsSorted   : List Event
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedReport = true
  post := fun i o => o.reportFile = "operational_history_report.txt" ∧
                     List.Pairwise (fun a b => a.date ≤ b.date ∧ (a.date = b.date → a.time ≤ b.time)) o.eventsSorted ∧
                     o.eventsSorted.length = i.events.length ∧
                     (∀ e ∈ o.eventsSorted, ∃ e' ∈ i.events, e.date = e'.date ∧ e.time = e'.time ∧ e.event = e'.event)

example : Spec.pre { selectedReport := true, events := [{ date := "2023-01-01", time := "10:00", event := "Event1" },
                                                         { date := "2023-01-01", time := "11:00", event := "Event2" },
                                                         { date := "2023-01-02", time := "12:00", event := "Event3" }] } ∧
          Spec.post { selectedReport := true, events := [{ date := "2023-01-01", time := "10:00", event := "Event1" },
                                                          { date := "2023-01-01", time := "11:00", event := "Event2" },
                                                          { date := "2023-01-02", time := "12:00", event := "Event3" }] }
                    { reportFile := "operational_history_report.txt", eventsSorted := [{ date := "2023-01-01", time := "10:00", event := "Event1" },
                                                                                      { date := "2023-01-01", time := "11:00", event := "Event2" },
                                                                                      { date := "2023-01-02", time := "12:00", event := "Event3" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { reportFile := "operational_history_report.txt",
    eventsSorted := x.events.mergeSort (fun a b => a.date < b.date || (a.date = b.date && a.time ≤ b.time)) }
