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
  deriving DecidableEq, Repr

def RecognizeMatchContract : Contract Input Mid where
  pre  := fun i => i.visitorID ≠ 0 ∧ i.instrumentID ≠ 0
  post := fun i m => m.match_ = (i.visitorID = i.instrumentID)

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.match_ = true → o.recognized = true) ∧
                     (m.match_ = false → o.recognized = false ∧ o.message = "Visitor and instrument IDs do not match.")

theorem po1 : Contract.Compatible RecognizeMatchContract FormatMessageContract := by
  discharge_po1 [RecognizeMatchContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (RecognizeMatchContract.seq FormatMessageContract) Spec := by
  discharge_po2 [RecognizeMatchContract, FormatMessageContract, Spec]

-- L2 RecognizeMatchContract (success=True)

def RecognizeMatchContractImpl (x : Input) : Mid :=
  { match_ := x.visitorID = x.instrumentID }

theorem RecognizeMatchContractImpl_ok : RecognizeMatchContract.Satisfies RecognizeMatchContractImpl := by
  discharge_po3 [RecognizeMatchContract, RecognizeMatchContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { recognized := if x.match_ = true then true else if x.match_ = false then false else false,
    message := if x.match_ = false then "Visitor and instrument IDs do not match." else "" }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ RecognizeMatchContractImpl) :=
  Contract.system_sound po1 po2 RecognizeMatchContractImpl_ok FormatMessageContractImpl_ok
