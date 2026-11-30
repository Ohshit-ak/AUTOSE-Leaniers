import ContractForge
open ContractForge

-- 5.2.3.29: 5.2.3.29 The driver shall be warned (by audible and visual indications) if a train with the same train number is already registered on the same network. (M)

-- L0 spec

structure Train where
  number : String
  deriving DecidableEq, Repr

structure Network where
  trains : List Train
  deriving DecidableEq, Repr

structure Input where
  trainNumber : String
  network     : Network
  deriving DecidableEq, Repr

structure Output where
  warned : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ ""
  post := fun i o => o.warned = true ↔
    ∃ t ∈ i.network.trains, t.number = i.trainNumber

example : Spec.pre { trainNumber := "12345", network := { trains := [{ number := "12345" }] } } ∧
          Spec.post { trainNumber := "12345", network := { trains := [{ number := "12345" }] } }
                    { warned := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { warned := decide (∃ t ∈ x.network.trains, t.number = x.trainNumber) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
