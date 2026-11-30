import ContractForge
open ContractForge

-- 3.1.10.3/S3: If the operational history report is selected, the THEMAS system shall select all the events from the event database, sort the events by date and time, and create the ASCII report file.

-- L0 spec

structure Event where
  id      : Nat
  date    : String
  time    : String
  message : String
  deriving DecidableEq, Repr

structure Input where
  selectedReport : String
  events         : List Event
  deriving DecidableEq, Repr

structure Output where
  reportFile     : String
  eventsInReport : List Event
  deriving DecidableEq, Repr

-- An event is included in the report if the report is an operational history report
def IsInReport (e : Event) : Bool :=
  e.message ≠ "" ∧ e.date ≠ "" ∧ e.time ≠ ""

def Spec : Contract Input Output where
  pre  := fun i => i.selectedReport = "operational history"
  post := fun i o =>
    o.reportFile = "operational_history_report.txt" ∧
    List.Pairwise (fun a b => a.date ≤ b.date) o.eventsInReport ∧
    (∀ e ∈ o.eventsInReport, IsInReport e = true) ∧
    o.eventsInReport.length = (i.events.filter IsInReport).length

example : Spec.pre { selectedReport := "operational history",
                     events := [{ id := 1, date := "2023-10-01", time := "10:00", message := "Event 1" },
                                { id := 2, date := "2023-10-02", time := "11:00", message := "Event 2" }] } ∧
          Spec.post { selectedReport := "operational history",
                      events := [{ id := 1, date := "2023-10-01", time := "10:00", message := "Event 1" },
                                 { id := 2, date := "2023-10-02", time := "11:00", message := "Event 2" }] }
                    { reportFile := "operational_history_report.txt",
                      eventsInReport := [{ id := 1, date := "2023-10-01", time := "10:00", message := "Event 1" },
                                         { id := 2, date := "2023-10-02", time := "11:00", message := "Event 2" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { reportFile := "operational_history_report.txt",
    eventsInReport := x.events.filter (fun e => IsInReport e) }
