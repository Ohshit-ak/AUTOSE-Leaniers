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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  action : String
  trainNumbers : List TrainNumber
  deriving DecidableEq, Repr

def RegisterTrainNumbersContract : Contract Input Mid where
  pre  := fun i => i.trainNumbers.Nodup
  post := fun i m => (m.action = "registered" ↔
                     ∃ tn ∈ i.trainNumbers, m.trainNumbers.contains tn) ∧ m.trainNumbers = i.trainNumbers

def PerformActionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => m.action = "registered" →
                     (o.action = "registered" ∧ o.trainNumbers = m.trainNumbers) ∨
                     (o.action = "deregistered" ∧
                      o.trainNumbers.length = m.trainNumbers.length - 1 ∧
                      ∀ tn ∈ m.trainNumbers, o.trainNumbers.contains tn → o.trainNumbers.count tn = m.trainNumbers.count tn - 1)


