import ContractForge
open ContractForge

-- 4.1.8.5: The onboard shall be capable to switch to another ETCS status when transmitted from trackside

-- L0 spec

structure Input where
  currentStatus : String
  newStatus     : String
  deriving DecidableEq, Repr

structure Output where
  switched     : Bool
  newStatusSet : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentStatus ≠ ""
  post := fun i o => (o.switched = true ∧ o.newStatusSet = true ↔
    i.newStatus = "CTCS2" ∧ i.currentStatus ≠ "CTCS2") ∨
                     (o.switched = false ∧ o.newStatusSet = false)

example : Spec.pre { currentStatus := "CTCS1", newStatus := "CTCS2" } ∧
          Spec.post { currentStatus := "CTCS1", newStatus := "CTCS2" }
                    { switched := true, newStatusSet := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { switched := x.newStatus = "CTCS2" ∧ x.currentStatus ≠ "CTCS2", 
    newStatusSet := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
