import ContractForge
open ContractForge

-- 2.9.3/I2: In addition, there is the need for transmission of images matching the original resolution. This high-quality transmission must require less than 20 sec, and can only be assisted with loss-less compression.
-- compiles: True · rejects_bad_example: True · checked: True

structure Image where
  resolution : Nat
  data       : List Nat
  deriving DecidableEq, Repr

structure Input where
  image : Image
  deriving DecidableEq, Repr

structure Output where
  compressedImage : Image
  elapsedMicros   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.image.data.length > 0
  post := fun i o => o.compressedImage.resolution = i.image.resolution ∧
                     o.elapsedMicros < 20000000

example : Spec.pre { image := { resolution := 1920, data := [1, 2, 3] } } ∧
          Spec.post { image := { resolution := 1920, data := [1, 2, 3] } }
                    { compressedImage := { resolution := 1920, data := [1, 2, 3] }, elapsedMicros := 10000000 } := by
  unfold Spec; decide
