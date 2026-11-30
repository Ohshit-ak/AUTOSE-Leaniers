import ContractForge
open ContractForge

-- 3.21.1/S2: They can be added to user's database by using TAN wizard and can contain all letters and numbers.

-- L0 spec

structure TAN where
  value : String
  deriving DecidableEq, Repr

structure Input where
  tanValue : String
  users    : List TAN
  deriving DecidableEq, Repr

structure Output where
  users    : List TAN
  newUser : TAN
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tanValue.toList.all (·.isAlphanum) = true
  post := fun i o => (o.newUser.value = i.tanValue ∧ o.users = i.users ++ [o.newUser]) ↔
                     i.tanValue.toList.all (·.isAlphanum) = true

example : Spec.pre { tanValue := "AB123CD", users := [] } ∧
          Spec.post { tanValue := "AB123CD", users := [] }
                    { newUser := { value := "AB123CD" }, users := [{ value := "AB123CD" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { users := x.users ++ [ { value := x.tanValue } ],
    newUser := { value := x.tanValue } }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
