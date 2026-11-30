import ContractForge
open ContractForge

-- 5.3.9/S2: Each of the other cabs on the train will be contacted using its functional number (registered by the other drivers prior to the establishment of the call).

-- L0 spec

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  callerNumber : Nat
  functionalNumbers : List FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  contacted : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callerNumber ≠ 0
  post := fun i o => o.contacted = i.functionalNumbers.filter (fun fn => fn.number ≠ i.callerNumber)

example : Spec.pre { callerNumber := 1, functionalNumbers := [{ number := 1 }, { number := 2 }, { number := 3 }] } ∧
          Spec.post { callerNumber := 1, functionalNumbers := [{ number := 1 }, { number := 2 }, { number := 3 }] }
                     { contacted := [{ number := 2 }, { number := 3 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { contacted := x.functionalNumbers.filter (fun fn => fn.number ≠ x.callerNumber) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
