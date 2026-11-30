import ContractForge
open ContractForge

-- 3.2.3.2/S1: The TCS shall display live and recorded imagery data, with as well as without annotation and overlay, upon operator request. [SSS195] Annotation includes operator generated comments as well as graphics which are superimposed on the imagery.
-- compiles: True · rejects_bad_example: True · checked: True

structure ImageryData where
  live  : Bool
  image : String
  annotation : Option String
  overlay : Option String
  deriving DecidableEq, Repr

structure Input where
  imagery : ImageryData
  annotation : Option String
  overlay : Option String
  deriving DecidableEq, Repr

structure Output where
  displayed : ImageryData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.imagery.live ∨ i.imagery.image ≠ ""
  post := fun i o => o.displayed.image = i.imagery.image ∧
                     o.displayed.live = i.imagery.live ∧
                     o.displayed.annotation = i.imagery.annotation.getD (i.annotation.getD "")
                     ∧
                     o.displayed.overlay = i.imagery.overlay.getD (i.overlay.getD "")

example : Spec.pre { imagery := { live := true, image := "live.jpg", annotation := none, overlay := none },
                     annotation := some "Comment", overlay := some "Overlay" } ∧
          Spec.post { imagery := { live := true, image := "live.jpg", annotation := none, overlay := none },
                      annotation := some "Comment", overlay := some "Overlay" }
                    { displayed := { live := true, image := "live.jpg", annotation := some "Comment", overlay := some "Overlay" } } := by
  unfold Spec; decide
