import ContractForge
open ContractForge

-- 3.2.4.10/S4: As it is quite complex to establish a common and unique classification scheme cross-border and cross-sector, business document instances should be carry metadata about classification schemes they use."
-- compiles: True · rejects_bad_example: True · checked: True

structure ClassificationScheme where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  document : String
  schemesUsed : List ClassificationScheme
  deriving DecidableEq, Repr

structure Output where
  document : String
  schemesUsed : List ClassificationScheme
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.document ≠ "" ∧ i.schemesUsed.Nodup ∧ i.schemesUsed.any (fun s => s.name ≠ "")
  post := fun i o => o.document = i.document ∧
                     o.schemesUsed = i.schemesUsed

example : Spec.pre { document := "Business report", schemesUsed := [{ id := 1, name := "Scheme A" }] } ∧
          Spec.post { document := "Business report", schemesUsed := [{ id := 1, name := "Scheme A" }] }
                    { document := "Business report", schemesUsed := [{ id := 1, name := "Scheme A" }] } := by
  unfold Spec; decide
