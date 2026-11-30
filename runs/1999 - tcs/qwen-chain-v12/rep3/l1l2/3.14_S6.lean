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
  missionPlanned : Bool
  missionControl : Bool
  imageryProcessed : Bool
  commEstablished : Bool
  avControlled : Bool
  diagnosticsPerf : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.flightRoute ≠ "" ∧ i.payload ≠ "" ∧
                  i.imagery ≠ "" ∧ i.comm ≠ "" ∧ i.avControl ≠ "" ∧
                  i.diagnostics ≠ ""
  post := fun i o => (o.missionPlanned = true ↔
    i.flightRoute.toList.all (fun c => c.isAlphanum) = true ∧
    i.payload.toList.all (fun c => c.isAlphanum) = true) ∧
    (o.missionControl = true ↔
    i.imagery.toList.all (fun c => c.isAlphanum) = true ∧
    i.comm.toList.all (fun c => c.isAlphanum) = true) ∧
    (o.imageryProcessed = true ↔
    i.avControl.toList.all (fun c => c.isAlphanum) = true ∧
    i.diagnostics.toList.all (fun c => c.isAlphanum) = true) ∧
    (o.commEstablished = true ↔
    i.flightRoute.toList.all (fun c => c.isAlphanum) = true ∧
    i.payload.toList.all (fun c => c.isAlphanum) = true) ∧
    (o.avControlled = true ↔
    i.imagery.toList.all (fun c => c.isAlphanum) = true ∧
    i.comm.toList.all (fun c => c.isAlphanum) = true) ∧
    (o.diagnosticsPerf = true ↔
    i.avControl.toList.all (fun c => c.isAlphanum) = true ∧
    i.diagnostics.toList.all (fun c => c.isAlphanum) = true)

example : Spec.pre { flightRoute := "AB12", payload := "CD34", imagery := "EF56", 
                     comm := "GH78", avControl := "IJ90", diagnostics := "KL12" } ∧
          Spec.post { flightRoute := "AB12", payload := "CD34", imagery := "EF56", 
                      comm := "GH78", avControl := "IJ90", diagnostics := "KL12" }
                    { missionPlanned := true, missionControl := true, 
                      imageryProcessed := true, commEstablished := true, 
                      avControlled := true, diagnosticsPerf := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { missionPlanned := decide (x.flightRoute.toList.all (fun c => c.isAlphanum) = true ∧
    x.payload.toList.all (fun c => c.isAlphanum) = true),
    missionControl := decide (x.imagery.toList.all (fun c => c.isAlphanum) = true ∧
    x.comm.toList.all (fun c => c.isAlphanum) = true),
    imageryProcessed := decide (x.avControl.toList.all (fun c => c.isAlphanum) = true ∧
    x.diagnostics.toList.all (fun c => c.isAlphanum) = true),
    commEstablished := decide (x.flightRoute.toList.all (fun c => c.isAlphanum) = true ∧
    x.payload.toList.all (fun c => c.isAlphanum) = true),
    avControlled := decide (x.imagery.toList.all (fun c => c.isAlphanum) = true ∧
    x.comm.toList.all (fun c => c.isAlphanum) = true),
    diagnosticsPerf := decide (x.avControl.toList.all (fun c => c.isAlphanum) = true ∧
    x.diagnostics.toList.all (fun c => c.isAlphanum) = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
