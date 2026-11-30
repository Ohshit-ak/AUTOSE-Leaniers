import ContractForge
open ContractForge

-- 5.6.1/S1: Incoming calls to the Cab radio shall be routed to the correct on-train user or device using information contained in the sub-addressing field.

-- L0 spec

structure Input where
  subAddressingField : String
  onTrainUsers       : List String
  deriving DecidableEq, Repr

structure Output where
  routedTo          : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subAddressingField ≠ ""
  post := fun i o => 
    ∃ user ∈ i.onTrainUsers, 
      (o.routedTo = user ↔ i.subAddressingField.toList.all (fun c => c.isDigit) = true) ∧
      (o.routedTo = user ↔ i.subAddressingField.toList.all (fun c => c.isDigit) = false ∧
                           i.subAddressingField = user) ∧
      o.routedTo ≠ ""

example : Spec.pre { subAddressingField := "a", onTrainUsers := ["user1", "user2"] } ∧ Spec.post { subAddressingField := "a", onTrainUsers := ["user1", "user2"] } { routedTo := "user1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { routedTo := if x.subAddressingField.toList.all (fun c => c.isDigit) = true then
                 if x.subAddressingField ∈ x.onTrainUsers then
                   x.subAddressingField
                 else
                   ""
               else
                 if x.subAddressingField ∈ x.onTrainUsers then
                   x.subAddressingField
                 else
                   ""
  }
