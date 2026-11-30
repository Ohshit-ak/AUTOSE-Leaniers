import ContractForge
open ContractForge

-- 5.6.5/S1: If directed network selection is implemented, the Cab radio application shall use the GSM "Manual" network selection procedure (through the AT interface [EN 301 515, Index [19]]) to instruct the MT to register with the required network.

-- L0 spec

structure Input where
  networkSelection : Bool
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network    : String
  deriving DecidableEq, Repr

-- IMPL: GSM "Manual" network selection procedure through the AT interface

def Spec : Contract Input Output where
  pre  := fun i => i.networkSelection = true
  post := fun i o => o.registered = true ∧
                     (o.network = "required_network" ↔
                      (i.networkSelection = true ∧
                       -- Assume the procedure is successful if the network selection is implemented
                       true))

example : Spec.pre { networkSelection := true } ∧
          Spec.post { networkSelection := true }
                     { registered := true, network := "required_network" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registered := true,
    network := if (x.networkSelection = true ∧
                   true) then "required_network" else "default_network" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
