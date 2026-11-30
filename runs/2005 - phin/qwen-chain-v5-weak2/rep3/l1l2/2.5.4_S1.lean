import ContractForge
open ContractForge

-- 2.5.4/S1: Systems supporting OM should be able to receive, parse and process messages for laboratory test request responses, in accordance with PHIN Laboratory Test Order Response Message Implementation Guide, available at www.cdc.gov/phin.

-- L0 spec

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  parsed : Bool
  data   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.parsed = true ↔
    (i.message.toList.all Char.isAlphanum = true ∧
     (o.data = some "test" ∨ o.data = some "result" ∨ o.data = some "status"))

example : Spec.pre { message := "test123" } ∧
          Spec.post { message := "test123" }
                    { parsed := true, data := some "test" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { parsed := x.message.toList.all Char.isAlphanum ∧
              (x.message = "test" ∨ x.message = "result" ∨ x.message = "status"),
    data := 
      if x.message = "test" then some "test"
      else if x.message = "result" then some "result"
      else if x.message = "status" then some "status"
      else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
