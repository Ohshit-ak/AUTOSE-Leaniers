import ContractForge
open ContractForge

-- 2.2.2.1/S1: When a health event is investigated, it must be assigned an event identifier (i.e., Event ID) that is unique within the jurisdiction.

-- L0 spec

structure Input where
  eventIdentifier : String
  jurisdiction    : String
  deriving DecidableEq, Repr

structure Output where
  eventIdentifier : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.eventIdentifier ≠ "" ∧
                  i.eventIdentifier.toList.all (fun c => c.isAlphanum) = true
  post := fun i o => o.eventIdentifier = i.eventIdentifier ∧
                     (o.eventIdentifier.length = i.eventIdentifier.length) ∧
                     (i.eventIdentifier.toList.all (fun c => c.isAlphanum) = true)

example : Spec.pre { eventIdentifier := "HE1234", jurisdiction := "NY" } ∧
          Spec.post { eventIdentifier := "HE1234", jurisdiction := "NY" }
                    { eventIdentifier := "HE1234" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { eventIdentifier := x.eventIdentifier }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
