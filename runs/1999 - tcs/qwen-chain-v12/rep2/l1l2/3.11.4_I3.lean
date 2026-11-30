import ContractForge
open ContractForge

-- 3.11.4/I3: TPM denotes Total Preventative Maintenance

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { totalHours := (x.tpmLogs.map (·.hours)).sum }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
