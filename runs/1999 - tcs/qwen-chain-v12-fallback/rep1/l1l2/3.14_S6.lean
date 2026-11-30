import ContractForge
open ContractForge

-- 3.14/S6: Army Intelligence and Electronic Warfare Tactical Proficiency Trainer as an objective. [SSS493] The interactive courseware training capability for TCS shall be developed during Phase I and introduced to the user during scheduled demonstrations and tests. [SSS494] The training capability for performance of TCS functions shall include primary mission (flight route/payload) planning, mission control and monitoring, imagery processing, tactical communications, AV control communications and TCS system on line diagnostics. [SSS495] This capability will be qualified and improved during Phase I based upon use and feedback from qualified operators and users demonstrating TCS system equipment throughout Phase I.

-- L0 spec

structure Input where
  flightRoute : String
  payload     : String
  imagery     : String
  comm        : String
  avControl   : String
  diagnostics : String
  deriving DecidableEq, Repr

structure Output where
  flightRoute : String
  payload     : String
  imagery     : String
  comm        : String
  avControl   : String
  diagnostics : String
  qualified   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.flightRoute ≠ "" ∧ i.payload ≠ "" ∧
                  i.imagery ≠ "" ∧ i.comm ≠ "" ∧ i.avControl ≠ "" ∧ i.diagnostics ≠ ""
  post := fun i o => (o.flightRoute = i.flightRoute ∧
                      o.payload = i.payload ∧
                      o.imagery = i.imagery ∧
                      o.comm = i.comm ∧
                      o.avControl = i.avControl ∧
                      o.diagnostics = i.diagnostics ∧
                      o.qualified = true) ↔
                    (i.flightRoute = "example_route" ∧
                     i.payload = "example_payload" ∧
                     i.imagery = "example_imagery" ∧
                     i.comm = "example_comm" ∧
                     i.avControl = "example_av_control" ∧
                     i.diagnostics = "example_diagnostics")

example : Spec.pre { flightRoute := "example_route", payload := "example_payload",
                     imagery := "example_imagery", comm := "example_comm",
                     avControl := "example_av_control", diagnostics := "example_diagnostics" } ∧
          Spec.post { flightRoute := "example_route", payload := "example_payload",
                      imagery := "example_imagery", comm := "example_comm",
                      avControl := "example_av_control", diagnostics := "example_diagnostics" }
                    { flightRoute := "example_route", payload := "example_payload",
                      imagery := "example_imagery", comm := "example_comm",
                      avControl := "example_av_control", diagnostics := "example_diagnostics",
                      qualified := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { flightRoute := x.flightRoute,
    payload := x.payload,
    imagery := x.imagery,
    comm := x.comm,
    avControl := x.avControl,
    diagnostics := x.diagnostics,
    qualified := true }
