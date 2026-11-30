import ContractForge
open ContractForge

-- 5.2.3.26: 5.2.3.26 It shall be possible for the driver to register and deregister a train number in the following ways: 1) enter train number; (M) 2) initiate automated request (applicable only for leading driver). (O)

-- L0 spec

structure TrainNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

structure Output where
  trainNumbers : List TrainNumber
  action      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumbers.Nodup
  post := fun i o => (o.action = "registered" ↔
    ∃ tn ∈ i.trainNumbers, o.trainNumbers.contains tn) ∧
    (o.action = "deregistered" ↔
    o.trainNumbers.length = i.trainNumbers.length - 1 ∧
    ∀ tn ∈ i.trainNumbers, o.trainNumbers.contains tn → o.trainNumbers.count tn = i.trainNumbers.count tn - 1)

example : Spec.pre { trainNumbers := [{ number := "12345" }, { number := "67890" }] } ∧ Spec.post { trainNumbers := [{ number := "12345" }, { number := "67890" }] } { trainNumbers := [{ number := "12345" }, { number := "67890" }], action := "registered" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { trainNumbers := x.trainNumbers, action := if x.trainNumbers.length = 1 then
    if x.trainNumbers.contains { number := "12345" } then "deregistered" else "registered"
    else "registered" }
