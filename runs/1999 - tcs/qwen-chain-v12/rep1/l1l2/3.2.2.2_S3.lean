import ContractForge
open ContractForge

-- 3.2.2.2/S3: The TCS shall receive, process, and present payload data to the operator so that the status of the payload can be determined. [SSS151]

-- L0 spec

structure PayloadData where
  status : String
  deriving DecidableEq, Repr

structure Input where
  payloadData : List PayloadData
  deriving DecidableEq, Repr

structure Output where
  presentedData : List PayloadData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloadData.Nodup ∧ i.payloadData.all (fun pd => pd.status ≠ "")
  post := fun i o => o.presentedData = i.payloadData.filter (fun pd => pd.status ≠ "")

example : Spec.pre { payloadData := [{ status := "active" }, { status := "inactive" }] } ∧
          Spec.post { payloadData := [{ status := "active" }, { status := "inactive" }] }
                    { presentedData := [{ status := "active" }, { status := "inactive" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { presentedData := x.payloadData.filter (fun pd => pd.status ≠ "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
