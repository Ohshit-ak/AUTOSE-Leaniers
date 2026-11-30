import ContractForge
open ContractForge

-- 3./I5: The VSP will send the collected claim forms monthly and send it to MSIU field office.
-- compiles: True · rejects_bad_example: True · checked: True

structure ClaimForm where
  formId : Nat
  month  : Nat
  year   : Nat
  fields : List String
  deriving DecidableEq, Repr

structure Input where
  claimForms : List ClaimForm
  month      : Nat
  year       : Nat
  deriving DecidableEq, Repr

structure Output where
  received  : Bool
  message   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claimForms.Nodup ∧ 1 ≤ i.month ∧ i.month ≤ 12 ∧ 2023 ≤ i.year
  post := fun i o => (o.received = true ↔
    i.claimForms.length > 0 ∧
    i.claimForms.any (fun cf => cf.month = i.month ∧ cf.year = i.year)) ∧
    (o.received = false → o.message = "No claim forms for the specified month and year.")

example : Spec.pre { claimForms := [{ formId := 1, month := 5, year := 2023, fields := ["field1"] }],
                     month := 5, year := 2023 } ∧
          Spec.post { claimForms := [{ formId := 1, month := 5, year := 2023, fields := ["field1"] }],
                      month := 5, year := 2023 }
                    { received := true, message := "" } := by
  unfold Spec; decide
