import ContractForge
open ContractForge

-- 3.15/S3: Support for the TCS shall be in accordance with the Integrated Logistical Support Plan (ILSP) and the maintenance concepts and policies of the individual Services. [SSS504] All TCS Operator Manuals and Technical Manuals shall be verified and validated prior to initial operational test. [SSS529] TCS transport and storage containers shall be reusable and enable the operators to set-up equipment within the established timelines in their ORDs. [SSS505] The TCS shall adhere to DoD regulations and policy governing military standards for logistics, Petroleum, Oil and Lubricants (POL), Test, Measurement, and Diagnostic Equipment (TMDE), tools, and other support items. [SSS506] Standard tools, TMDE, repair parts, and lubricants shall be used to maintain the TCS.

-- L0 spec

structure Input where
  operatorManuals  : List String
  technicalManuals : List String
  transportContainers : List String
  storageContainers : List String
  timelines : List String
  deriving DecidableEq, Repr

structure Output where
  validated   : Bool
  reusable    : Bool
  setupTimelines : List String
  adheresDoD : Bool
  toolsTMDE  : Bool
  lubricants : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operatorManuals.Nodup ∧ i.technicalManuals.Nodup
  post := fun i o => (o.validated = true ↔
    i.operatorManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
    i.technicalManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
    i.transportContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
    i.storageContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
    i.timelines.all (fun t => t.toList.all (fun c => c.isAlphanum))) ∧
    (o.reusable = true ↔ i.transportContainers.length = i.storageContainers.length) ∧
    (o.setupTimelines.length = i.timelines.length) ∧
    (o.adheresDoD = true ↔
      i.transportContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
      i.storageContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
      i.timelines.all (fun t => t.toList.all (fun c => c.isAlphanum))) ∧
    (o.toolsTMDE = true ↔
      i.operatorManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
      i.technicalManuals.all (fun m => m.toList.all (fun c => c.isAlphanum))) ∧
    (o.lubricants = true ↔
      i.operatorManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
      i.technicalManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)))

example : Spec.pre { operatorManuals := ["manual1", "manual2"], technicalManuals := ["tech1", "tech2"],
                     transportContainers := ["cont1", "cont2"], storageContainers := ["cont1", "cont2"],
                     timelines := ["time1", "time2"] } ∧
          Spec.post { operatorManuals := ["manual1", "manual2"], technicalManuals := ["tech1", "tech2"],
                      transportContainers := ["cont1", "cont2"], storageContainers := ["cont1", "cont2"],
                      timelines := ["time1", "time2"] }
                    { validated := true, reusable := true, setupTimelines := ["time1", "time2"], adheresDoD := true,
                      toolsTMDE := true, lubricants := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { validated := decide (x.operatorManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
    x.technicalManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
    x.transportContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
    x.storageContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
    x.timelines.all (fun t => t.toList.all (fun c => c.isAlphanum))),
    reusable := decide (x.transportContainers.length = x.storageContainers.length),
    setupTimelines := x.timelines,
    adheresDoD := decide (x.transportContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
      x.storageContainers.all (fun c => c.toList.all (fun c => c.isAlphanum)) ∧
      x.timelines.all (fun t => t.toList.all (fun c => c.isAlphanum))),
    toolsTMDE := decide (x.operatorManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
      x.technicalManuals.all (fun m => m.toList.all (fun c => c.isAlphanum))),
    lubricants := decide (x.operatorManuals.all (fun m => m.toList.all (fun c => c.isAlphanum)) ∧
      x.technicalManuals.all (fun m => m.toList.all (fun c => c.isAlphanum))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
