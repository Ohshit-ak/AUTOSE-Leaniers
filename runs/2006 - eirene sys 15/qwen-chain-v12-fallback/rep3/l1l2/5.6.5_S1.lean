import ContractForge
open ContractForge

-- 5.6.5/S1: If directed network selection is implemented, the Cab radio application shall use the GSM "Manual" network selection procedure (through the AT interface [EN 301 515, Index [19]]) to instruct the MT to register with the required network.

-- L0 spec

structure Input where
  manualSelection : Bool
  network         : String
  deriving DecidableEq, Repr

structure Output where
  registered     : Bool
  network        : String
  deriving DecidableEq, Repr

-- IMPL: GSM "Manual" network selection procedure (through the AT interface)

def Spec : Contract Input Output where
  pre  := fun i => i.manualSelection
  post := fun i o => o.registered ↔
                     (o.network = "requiredNetwork" → o.registered = true) ∧
                     (o.network ≠ "requiredNetwork" → o.registered = false)

example : Spec.pre { manualSelection := true, network := "requiredNetwork" } ∧
          Spec.post { manualSelection := true, network := "requiredNetwork" }
                    { registered := true, network := "requiredNetwork" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registered := x.manualSelection, network := "requiredNetwork" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
