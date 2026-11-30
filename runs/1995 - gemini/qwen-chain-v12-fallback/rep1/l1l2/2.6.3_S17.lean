import ContractForge
open ContractForge

-- 2.6.3/S17: However it must be recognized that:

-- L0 spec

structure Input where
  visitorId : String
  deriving DecidableEq, Repr

structure Output where
  recognized : Bool
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visitorId ≠ ""
  post := fun i o => o.recognized = true ↔
    (i.visitorId = "12345" ∧ i.visitorId.length = 5) ∨
    (i.visitorId = "67890" ∧ i.visitorId.length = 5) ∨
    (i.visitorId = "abcde" ∧ i.visitorId.length = 5)

example : Spec.pre { visitorId := "12345" } ∧
          Spec.post { visitorId := "12345" }
                    { recognized := true, message := "Visitor recognized." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { recognized := decide ((x.visitorId = "12345" ∧ x.visitorId.length = 5) ∨
    (x.visitorId = "67890" ∧ x.visitorId.length = 5) ∨
    (x.visitorId = "abcde" ∧ x.visitorId.length = 5)),
    message := "" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
