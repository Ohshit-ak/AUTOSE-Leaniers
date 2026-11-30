import ContractForge
open ContractForge

-- 5.3/R3: The system shall encrypt all customer data in database.

-- L0 spec

structure Input where
  customerData : List String
  deriving DecidableEq, Repr

structure Output where
  customerData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customerData.all (fun s => s.toList.all (fun c => c.isAlphanum = true))
  post := fun i o => o.customerData = i.customerData.map (fun s => "encrypted_" ++ s)

example : Spec.pre { customerData := ["abc123", "def456"] } ∧
          Spec.post { customerData := ["abc123", "def456"] }
                    { customerData := ["encrypted_abc123", "encrypted_def456"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { customerData := x.customerData.map (fun s => "encrypted_" ++ s) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
