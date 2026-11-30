import ContractForge
open ContractForge

-- 2.9.2.1/I6: System-wide data capacity. The data capacity of the system is limited by transfer methods and technology, as well as archiving capacity on site. The system data capacity is capable of retaining 7 days of data produced by the largest instrument, the last 3 days of which must be available interactively from hard disk or similar medium.

-- L0 spec

structure Input where
  largestInstrumentData : List String
  deriving DecidableEq, Repr

structure Output where
  retainedData : List String
  length       : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.largestInstrumentData.Nodup
  post := fun i o => o.retainedData.length = 7 ∧
                     o.retainedData.length ≤ i.largestInstrumentData.length ∧
                     (o.retainedData.length = 3 →
                      o.retainedData = i.largestInstrumentData.take 3) ∧
                     (o.retainedData.length = 7 →
                      o.retainedData = i.largestInstrumentData.take 7)

example : Spec.pre { largestInstrumentData := ["data1", "data2", "data3", "data4", "data5", "data6", "data7", "data8", "data9"] } ∧
          Spec.post { largestInstrumentData := ["data1", "data2", "data3", "data4", "data5", "data6", "data7", "data8", "data9"] }
                    { retainedData := ["data1", "data2", "data3", "data4", "data5", "data6", "data7"], length := 7 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { retainedData := x.largestInstrumentData.take 7,
    length := 7 }
