import ContractForge
open ContractForge

-- 3.4.7/S1: The TCS shall be able to access data storage devices. [SSS339] The TCS shall have the functionality to transfer digital data as well as digital imagery to and from data storage devices. [SSS340]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  dataStorageDevice : String
  data              : List String
  imagery           : List String
  deriving DecidableEq, Repr

structure Output where
  transferredData  : List String
  transferredImagery : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ [] ∨ i.imagery ≠ []
  post := fun i o => (o.transferredData = i.data ∧ o.transferredImagery = i.imagery) ∨
                     (o.transferredData = [] ∧ o.transferredImagery = []) ∧
                     (o.transferredData.length + o.transferredImagery.length = i.data.length + i.imagery.length)

example : Spec.pre { dataStorageDevice := "device1", data := ["data1", "data2"], imagery := ["img1"] } ∧
          Spec.post { dataStorageDevice := "device1", data := ["data1", "data2"], imagery := ["img1"] }
                    { transferredData := ["data1", "data2"], transferredImagery := ["img1"] } := by
  unfold Spec; decide
