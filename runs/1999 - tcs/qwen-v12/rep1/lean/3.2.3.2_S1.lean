import ContractForge
open ContractForge

-- 3.2.3.2/S1: The TCS shall display live and recorded imagery data, with as well as without annotation and overlay, upon operator request. [SSS195] Annotation includes operator generated comments as well as graphics which are superimposed on the imagery.
-- compiles: True · rejects_bad_example: True · checked: True

structure ImageryData where
  live  : Bool
  image : String
  annotation : Option String
  deriving DecidableEq, Repr

structure Input where
  imageryData : ImageryData
  annotation  : Option String
  deriving DecidableEq, Repr

structure Output where
  displayed : ImageryData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.imageryData.live ∨ i.imageryData.image ≠ ""
  post := fun i o =>
    o.displayed.image = i.imageryData.image ∧
    o.displayed.live = i.imageryData.live ∧
    (o.displayed.annotation = i.annotation ∨
     (i.annotation.isNone ∧ o.displayed.annotation.isNone) ∨
     (i.annotation.isSome ∧ o.displayed.annotation.isSome ∧
      (i.annotation.getD "") = (o.displayed.annotation.getD "")))

example : Spec.pre { imageryData := { live := true, image := "live1", annotation := none }, annotation := none } ∧
          Spec.post { imageryData := { live := true, image := "live1", annotation := none }, annotation := none }
                    { displayed := { live := true, image := "live1", annotation := none } } := by
  unfold Spec; decide
