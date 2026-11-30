import ContractForge
open ContractForge

-- 2.1.1/I12: Based on the payment terms agreed by VSP, the field office will generate BiMonth or Monthly financial and medical report and send it to MSIU Admin team to arrange the payments for the VSP.

-- L0 spec

structure Input where
  vspName  : String
  paymentTerms : String
  financialReport  : String
  medicalReport   : String
  deriving DecidableEq, Repr

structure Output where
  reportGenerated : Bool
  reportType      : String
  reportSent      : Bool
  reportContent   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.paymentTerms = "BiMonthly" ∨ i.paymentTerms = "Monthly"
  post := fun i o => o.reportGenerated = true ∧
                     (o.reportType = "BiMonthly" ↔ i.paymentTerms = "BiMonthly") ∧
                     (o.reportType = "Monthly" ↔ i.paymentTerms = "Monthly") ∧
                     o.reportSent = true ∧
                     o.reportContent = i.financialReport ++ "\n" ++ i.medicalReport

example : Spec.pre { vspName := "VSP1", paymentTerms := "Monthly", financialReport := "Report1", medicalReport := "Report2" } ∧
          Spec.post { vspName := "VSP1", paymentTerms := "Monthly", financialReport := "Report1", medicalReport := "Report2" }
                    { reportGenerated := true, reportType := "Monthly", reportSent := true, reportContent := "Report1\nReport2" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { reportGenerated := true,
    reportType := if x.paymentTerms = "BiMonthly" then "BiMonthly" else if x.paymentTerms = "Monthly" then "Monthly" else "Unknown",
    reportSent := true,
    reportContent := x.financialReport ++ "\n" ++ x.medicalReport }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
