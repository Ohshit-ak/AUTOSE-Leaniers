import ContractForge
open ContractForge

-- 4.1.1.3a#2: It shall be possible to send information on adhesion conditions from trackside.

-- L0 spec

structure AdhesionCondition where
  friction : Nat
  temperature : Nat
  speed : Nat
  deriving DecidableEq, Repr

structure Input where
  condition : AdhesionCondition
  deriving DecidableEq, Repr

structure Output where
  conditionSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.conditionSent = true

example : Spec.pre { condition := { friction := 5, temperature := 100, speed := 200 } } ∧
          Spec.post { condition := { friction := 5, temperature := 100, speed := 200 } }
                    { conditionSent := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { conditionSent := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
