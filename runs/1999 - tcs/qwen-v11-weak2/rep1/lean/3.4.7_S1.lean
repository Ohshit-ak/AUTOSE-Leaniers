import ContractForge
open ContractForge

-- 3.4.7/S1: The TCS shall be able to access data storage devices. [SSS339] The TCS shall have the functionality to transfer digital data as well as digital imagery to and from data storage devices. [SSS340]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  dataStorageDevice : String
  data               : List Nat
  imagery            : List Nat
  deriving DecidableEq, Repr

structure Output where
  dataTransferred   : Bool
  imageryTransferred : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dataStorageDevice ≠ ""
  post := fun i o => (o.dataTransferred = true ↔ i.data.length > 0) ∧
                     (o.imageryTransferred = true ↔ i.imagery.length > 0)

example : Spec.pre { dataStorageDevice := "device1", data := [1, 2, 3], imagery := [4, 5, 6] } ∧
          Spec.post { dataStorageDevice := "device1", data := [1, 2, 3], imagery := [4, 5, 6] }
                    { dataTransferred := true, imageryTransferred := true } := by
  unfold Spec; decide
