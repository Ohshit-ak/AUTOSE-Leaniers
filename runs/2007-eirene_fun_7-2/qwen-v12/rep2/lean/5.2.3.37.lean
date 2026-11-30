import ContractForge
open ContractForge

-- 5.2.3.37: 5.2.3.37 There shall be a fixed relationship between the telephone numbers of radios installed in the locomotive/coach and the stock number, which shall remain even if the radio is changed. (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Radio where
  stockNumber : Nat
  telephoneNumber : Nat
  deriving DecidableEq, Repr

structure Input where
  radios : List Radio
  newRadio : Radio
  deriving DecidableEq, Repr

structure Output where
  updatedRadios : List Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newRadio.stockNumber ≠ 0
  post := fun i o =>
    (∀ r ∈ o.updatedRadios, r.stockNumber = i.newRadio.stockNumber) ∧
    (o.updatedRadios.length = i.radios.length) ∧
    (o.updatedRadios = i.radios.map (fun r => if r.telephoneNumber = i.newRadio.telephoneNumber then i.newRadio else r))

example : Spec.pre { radios := [], newRadio := { stockNumber := 1, telephoneNumber := 300 } } ∧ Spec.post { radios := [], newRadio := { stockNumber := 1, telephoneNumber := 300 } } { updatedRadios := [] } := by
  unfold Spec; decide
