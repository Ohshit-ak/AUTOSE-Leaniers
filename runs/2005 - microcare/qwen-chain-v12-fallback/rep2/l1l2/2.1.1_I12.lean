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
  post := fun i o => o.sentToMSIU = true ∧
                     (o.reportType = "BiMonthly" ↔ i.paymentTerms = "BiMonthly") ∧
                     (o.reportType = "Monthly" ↔ i.paymentTerms = "Monthly") ∧
                     (o.reportType = "BiMonthly" → i.financialReport ≠ "" ∧ i.medicalReport ≠ "") ∧
                     (o.reportType = "Monthly" → i.financialReport ≠ "" ∨ i.medicalReport ≠ "")

example : Spec.pre { paymentTerms := "Monthly", financialReport := "report1", medicalReport := "report2" } ∧
          Spec.post { paymentTerms := "Monthly", financialReport := "report1", medicalReport := "report2" }
                    { sentToMSIU := true, reportType := "Monthly" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { sentToMSIU := true,
    reportType := if x.financialReport ≠ "" ∧ x.medicalReport ≠ "" then "BiMonthly" else "Monthly" }
