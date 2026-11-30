import ContractForge
open ContractForge

-- 7.2.3.11: 7.2.3.11 Where a change of functional number is required, it shall be possible for the user to initiate the change. (M) Store/retrieve numbers and their details

-- L0 spec

structure Input where
  functionalNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  functionalNumbers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumbers.Nodup ∧ i.functionalNumbers.all (·.length > 0)
  post := fun i o =>
    o.functionalNumbers = i.functionalNumbers

example : Spec.pre { functionalNumbers := ["001", "002", "003"] } ∧
          Spec.post { functionalNumbers := ["001", "002", "003"] }
                    { functionalNumbers := ["001", "002", "003"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { functionalNumbers := x.functionalNumbers }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
