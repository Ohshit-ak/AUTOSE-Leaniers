import ContractForge
open ContractForge

-- 3.4.7/S1: The TCS shall be able to access data storage devices. [SSS339] The TCS shall have the functionality to transfer digital data as well as digital imagery to and from data storage devices. [SSS340]
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  digitalData  : List String
  digitalImagery : List String
  deriving DecidableEq, Repr

structure Output where
  transferredData  : List String
  transferredImagery : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.digitalData.Nodup ∧ i.digitalImagery.Nodup
  post := fun i o => (o.transferredData = i.digitalData ∧ o.transferredImagery = i.digitalImagery) ↔
                     (o.transferredData.Nodup ∧ o.transferredImagery.Nodup)

example : Spec.pre { digitalData := ["data1", "data2"], digitalImagery := ["img1", "img2"] } ∧
          Spec.post { digitalData := ["data1", "data2"], digitalImagery := ["img1", "img2"] }
                    { transferredData := ["data1", "data2"], transferredImagery := ["img1", "img2"] } := by
  unfold Spec; decide
