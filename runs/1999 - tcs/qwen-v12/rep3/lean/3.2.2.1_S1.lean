import ContractForge
open ContractForge

-- 3.2.2.1/S1: The TCS shall be capable of being interoperable with Predator and Outrider UAVs across the 5 levels of UAV interaction. [SSS011] The TCS shall have the capability to control and monitor multiple types of AVs. [SSS112] TCS shall notify the operator when AV performance parameters are out of limits. [SSS113] The TCS shall provide the capability to pass control of an AV to another TCS [SSS114], and receive control of an AV from another TCS [SSS115].
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  tcsId    : String
  avType   : String
  control  : Bool
  notify   : Bool
  deriving DecidableEq, Repr

structure Output where
  tcsId    : String
  avType   : String
  control  : Bool
  notify   : Bool
  operatorNotification : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tcsId ≠ "" ∧ i.avType ≠ ""
  post := fun i o => (o.tcsId = i.tcsId ∧ o.avType = i.avType) ∧
                     (o.control = i.control ∨ (i.control = false ∧ o.notify = true)) ∧
                     (o.notify = i.notify ∨ (i.notify = false ∧ o.operatorNotification = true))

example : Spec.pre { tcsId := "TCS1", avType := "UAV", control := true, notify := false } ∧
          Spec.post { tcsId := "TCS1", avType := "UAV", control := true, notify := false }
                    { tcsId := "TCS1", avType := "UAV", control := true, notify := false, operatorNotification := false } := by
  unfold Spec; decide
