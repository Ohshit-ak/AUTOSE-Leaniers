import ContractForge
open ContractForge

-- 3.11.4/I3: TPM denotes Total Preventative Maintenance
-- compiles: True · rejects_bad_example: True · checked: True

structure TPMRecord where
  date     : String
  hours    : Nat
  deriving DecidableEq, Repr

structure Input where
  tpmLogs : List TPMRecord
  deriving DecidableEq, Repr

structure Output where
  totalHours : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tpmLogs.Nodup
  post := fun i o => o.totalHours = (i.tpmLogs.map (·.hours)).sum

example : Spec.pre { tpmLogs := [{ date := "2023-10-01", hours := 8 },
                                  { date := "2023-10-02", hours := 7 }] } ∧
          Spec.post { tpmLogs := [{ date := "2023-10-01", hours := 8 },
                                   { date := "2023-10-02", hours := 7 }] }
                    { totalHours := 15 } := by
  unfold Spec; decide
