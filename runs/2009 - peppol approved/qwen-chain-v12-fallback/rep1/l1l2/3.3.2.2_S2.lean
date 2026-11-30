import ContractForge
open ContractForge

-- 3.3.2.2/S2: It has to be defined whether a VCD package can have its own validity or if its validity is only based on the contained information.

-- L0 spec

structure Input where
  vcd_package_validity : Bool
  contained_information_validity : Bool
  deriving DecidableEq, Repr

structure Output where
  vcd_package_validity : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcd_package_validity = true → i.contained_information_validity = true
  post := fun i o => o.vcd_package_validity = i.vcd_package_validity ∧
                     (o.vcd_package_validity = true ↔ i.vcd_package_validity = true)

example : Spec.pre { vcd_package_validity := true, contained_information_validity := true } ∧
          Spec.post { vcd_package_validity := true, contained_information_validity := true }
                     { vcd_package_validity := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { vcd_package_validity := x.vcd_package_validity }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
