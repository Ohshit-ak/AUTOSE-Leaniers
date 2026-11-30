import ContractForge
open ContractForge

-- 3.3.3.3/S2: A relevant example of such a package is a general database management system (DBMS), where operational information such as schedules, logs, problem reports and maintenance information related to various pieces of equipment should be kept.Being in itself a distributed telescope system and having a large number of instruments, the Gemini 8m Telescopes system has internal communication needs
-- compiles: True · rejects_bad_example: True · checked: True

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
