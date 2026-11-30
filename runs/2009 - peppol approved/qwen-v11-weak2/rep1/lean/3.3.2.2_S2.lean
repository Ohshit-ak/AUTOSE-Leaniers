import ContractForge
open ContractForge

-- 3.3.2.2/S2: It has to be defined whether a VCD package can have its own validity or if its validity is only based on the contained information.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vcd_package_validity : String
  contained_information_validity : String
  deriving DecidableEq, Repr

structure Output where
  validity : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vcd_package_validity ≠ "" ∧ i.contained_information_validity ≠ ""
  post := fun i o => (o.validity = i.vcd_package_validity ↔
    i.vcd_package_validity = "yes") ∧
                     (o.validity = i.contained_information_validity ↔
    i.vcd_package_validity = "no")

example : Spec.pre { vcd_package_validity := "yes", contained_information_validity := "valid" } ∧
          Spec.post { vcd_package_validity := "yes", contained_information_validity := "valid" }
                    { validity := "yes" } := by
  unfold Spec; decide
