import ContractForge
open ContractForge

-- Design Constraints/S15: The allowed users only can able to Add, Modify or delete the VSP master information including payment terms.

-- L0 spec

structure VSPInfo where
  name     : String
  paymentTerms : String
  deriving DecidableEq, Repr

structure Input where
  vspInfo : VSPInfo
  action  : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  vspInfo : VSPInfo
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action = "add" ∨ i.action = "modify" ∨ i.action = "delete"
  post := fun i o => o.success ↔
    (i.action = "add" → o.vspInfo.name ≠ "" ∧ o.vspInfo.paymentTerms ≠ "")
    ∧
    (i.action = "modify" → o.vspInfo.name = i.vspInfo.name ∧ o.vspInfo.paymentTerms = i.vspInfo.paymentTerms)
    ∧
    (i.action = "delete" → o.vspInfo.name = i.vspInfo.name ∧ o.vspInfo.paymentTerms = i.vspInfo.paymentTerms)

example : Spec.pre { vspInfo := { name := "VSP1", paymentTerms := "30 days" }, action := "modify" } ∧
          Spec.post { vspInfo := { name := "VSP1", paymentTerms := "30 days" }, action := "modify" }
                    { success := true, vspInfo := { name := "VSP1", paymentTerms := "30 days" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := 
      (x.action = "add" → x.vspInfo.name ≠ "" ∧ x.vspInfo.paymentTerms ≠ "")
    ∧
    (x.action = "modify" → x.vspInfo.name = x.vspInfo.name ∧ x.vspInfo.paymentTerms = x.vspInfo.paymentTerms)
    ∧
    (x.action = "delete" → x.vspInfo.name = x.vspInfo.name ∧ x.vspInfo.paymentTerms = x.vspInfo.paymentTerms),
    vspInfo := x.vspInfo
  }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
