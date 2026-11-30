import ContractForge
open ContractForge

-- 3.3.3.3/S2: A relevant example of such a package is a general database management system (DBMS), where operational information such as schedules, logs, problem reports and maintenance information related to various pieces of equipment should be kept.Being in itself a distributed telescope system and having a large number of instruments, the Gemini 8m Telescopes system has internal communication needs

-- L0 spec

structure Input where
  schedules   : List String
  logs        : List String
  problemReports : List String
  maintenance : List String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.schedules.Nodup ∧ i.logs.Nodup ∧ i.problemReports.Nodup ∧ i.maintenance.Nodup
  post := fun i o => (o.success = true ↔
    i.schedules.length + i.logs.length + i.problemReports.length + i.maintenance.length > 0) ∧
    (o.success = false → o.message = "No data to process")

example : Spec.pre { schedules := ["2023-01-01", "2023-01-02"], logs := ["2023-01-01 10:00", "2023-01-01 11:00"], problemReports := [], maintenance := [] } ∧
          Spec.post { schedules := ["2023-01-01", "2023-01-02"], logs := ["2023-01-01 10:00", "2023-01-01 11:00"], problemReports := [], maintenance := [] }
                    { success := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  nonEmpty : Bool
  deriving DecidableEq, Repr

def ComputeNonEmptyContract : Contract Input Mid where
  pre  := fun i => i.schedules.Nodup ∧ i.logs.Nodup ∧ i.problemReports.Nodup ∧ i.maintenance.Nodup
  post := fun i m => m.nonEmpty = (i.schedules.length + i.logs.length + i.problemReports.length + i.maintenance.length > 0)

def GenerateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.success = true ↔ m.nonEmpty) ∧ (o.success = false → o.message = "No data to process")

theorem po1 : Contract.Compatible ComputeNonEmptyContract GenerateOutputContract := by
  discharge_po1 [ComputeNonEmptyContract, GenerateOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeNonEmptyContract.seq GenerateOutputContract) Spec := by
  discharge_po2 [ComputeNonEmptyContract, GenerateOutputContract, Spec]

-- L2 ComputeNonEmptyContract (success=True)

def ComputeNonEmptyContractImpl (x : Input) : Mid :=
  { nonEmpty := x.schedules.length + x.logs.length + x.problemReports.length + x.maintenance.length > 0 }

theorem ComputeNonEmptyContractImpl_ok : ComputeNonEmptyContract.Satisfies ComputeNonEmptyContractImpl := by
  discharge_po3 [ComputeNonEmptyContract, ComputeNonEmptyContractImpl]

-- L2 GenerateOutputContract (success=True)

def GenerateOutputContractImpl (x : Mid) : Output :=
  { success := decide (x.nonEmpty),
    message := if x.nonEmpty then "" else "No data to process" }

theorem GenerateOutputContractImpl_ok : GenerateOutputContract.Satisfies GenerateOutputContractImpl := by
  discharge_po3 [GenerateOutputContract, GenerateOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (GenerateOutputContractImpl ∘ ComputeNonEmptyContractImpl) :=
  Contract.system_sound po1 po2 ComputeNonEmptyContractImpl_ok GenerateOutputContractImpl_ok
