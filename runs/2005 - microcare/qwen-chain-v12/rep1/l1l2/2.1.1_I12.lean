import ContractForge
open ContractForge

-- 2.1.1/I12: Based on the payment terms agreed by VSP, the field office will generate BiMonth or Monthly financial and medical report and send it to MSIU Admin team to arrange the payments for the VSP.

-- L0 spec

structure Input where
  paymentTerms : String
  financialReport : String
  medicalReport : String
  deriving DecidableEq, Repr

structure Output where
  sentToMSIU : Bool
  reportType : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.paymentTerms = "BiMonthly" ∨ i.paymentTerms = "Monthly"
  post := fun i o => (o.sentToMSIU = true ↔
    (i.paymentTerms = "BiMonthly" → o.reportType = "BiMonthly") ∧
    (i.paymentTerms = "Monthly" → o.reportType = "Monthly"))

example : Spec.pre { paymentTerms := "Monthly", financialReport := "", medicalReport := "" } ∧
          Spec.post { paymentTerms := "Monthly", financialReport := "", medicalReport := "" }
                    { sentToMSIU := true, reportType := "Monthly" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentToMSIU := true, reportType := if x.paymentTerms = "BiMonthly" then "BiMonthly" else "Monthly" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
