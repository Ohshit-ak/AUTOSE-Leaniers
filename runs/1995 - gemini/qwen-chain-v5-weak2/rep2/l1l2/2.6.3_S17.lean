import ContractForge
open ContractForge

-- 2.6.3/S17: However it must be recognized that:

-- L0 spec

structure Input where
  visitorID : Nat
  instrumentID : Nat
  deriving DecidableEq, Repr

structure Output where
  recognized : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visitorID ≠ 0 ∧ i.instrumentID ≠ 0
  post := fun i o => (o.recognized = true ↔
    i.visitorID = i.instrumentID) ∧
    (o.recognized = false → o.message = "Visitor and instrument IDs do not match.")

example : Spec.pre { visitorID := 1, instrumentID := 1 } ∧
          Spec.post { visitorID := 1, instrumentID := 1 }
                    { recognized := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  match_ : Bool
  message : String
  deriving DecidableEq, Repr

def RecognizeIDContract : Contract Input Mid where
  pre  := fun i => i.visitorID ≠ 0 ∧ i.instrumentID ≠ 0
  post := fun i m => m.match_ = (i.visitorID = i.instrumentID) ∧
                     (m.match_ = false → m.message = "Visitor and instrument IDs do not match.")

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.recognized = m.match_ ∧
                     (o.recognized = false → o.message = m.message)

theorem po1 : Contract.Compatible RecognizeIDContract FormatMessageContract := by
  discharge_po1 [RecognizeIDContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (RecognizeIDContract.seq FormatMessageContract) Spec := by
  discharge_po2 [RecognizeIDContract, FormatMessageContract, Spec]

-- L2 RecognizeIDContract (success=True)

def RecognizeIDContractImpl (x : Input) : Mid :=
  { match_ := x.visitorID = x.instrumentID,
    message := if x.visitorID = x.instrumentID then "" else "Visitor and instrument IDs do not match." }

theorem RecognizeIDContractImpl_ok : RecognizeIDContract.Satisfies RecognizeIDContractImpl := by
  discharge_po3 [RecognizeIDContract, RecognizeIDContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { recognized := x.match_,
    message := if x.match_ then "" else x.message }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ RecognizeIDContractImpl) :=
  Contract.system_sound po1 po2 RecognizeIDContractImpl_ok FormatMessageContractImpl_ok
