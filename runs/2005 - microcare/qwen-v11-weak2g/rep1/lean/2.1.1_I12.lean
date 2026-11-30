import ContractForge
open ContractForge

-- 2.1.1/I12: Based on the payment terms agreed by VSP, the field office will generate BiMonth or Monthly financial and medical report and send it to MSIU Admin team to arrange the payments for the VSP.
-- compiles: True · rejects_bad_example: True · checked: True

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
