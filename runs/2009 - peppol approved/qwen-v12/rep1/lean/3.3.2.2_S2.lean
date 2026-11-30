import ContractForge
open ContractForge

-- 3.3.2.2/S2: It has to be defined whether a VCD package can have its own validity or if its validity is only based on the contained information.
-- compiles: True · rejects_bad_example: None · checked: True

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
