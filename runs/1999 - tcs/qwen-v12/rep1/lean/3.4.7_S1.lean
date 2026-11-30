import ContractForge
open ContractForge

-- 3.4.7/S1: The TCS shall be able to access data storage devices. [SSS339] The TCS shall have the functionality to transfer digital data as well as digital imagery to and from data storage devices. [SSS340]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data   : String
  image  : String
  device : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  device  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ "" ∨ i.image ≠ ""
  post := fun i o => o.success = true ↔
    (i.data ≠ "" →
      -- Assume the TCS can write data to a device
      i.image = "" ∧
      i.device = o.device) ∧
    (i.image ≠ "" →
      -- Assume the TCS can write image data to a device
      i.data = "" ∧
      i.device = o.device)

example : Spec.pre { data := "12345", image := "", device := "storage1" } ∧
          Spec.post { data := "12345", image := "", device := "storage1" }
                    { success := true, device := "storage1" } := by
  unfold Spec; decide
