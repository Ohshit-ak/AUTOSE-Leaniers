import ContractForge
open ContractForge

-- 3./I5: The VSP will send the collected claim forms monthly and send it to MSIU field office.
-- compiles: True · rejects_bad_example: None · checked: True

structure ClaimForm where
  formId : Nat
  date   : String
  deriving DecidableEq, Repr

structure Input where
  claims : List ClaimForm
  dateSent : String
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  dateSent  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.length > 0
  post := fun i o => o.processed = true ∧
                     o.dateSent = i.dateSent

example : Spec.pre { claims := [{ formId := 1, date := "2023-10-01" },
                                 { formId := 2, date := "2023-10-01" }],
                     dateSent := "2023-10-01" } ∧
          Spec.post { claims := [{ formId := 1, date := "2023-10-01" },
                                 { formId := 2, date := "2023-10-01" }],
                      dateSent := "2023-10-01" }
                    { processed := true, dateSent := "2023-10-01" } := by
  unfold Spec; decide
