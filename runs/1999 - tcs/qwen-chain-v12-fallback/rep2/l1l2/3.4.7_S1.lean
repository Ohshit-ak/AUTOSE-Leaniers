import ContractForge
open ContractForge

-- 3.4.7/S1: The TCS shall be able to access data storage devices. [SSS339] The TCS shall have the functionality to transfer digital data as well as digital imagery to and from data storage devices. [SSS340]

-- L0 spec

structure Input where
  dataStorageDevice : String
  data              : List String
  imagery           : List String
  deriving DecidableEq, Repr

structure Output where
  transferredData  : List String
  transferredImagery : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ [] ∨ i.imagery ≠ []
  post := fun i o => (o.transferredData = i.data ∧ o.transferredImagery = i.imagery) ∨
                     (o.transferredData = [] ∧ o.transferredImagery = []) ∧
                     (o.transferredData.length + o.transferredImagery.length = i.data.length + i.imagery.length)

example : Spec.pre { dataStorageDevice := "device1", data := ["data1", "data2"], imagery := ["img1"] } ∧
          Spec.post { dataStorageDevice := "device1", data := ["data1", "data2"], imagery := ["img1"] }
                    { transferredData := ["data1", "data2"], transferredImagery := ["img1"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transferredData := x.data, transferredImagery := x.imagery }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
