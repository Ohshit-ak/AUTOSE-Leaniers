import ContractForge
open ContractForge

-- 5.2.3.37: 5.2.3.37 There shall be a fixed relationship between the telephone numbers of radios installed in the locomotive/coach and the stock number, which shall remain even if the radio is changed. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Radio where
  telephoneNumber : Nat
  stockNumber     : Nat
  deriving DecidableEq, Repr

structure Input where
  radios : List Radio
  deriving DecidableEq, Repr

structure Output where
  radios : List Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radios.Nodup
  post := fun i o => o.radios.length = i.radios.length ∧
                     ∀ r ∈ i.radios, ∃ r' ∈ o.radios, r'.telephoneNumber = r.telephoneNumber ∧ r'.stockNumber = r.stockNumber

example : Spec.pre { radios := [{ telephoneNumber := 123, stockNumber := 456 },
                                 { telephoneNumber := 789, stockNumber := 567 }] } ∧
          Spec.post { radios := [{ telephoneNumber := 123, stockNumber := 456 },
                                  { telephoneNumber := 789, stockNumber := 567 }] }
                    { radios := [{ telephoneNumber := 123, stockNumber := 456 },
                                 { telephoneNumber := 789, stockNumber := 567 }] } := by
  unfold Spec; decide
