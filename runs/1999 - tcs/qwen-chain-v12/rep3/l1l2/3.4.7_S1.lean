import ContractForge
open ContractForge

-- 3.4.7/S1: The TCS shall be able to access data storage devices. [SSS339] The TCS shall have the functionality to transfer digital data as well as digital imagery to and from data storage devices. [SSS340]

-- L0 spec

structure Input where
  digitalData  : List String
  digitalImagery : List String
  deriving DecidableEq, Repr

structure Output where
  transferredData  : List String
  transferredImagery : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.digitalData.Nodup ∧ i.digitalImagery.Nodup
  post := fun i o => (o.transferredData = i.digitalData ∧ o.transferredImagery = i.digitalImagery) ↔
                     (o.transferredData.Nodup ∧ o.transferredImagery.Nodup)

example : Spec.pre { digitalData := ["data1", "data2"], digitalImagery := ["img1", "img2"] } ∧
          Spec.post { digitalData := ["data1", "data2"], digitalImagery := ["img1", "img2"] }
                    { transferredData := ["data1", "data2"], transferredImagery := ["img1", "img2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transferredData := x.digitalData, transferredImagery := x.digitalImagery }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
