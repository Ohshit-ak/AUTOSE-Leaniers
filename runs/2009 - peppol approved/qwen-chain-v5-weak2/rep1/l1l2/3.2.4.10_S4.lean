import ContractForge
open ContractForge

-- 3.2.4.10/S4: As it is quite complex to establish a common and unique classification scheme cross-border and cross-sector, business document instances should be carry metadata about classification schemes they use."

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { document := x.document,
    schemesUsed := x.schemesUsed }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
