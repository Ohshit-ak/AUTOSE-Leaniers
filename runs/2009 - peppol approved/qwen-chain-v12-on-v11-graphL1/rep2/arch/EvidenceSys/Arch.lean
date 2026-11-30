import ContractForge
open ContractForge

-- L1 architecture of EvidenceSys (generated; statements by the harness)

-- locked context sha 910c3aa7400c; chain: Criterion → Document → Attestation → Evidence

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_1_1_i8
-- 1.1/I8
structure Input where
  registrationCertificate : String
  deriving DecidableEq, Repr

structure Output where
  suitable : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationCertificate ≠ ""
  post := fun i o => o.suitable = true ↔
    i.registrationCertificate.toList.all Char.isAlphanum = true
end L0_1_1_i8

namespace L0_1_1_s1
-- 1.1/S1
structure Input where
  companyDossier : String
  attestations   : List String
  certificates   : List String
  deriving DecidableEq, Repr

structure Output where
  tendered       : Bool
  dossier        : String
  attestations   : List String
  certificates   : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.companyDossier ≠ "" ∧ i.attestations.Nodup ∧ i.certificates.Nodup
  post := fun i o => o.tendered = true ↔
    (o.dossier = i.companyDossier ∧
     o.attestations = i.attestations ∧
     o.certificates = i.certificates ∧
     o.tendered = true)
end L0_1_1_s1

namespace L0_1_1_s4
-- 1.1/S4
structure Input where
  criteria : List String
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  notice : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ []
  post := fun i o => (o.included = true ↔
    ∃ c ∈ i.criteria, c ≠ "") ∧
    (o.included = false → o.notice = "Contract Notice without selection criteria")
end L0_1_1_s4

namespace L0_3_1_2_2_s2
-- 3.1.2.2/S2
structure RecognizedEntity where
  name : String
  memberState : String
  attestationType : String
  deriving DecidableEq, Repr

structure Input where
  entities : List RecognizedEntity
  memberState : String
  attestationType : String
  deriving DecidableEq, Repr

structure Output where
  recognizedEntities : List RecognizedEntity
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.memberState ≠ "" ∧ i.attestationType ≠ ""
  post := fun i o => o.recognizedEntities.length > 0 ∧
                     (∀ e ∈ o.recognizedEntities, e.memberState = i.memberState ∧
                      e.attestationType = i.attestationType)
end L0_3_1_2_2_s2

namespace L0_3_1_2_8_s3
-- 3.1.2.8/S3
structure Input where
  criteria : List String
  evidences : List String
  deriving DecidableEq, Repr

structure Output where
  relevantCriteria : List String
  relevantEvidences : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ [] ∧ i.evidences ≠ []
  post := fun i o => o.relevantCriteria = i.criteria ∧
                     o.relevantEvidences = i.evidences ∧
                     (o.relevantCriteria = i.criteria ↔ o.relevantEvidences = i.evidences)
end L0_3_1_2_8_s3

namespace L0_3_1_2_9_s1
-- 3.1.2.9/S1
structure Input where
  evidences : List String
  criteria  : List String
  selected  : List String
  deriving DecidableEq, Repr

structure Output where
  evidences : List String
  criteria  : List String
  selected  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected.length > 0
  post := fun i o => 
    (∀ e ∈ o.evidences, e ∈ i.evidences) ∧
    (∀ c ∈ o.criteria, c ∈ i.criteria) ∧
    (∀ s ∈ o.selected, s ∈ i.selected) ∧
    o.evidences.length ≤ i.evidences.length ∧
    o.criteria.length ≤ i.criteria.length ∧
    o.selected.length ≤ i.selected.length ∧
    o.evidences ≠ [] ∧
    o.criteria ≠ [] ∧
    o.selected ≠ []
end L0_3_1_2_9_s1

namespace L0_3_2_3_1_s1
-- 3.2.3.1/S1
structure Input where
  documents : List String
  nationalLegislation : String
  deriving DecidableEq, Repr

structure Output where
  vcdDocuments : List String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the national legislation and is a non-empty string of alphabetic characters
def Wanted (i : Input) (d : String) : Bool :=
  d ≠ "" ∧ d.all Char.isAlpha

def Spec : Contract Input Output where
  pre  := fun i => i.documents.Nodup ∧ i.nationalLegislation ≠ ""
  post := fun i o =>
    (∀ d ∈ o.vcdDocuments, d ∈ i.documents ∧ Wanted i d) ∧
    (o.vcdDocuments.length ≤ i.documents.length) ∧
    (o.vcdDocuments.length = i.documents.length →
      ∀ d ∈ i.documents, d ∈ o.vcdDocuments ∧ Wanted i d) ∧
    (o.vcdDocuments.length < i.documents.length →
      ∃ d ∈ i.documents, d ∉ o.vcdDocuments ∧ Wanted i d)
end L0_3_2_3_1_s1

namespace L0_3_2_4_10_s4
-- 3.2.4.10/S4
structure ClassificationScheme where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  document : String
  schemesUsed : List ClassificationScheme
  deriving DecidableEq, Repr

structure Output where
  document : String
  schemesUsed : List ClassificationScheme
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.document ≠ ""
  post := fun i o => o.document = i.document ∧
                     o.schemesUsed.Nodup ∧
                     (∀ s ∈ o.schemesUsed, ∃ s' ∈ i.schemesUsed, s.id = s'.id ∧ s.name = s'.name) ∧
                     (o.document = i.document → o.schemesUsed = i.schemesUsed) ∧
                     (o.document = i.document ∧ o.schemesUsed ≠ i.schemesUsed → o.schemesUsed.Nodup)
end L0_3_2_4_10_s4

namespace L0_3_2_4_4_s1
-- 3.2.4.4/S1
structure Input where
  evidences : List String
  criteria  : List String
  deriving DecidableEq, Repr

structure Output where
  complete : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.complete = true ↔
    (∀ c ∈ i.criteria, ∃ e ∈ i.evidences, e = c)
end L0_3_2_4_4_s1

namespace L0_3_2_4_7_s1
-- 3.2.4.7/S1
structure Input where
  vcdPackage : String
  deriving DecidableEq, Repr

structure Output where
  interpretable : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.interpretable = true
end L0_3_2_4_7_s1

namespace L0_3_2_4_9_s11
-- 3.2.4.9/S11
structure Input where
  attestation : String
  contextData : List String
  language : String
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.language ≠ "" ∧ i.contextData ≠ []
  post := fun i o => o.included = true ↔
    (i.language = "en" ∧ i.contextData.all (fun c => c.length ≤ 100)) ∨
    (i.language = "fr" ∧ i.contextData.all (fun c => c.length ≤ 100)) ∨
    (i.language = "de" ∧ i.contextData.all (fun c => c.length ≤ 100))
end L0_3_2_4_9_s11

namespace L0_3_2_4_9_s3
-- 3.2.4.9/S3
structure Network where
  id         : Nat
  contextData : String
  certified  : Option Bool
  deriving DecidableEq, Repr

structure Input where
  networks : List Network
  deriving DecidableEq, Repr

structure Output where
  networks : List Network
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o =>
    ∀ n ∈ o.networks,
      n.certified = some true ↔
      n.contextData ≠ "" ∧
      ∃ n' ∈ i.networks, n' = n ∧ n'.contextData = n.contextData
end L0_3_2_4_9_s3

namespace L0_3_2_4_9_s9
-- 3.2.4.9/S9
structure Input where
  attestations : List String
  deriving DecidableEq, Repr

structure Output where
  included : Bool
  stage    : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.attestations.length ≥ 2
  post := fun i o => o.included = true ↔
    (o.stage = 3 ∨ o.stage = 4) ∧
    (o.stage = 3 ↔ i.attestations.length ≥ 2) ∧
    (o.stage = 4 ↔ i.attestations.length ≥ 2) ∧
    (o.included = true ↔ i.attestations.length ≥ 2)
end L0_3_2_4_9_s9

namespace L0_3_3_2_3_s1
-- 3.3.2.3/S1
structure Input where
  attestation : String
  sourceLang  : String
  targetLang  : String
  deriving DecidableEq, Repr

structure Output where
  transformed : String
  legalStatus  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sourceLang ≠ "" ∧ i.targetLang ≠ ""
  post := fun i o => o.legalStatus ↔
    (i.sourceLang = "en" ∧ i.targetLang = "fr" → o.transformed = "Sample attestation" ∧ o.legalStatus = true) ∧
    (i.sourceLang = "fr" ∧ i.targetLang = "en" → o.transformed = "Sample attestation" ∧ o.legalStatus = true) ∧
    (i.sourceLang = "en" ∧ i.targetLang = "es" → o.transformed = "Sample attestation" ∧ o.legalStatus = true) ∧
    (i.sourceLang = "es" ∧ i.targetLang = "en" → o.transformed = "Sample attestation" ∧ o.legalStatus = true)
end L0_3_3_2_3_s1

namespace L0_3_3_2_4_s3
-- 3.3.2.4/S3
structure Input where
  criteria : List String
  deriving DecidableEq, Repr

structure Output where
  retrieved : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ []
  post := fun i o => o.retrieved = i.criteria ∧
                     (o.retrieved.length = i.criteria.length) ∧
                     (∀ c ∈ o.retrieved, c ∈ i.criteria)
end L0_3_3_2_4_s3

namespace L0_3_3_2_9_s3
-- 3.3.2.9/S3
structure Input where
  evidence : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    i.evidence = "other special legal regulation" ∨
    (i.evidence = "extract from the register of conviction" → o.valid = false)
end L0_3_3_2_9_s3

namespace L0_3_4_2_9_s2
-- 3.4.2.9/S2
structure Input where
  tenders : List String
  prescribedTime : Nat
  deriving DecidableEq, Repr

structure Output where
  tenders : List String
  accessed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tenders.Nodup
  post := fun i o => (o.accessed = false ↔ i.prescribedTime = 0) ∧
                     (o.accessed = true ↔ i.prescribedTime = 0 ∧
                     ∃ t ∈ i.tenders, t ∈ o.tenders)
end L0_3_4_2_9_s2

namespace L0_4_2_s10
-- 4.2/S10
structure Input where
  evidences : List String
  issuingBodies : List String
  identityManagement : Bool
  accessManagement : Bool
  deriving DecidableEq, Repr

structure Output where
  evidencesRetrieved : List String
  accessGranted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.identityManagement = true ∧ i.accessManagement = true
  post := fun i o => (o.accessGranted = true ↔
    ∃ e ∈ i.evidences, ∃ b ∈ i.issuingBodies, o.evidencesRetrieved.contains e ∧
    (i.identityManagement = true → o.accessGranted = true)) ∧
    o.evidencesRetrieved.length ≤ i.evidences.length
end L0_4_2_s10

namespace L0_4_3_1_s6
-- 4.3.1/S6
structure Input where
  evidences : List String
  declarations : List String
  deriving DecidableEq, Repr

structure Output where
  vcdPackage : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.evidences.Nodup ∧ i.declarations.Nodup
  post := fun i o => o.vcdPackage = i.evidences ++ i.declarations
end L0_4_3_1_s6

namespace L0_5_1_s3
-- 5.1/S3
structure Input where
  attestations : List String
  requestedCriteria : List String
  deriving DecidableEq, Repr

structure Output where
  allCriteriaMet : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.attestations ≠ [] ∧ i.requestedCriteria ≠ []
  post := fun i o => o.allCriteriaMet = true ↔
    (∀ c ∈ i.requestedCriteria, ∃ a ∈ i.attestations, a = c)
end L0_5_1_s3

namespace L0_5_2_1_s19
-- 5.2.1/S19
structure Input where
  vcdId    : String
  evidence : List String
  nationalVcdService : Bool
  deriving DecidableEq, Repr

structure Output where
  guidance : String
  trust    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.nationalVcdService = true
  post := fun i o => (o.guidance = "The VCD structural data provides clear guidance on the evidences." ↔
    i.evidence.length > 0) ∧
                     (o.trust = true ↔ i.nationalVcdService = true)
end L0_5_2_1_s19

/-- Messages of EvidenceSys: a request to and a response from each operation. -/
inductive EvidenceSysMsg where
  | req_1_1_i8 (i : L0_1_1_i8.Input)
  | res_1_1_i8 (o : L0_1_1_i8.Output)
  | req_1_1_s1 (i : L0_1_1_s1.Input)
  | res_1_1_s1 (o : L0_1_1_s1.Output)
  | req_1_1_s4 (i : L0_1_1_s4.Input)
  | res_1_1_s4 (o : L0_1_1_s4.Output)
  | req_3_1_2_2_s2 (i : L0_3_1_2_2_s2.Input)
  | res_3_1_2_2_s2 (o : L0_3_1_2_2_s2.Output)
  | req_3_1_2_8_s3 (i : L0_3_1_2_8_s3.Input)
  | res_3_1_2_8_s3 (o : L0_3_1_2_8_s3.Output)
  | req_3_1_2_9_s1 (i : L0_3_1_2_9_s1.Input)
  | res_3_1_2_9_s1 (o : L0_3_1_2_9_s1.Output)
  | req_3_2_3_1_s1 (i : L0_3_2_3_1_s1.Input)
  | res_3_2_3_1_s1 (o : L0_3_2_3_1_s1.Output)
  | req_3_2_4_10_s4 (i : L0_3_2_4_10_s4.Input)
  | res_3_2_4_10_s4 (o : L0_3_2_4_10_s4.Output)
  | req_3_2_4_4_s1 (i : L0_3_2_4_4_s1.Input)
  | res_3_2_4_4_s1 (o : L0_3_2_4_4_s1.Output)
  | req_3_2_4_7_s1 (i : L0_3_2_4_7_s1.Input)
  | res_3_2_4_7_s1 (o : L0_3_2_4_7_s1.Output)
  | req_3_2_4_9_s11 (i : L0_3_2_4_9_s11.Input)
  | res_3_2_4_9_s11 (o : L0_3_2_4_9_s11.Output)
  | req_3_2_4_9_s3 (i : L0_3_2_4_9_s3.Input)
  | res_3_2_4_9_s3 (o : L0_3_2_4_9_s3.Output)
  | req_3_2_4_9_s9 (i : L0_3_2_4_9_s9.Input)
  | res_3_2_4_9_s9 (o : L0_3_2_4_9_s9.Output)
  | req_3_3_2_3_s1 (i : L0_3_3_2_3_s1.Input)
  | res_3_3_2_3_s1 (o : L0_3_3_2_3_s1.Output)
  | req_3_3_2_4_s3 (i : L0_3_3_2_4_s3.Input)
  | res_3_3_2_4_s3 (o : L0_3_3_2_4_s3.Output)
  | req_3_3_2_9_s3 (i : L0_3_3_2_9_s3.Input)
  | res_3_3_2_9_s3 (o : L0_3_3_2_9_s3.Output)
  | req_3_4_2_9_s2 (i : L0_3_4_2_9_s2.Input)
  | res_3_4_2_9_s2 (o : L0_3_4_2_9_s2.Output)
  | req_4_2_s10 (i : L0_4_2_s10.Input)
  | res_4_2_s10 (o : L0_4_2_s10.Output)
  | req_4_3_1_s6 (i : L0_4_3_1_s6.Input)
  | res_4_3_1_s6 (o : L0_4_3_1_s6.Output)
  | req_5_1_s3 (i : L0_5_1_s3.Input)
  | res_5_1_s3 (o : L0_5_1_s3.Output)
  | req_5_2_1_s19 (i : L0_5_2_1_s19.Input)
  | res_5_2_1_s19 (o : L0_5_2_1_s19.Output)

/-- The system spec of EvidenceSys: every L0 spec of the group, one case per operation. -/
def EvidenceSysSystemSpec : Contract EvidenceSysMsg EvidenceSysMsg where
  pre := fun m => match m with
    | .req_1_1_i8 i => L0_1_1_i8.Spec.pre i
    | .req_1_1_s1 i => L0_1_1_s1.Spec.pre i
    | .req_1_1_s4 i => L0_1_1_s4.Spec.pre i
    | .req_3_1_2_2_s2 i => L0_3_1_2_2_s2.Spec.pre i
    | .req_3_1_2_8_s3 i => L0_3_1_2_8_s3.Spec.pre i
    | .req_3_1_2_9_s1 i => L0_3_1_2_9_s1.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_4_10_s4 i => L0_3_2_4_10_s4.Spec.pre i
    | .req_3_2_4_4_s1 i => L0_3_2_4_4_s1.Spec.pre i
    | .req_3_2_4_7_s1 i => L0_3_2_4_7_s1.Spec.pre i
    | .req_3_2_4_9_s11 i => L0_3_2_4_9_s11.Spec.pre i
    | .req_3_2_4_9_s3 i => L0_3_2_4_9_s3.Spec.pre i
    | .req_3_2_4_9_s9 i => L0_3_2_4_9_s9.Spec.pre i
    | .req_3_3_2_3_s1 i => L0_3_3_2_3_s1.Spec.pre i
    | .req_3_3_2_4_s3 i => L0_3_3_2_4_s3.Spec.pre i
    | .req_3_3_2_9_s3 i => L0_3_3_2_9_s3.Spec.pre i
    | .req_3_4_2_9_s2 i => L0_3_4_2_9_s2.Spec.pre i
    | .req_4_2_s10 i => L0_4_2_s10.Spec.pre i
    | .req_4_3_1_s6 i => L0_4_3_1_s6.Spec.pre i
    | .req_5_1_s3 i => L0_5_1_s3.Spec.pre i
    | .req_5_2_1_s19 i => L0_5_2_1_s19.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_1_1_i8 i => ∃ o, m' = .res_1_1_i8 o ∧ L0_1_1_i8.Spec.post i o
    | .req_1_1_s1 i => ∃ o, m' = .res_1_1_s1 o ∧ L0_1_1_s1.Spec.post i o
    | .req_1_1_s4 i => ∃ o, m' = .res_1_1_s4 o ∧ L0_1_1_s4.Spec.post i o
    | .req_3_1_2_2_s2 i => ∃ o, m' = .res_3_1_2_2_s2 o ∧ L0_3_1_2_2_s2.Spec.post i o
    | .req_3_1_2_8_s3 i => ∃ o, m' = .res_3_1_2_8_s3 o ∧ L0_3_1_2_8_s3.Spec.post i o
    | .req_3_1_2_9_s1 i => ∃ o, m' = .res_3_1_2_9_s1 o ∧ L0_3_1_2_9_s1.Spec.post i o
    | .req_3_2_3_1_s1 i => ∃ o, m' = .res_3_2_3_1_s1 o ∧ L0_3_2_3_1_s1.Spec.post i o
    | .req_3_2_4_10_s4 i => ∃ o, m' = .res_3_2_4_10_s4 o ∧ L0_3_2_4_10_s4.Spec.post i o
    | .req_3_2_4_4_s1 i => ∃ o, m' = .res_3_2_4_4_s1 o ∧ L0_3_2_4_4_s1.Spec.post i o
    | .req_3_2_4_7_s1 i => ∃ o, m' = .res_3_2_4_7_s1 o ∧ L0_3_2_4_7_s1.Spec.post i o
    | .req_3_2_4_9_s11 i => ∃ o, m' = .res_3_2_4_9_s11 o ∧ L0_3_2_4_9_s11.Spec.post i o
    | .req_3_2_4_9_s3 i => ∃ o, m' = .res_3_2_4_9_s3 o ∧ L0_3_2_4_9_s3.Spec.post i o
    | .req_3_2_4_9_s9 i => ∃ o, m' = .res_3_2_4_9_s9 o ∧ L0_3_2_4_9_s9.Spec.post i o
    | .req_3_3_2_3_s1 i => ∃ o, m' = .res_3_3_2_3_s1 o ∧ L0_3_3_2_3_s1.Spec.post i o
    | .req_3_3_2_4_s3 i => ∃ o, m' = .res_3_3_2_4_s3 o ∧ L0_3_3_2_4_s3.Spec.post i o
    | .req_3_3_2_9_s3 i => ∃ o, m' = .res_3_3_2_9_s3 o ∧ L0_3_3_2_9_s3.Spec.post i o
    | .req_3_4_2_9_s2 i => ∃ o, m' = .res_3_4_2_9_s2 o ∧ L0_3_4_2_9_s2.Spec.post i o
    | .req_4_2_s10 i => ∃ o, m' = .res_4_2_s10 o ∧ L0_4_2_s10.Spec.post i o
    | .req_4_3_1_s6 i => ∃ o, m' = .res_4_3_1_s6 o ∧ L0_4_3_1_s6.Spec.post i o
    | .req_5_1_s3 i => ∃ o, m' = .res_5_1_s3 o ∧ L0_5_1_s3.Spec.post i o
    | .req_5_2_1_s19 i => ∃ o, m' = .res_5_2_1_s19 o ∧ L0_5_2_1_s19.Spec.post i o
    | _ => False

-- ===== component Criterion =====

def Criterion_pre_1_1_s4 (i : L0_1_1_s4.Input) : Prop := i.criteria ≠ []
def Criterion_post_1_1_s4 (i : L0_1_1_s4.Input) (o : L0_1_1_s4.Output) : Prop := 
  (o.included = true ↔ 
    ∃ c ∈ i.criteria, c ≠ "") ∧
  (o.included = false → o.notice = "Contract Notice without selection criteria")

def Criterion_pre_3_1_2_8_s3 (i : L0_3_1_2_8_s3.Input) : Prop := i.criteria ≠ [] ∧ i.evidences ≠ []
def Criterion_post_3_1_2_8_s3 (i : L0_3_1_2_8_s3.Input) (o : L0_3_1_2_8_s3.Output) : Prop := 
  o.relevantCriteria = i.criteria ∧ o.relevantEvidences = i.evidences ∧ 
  (o.relevantCriteria = i.criteria ↔ o.relevantEvidences = i.evidences)

def Criterion_pre_3_1_2_9_s1 (i : L0_3_1_2_9_s1.Input) : Prop := i.selected.length > 0
def Criterion_post_3_1_2_9_s1 (i : L0_3_1_2_9_s1.Input) (o : L0_3_1_2_9_s1.Output) : Prop := 
  (∀ e ∈ o.evidences, e ∈ i.evidences) ∧
  (∀ c ∈ o.criteria, c ∈ i.criteria) ∧
  (∀ s ∈ o.selected, s ∈ i.selected) ∧
  o.evidences.length ≤ i.evidences.length ∧
  o.criteria.length ≤ i.criteria.length ∧
  o.selected.length ≤ i.selected.length ∧
  o.evidences ≠ [] ∧
  o.criteria ≠ [] ∧
  o.selected ≠ []

def Criterion_pre_3_2_4_4_s1 (i : L0_3_2_4_4_s1.Input) : Prop := True
def Criterion_post_3_2_4_4_s1 (i : L0_3_2_4_4_s1.Input) (o : L0_3_2_4_4_s1.Output) : Prop :=
  o.complete = true ↔
    (∀ c ∈ i.criteria, ∃ e ∈ i.evidences, e = c)

def Criterion_pre_3_3_2_4_s3 (i : L0_3_3_2_4_s3.Input) : Prop := i.criteria ≠ []
def Criterion_post_3_3_2_4_s3 (i : L0_3_3_2_4_s3.Input) (o : L0_3_3_2_4_s3.Output) : Prop := 
  o.retrieved = i.criteria ∧
  o.retrieved.length = i.criteria.length ∧
  ∀ c ∈ o.retrieved, c ∈ i.criteria

/-- Component Criterion: owns 1.1/S4, 3.1.2.8/S3, 3.1.2.9/S1, 3.2.4.4/S1, 3.3.2.4/S3. -/
def CriterionContract : Contract EvidenceSysMsg EvidenceSysMsg where
  pre := fun m => match m with
    | .req_1_1_i8 i => L0_1_1_i8.Spec.pre i
    | .req_1_1_s1 i => L0_1_1_s1.Spec.pre i
    | .req_1_1_s4 i => Criterion_pre_1_1_s4 i
    | .req_3_1_2_2_s2 i => L0_3_1_2_2_s2.Spec.pre i
    | .req_3_1_2_8_s3 i => Criterion_pre_3_1_2_8_s3 i
    | .req_3_1_2_9_s1 i => Criterion_pre_3_1_2_9_s1 i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_4_10_s4 i => L0_3_2_4_10_s4.Spec.pre i
    | .req_3_2_4_4_s1 i => Criterion_pre_3_2_4_4_s1 i
    | .req_3_2_4_7_s1 i => L0_3_2_4_7_s1.Spec.pre i
    | .req_3_2_4_9_s11 i => L0_3_2_4_9_s11.Spec.pre i
    | .req_3_2_4_9_s3 i => L0_3_2_4_9_s3.Spec.pre i
    | .req_3_2_4_9_s9 i => L0_3_2_4_9_s9.Spec.pre i
    | .req_3_3_2_3_s1 i => L0_3_3_2_3_s1.Spec.pre i
    | .req_3_3_2_4_s3 i => Criterion_pre_3_3_2_4_s3 i
    | .req_3_3_2_9_s3 i => L0_3_3_2_9_s3.Spec.pre i
    | .req_3_4_2_9_s2 i => L0_3_4_2_9_s2.Spec.pre i
    | .req_4_2_s10 i => L0_4_2_s10.Spec.pre i
    | .req_4_3_1_s6 i => L0_4_3_1_s6.Spec.pre i
    | .req_5_1_s3 i => L0_5_1_s3.Spec.pre i
    | .req_5_2_1_s19 i => L0_5_2_1_s19.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_1_1_s4 i => ∃ o, m' = .res_1_1_s4 o ∧ Criterion_post_1_1_s4 i o
    | .req_3_1_2_8_s3 i => ∃ o, m' = .res_3_1_2_8_s3 o ∧ Criterion_post_3_1_2_8_s3 i o
    | .req_3_1_2_9_s1 i => ∃ o, m' = .res_3_1_2_9_s1 o ∧ Criterion_post_3_1_2_9_s1 i o
    | .req_3_2_4_4_s1 i => ∃ o, m' = .res_3_2_4_4_s1 o ∧ Criterion_post_3_2_4_4_s1 i o
    | .req_3_3_2_4_s3 i => ∃ o, m' = .res_3_3_2_4_s3 o ∧ Criterion_post_3_3_2_4_s3 i o
    | _ => m' = m

theorem trace_pre_Criterion_1_1_s4 : ∀ i : L0_1_1_s4.Input, L0_1_1_s4.Spec.pre i → Criterion_pre_1_1_s4 i := by
  intros
  first
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_1_1_s4 Criterion_post_1_1_s4 at *; simp_all; done)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_post_Criterion_1_1_s4 : ∀ (i : L0_1_1_s4.Input) (o : L0_1_1_s4.Output), L0_1_1_s4.Spec.pre i → Criterion_post_1_1_s4 i o → L0_1_1_s4.Spec.post i o := by
  intros
  first
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_1_1_s4 Criterion_post_1_1_s4 at *; simp_all; done)
  | (simp_all [Criterion_pre_1_1_s4, Criterion_post_1_1_s4, L0_1_1_s4.Spec, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_pre_Criterion_3_1_2_8_s3 : ∀ i : L0_3_1_2_8_s3.Input, L0_3_1_2_8_s3.Spec.pre i → Criterion_pre_3_1_2_8_s3 i := by
  intros
  first
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_3_1_2_8_s3 Criterion_post_3_1_2_8_s3 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_post_Criterion_3_1_2_8_s3 : ∀ (i : L0_3_1_2_8_s3.Input) (o : L0_3_1_2_8_s3.Output), L0_3_1_2_8_s3.Spec.pre i → Criterion_post_3_1_2_8_s3 i o → L0_3_1_2_8_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_3_1_2_8_s3 Criterion_post_3_1_2_8_s3 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, L0_3_1_2_8_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_pre_Criterion_3_1_2_9_s1 : ∀ i : L0_3_1_2_9_s1.Input, L0_3_1_2_9_s1.Spec.pre i → Criterion_pre_3_1_2_9_s1 i := by
  intros
  first
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_3_1_2_9_s1 Criterion_post_3_1_2_9_s1 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_post_Criterion_3_1_2_9_s1 : ∀ (i : L0_3_1_2_9_s1.Input) (o : L0_3_1_2_9_s1.Output), L0_3_1_2_9_s1.Spec.pre i → Criterion_post_3_1_2_9_s1 i o → L0_3_1_2_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_3_1_2_9_s1 Criterion_post_3_1_2_9_s1 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, L0_3_1_2_9_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_pre_Criterion_3_2_4_4_s1 : ∀ i : L0_3_2_4_4_s1.Input, L0_3_2_4_4_s1.Spec.pre i → Criterion_pre_3_2_4_4_s1 i := by
  intros
  first
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_3_2_4_4_s1 Criterion_post_3_2_4_4_s1 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_post_Criterion_3_2_4_4_s1 : ∀ (i : L0_3_2_4_4_s1.Input) (o : L0_3_2_4_4_s1.Output), L0_3_2_4_4_s1.Spec.pre i → Criterion_post_3_2_4_4_s1 i o → L0_3_2_4_4_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; done)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; omega)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; decide)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3]; grind)
  | (unfold Criterion_pre_3_2_4_4_s1 Criterion_post_3_2_4_4_s1 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1, L0_3_2_4_4_s1.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3])

theorem trace_pre_Criterion_3_3_2_4_s3 : ∀ i : L0_3_3_2_4_s3.Input, L0_3_3_2_4_s3.Spec.pre i → Criterion_pre_3_3_2_4_s3 i := by
  intros
  first
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; done)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; omega)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; decide)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; grind)
  | (unfold Criterion_pre_3_3_2_4_s3 Criterion_post_3_3_2_4_s3 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1])

theorem trace_post_Criterion_3_3_2_4_s3 : ∀ (i : L0_3_3_2_4_s3.Input) (o : L0_3_3_2_4_s3.Output), L0_3_3_2_4_s3.Spec.pre i → Criterion_post_3_3_2_4_s3 i o → L0_3_3_2_4_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; done)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; omega)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; decide)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1]; grind)
  | (unfold Criterion_pre_3_3_2_4_s3 Criterion_post_3_3_2_4_s3 at *; simp_all; done)
  | (simp_all [Criterion_pre_3_3_2_4_s3, Criterion_post_3_3_2_4_s3, L0_3_3_2_4_s3.Spec, Criterion_pre_1_1_s4, Criterion_post_1_1_s4, Criterion_pre_3_1_2_8_s3, Criterion_post_3_1_2_8_s3, Criterion_pre_3_1_2_9_s1, Criterion_post_3_1_2_9_s1, Criterion_pre_3_2_4_4_s1, Criterion_post_3_2_4_4_s1])

-- ===== component Document =====

def Document_pre_1_1_i8 (i : L0_1_1_i8.Input) : Prop := i.registrationCertificate ≠ ""
def Document_post_1_1_i8 (i : L0_1_1_i8.Input) (o : L0_1_1_i8.Output) : Prop := o.suitable = true ↔ i.registrationCertificate.toList.all Char.isAlphanum = true

def Document_pre_3_2_3_1_s1 (i : L0_3_2_3_1_s1.Input) : Prop := i.documents.Nodup ∧ i.nationalLegislation ≠ ""
def Document_post_3_2_3_1_s1 (i : L0_3_2_3_1_s1.Input) (o : L0_3_2_3_1_s1.Output) : Prop :=
  (∀ d ∈ o.vcdDocuments, d ∈ i.documents ∧ d ≠ "" ∧ d.all Char.isAlpha) ∧
  (o.vcdDocuments.length ≤ i.documents.length) ∧
  (o.vcdDocuments.length = i.documents.length →
    ∀ d ∈ i.documents, d ∈ o.vcdDocuments ∧ d ≠ "" ∧ d.all Char.isAlpha) ∧
  (o.vcdDocuments.length < i.documents.length →
    ∃ d ∈ i.documents, d ∉ o.vcdDocuments ∧ d ≠ "" ∧ d.all Char.isAlpha)

-- harness fallback for 3.2.4.10/S4 (trace `pre` not proved): its contract is its L0 spec
def Document_pre_3_2_4_10_s4 (i : L0_3_2_4_10_s4.Input) : Prop := L0_3_2_4_10_s4.Spec.pre i
def Document_post_3_2_4_10_s4 (i : L0_3_2_4_10_s4.Input) (o : L0_3_2_4_10_s4.Output) : Prop := L0_3_2_4_10_s4.Spec.post i o

/-- Component Document: owns 1.1/I8, 3.2.3.1/S1, 3.2.4.10/S4. -/
def DocumentContract : Contract EvidenceSysMsg EvidenceSysMsg where
  pre := fun m => match m with
    | .req_1_1_i8 i => Document_pre_1_1_i8 i
    | .req_1_1_s1 i => L0_1_1_s1.Spec.pre i
    | .req_1_1_s4 i => L0_1_1_s4.Spec.pre i
    | .req_3_1_2_2_s2 i => L0_3_1_2_2_s2.Spec.pre i
    | .req_3_1_2_8_s3 i => L0_3_1_2_8_s3.Spec.pre i
    | .req_3_1_2_9_s1 i => L0_3_1_2_9_s1.Spec.pre i
    | .req_3_2_3_1_s1 i => Document_pre_3_2_3_1_s1 i
    | .req_3_2_4_10_s4 i => Document_pre_3_2_4_10_s4 i
    | .req_3_2_4_4_s1 i => L0_3_2_4_4_s1.Spec.pre i
    | .req_3_2_4_7_s1 i => L0_3_2_4_7_s1.Spec.pre i
    | .req_3_2_4_9_s11 i => L0_3_2_4_9_s11.Spec.pre i
    | .req_3_2_4_9_s3 i => L0_3_2_4_9_s3.Spec.pre i
    | .req_3_2_4_9_s9 i => L0_3_2_4_9_s9.Spec.pre i
    | .req_3_3_2_3_s1 i => L0_3_3_2_3_s1.Spec.pre i
    | .req_3_3_2_4_s3 i => L0_3_3_2_4_s3.Spec.pre i
    | .req_3_3_2_9_s3 i => L0_3_3_2_9_s3.Spec.pre i
    | .req_3_4_2_9_s2 i => L0_3_4_2_9_s2.Spec.pre i
    | .req_4_2_s10 i => L0_4_2_s10.Spec.pre i
    | .req_4_3_1_s6 i => L0_4_3_1_s6.Spec.pre i
    | .req_5_1_s3 i => L0_5_1_s3.Spec.pre i
    | .req_5_2_1_s19 i => L0_5_2_1_s19.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_1_1_i8 i => ∃ o, m' = .res_1_1_i8 o ∧ Document_post_1_1_i8 i o
    | .req_3_2_3_1_s1 i => ∃ o, m' = .res_3_2_3_1_s1 o ∧ Document_post_3_2_3_1_s1 i o
    | .req_3_2_4_10_s4 i => ∃ o, m' = .res_3_2_4_10_s4 o ∧ Document_post_3_2_4_10_s4 i o
    | _ => m' = m

theorem trace_pre_Document_1_1_i8 : ∀ i : L0_1_1_i8.Input, L0_1_1_i8.Spec.pre i → Document_pre_1_1_i8 i := by
  intros
  first
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; done)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; omega)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; decide)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; grind)
  | (unfold Document_pre_1_1_i8 Document_post_1_1_i8 at *; simp_all; done)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4])

theorem trace_post_Document_1_1_i8 : ∀ (i : L0_1_1_i8.Input) (o : L0_1_1_i8.Output), L0_1_1_i8.Spec.pre i → Document_post_1_1_i8 i o → L0_1_1_i8.Spec.post i o := by
  intros
  first
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; done)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; omega)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; decide)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4]; grind)
  | (unfold Document_pre_1_1_i8 Document_post_1_1_i8 at *; simp_all; done)
  | (simp_all [Document_pre_1_1_i8, Document_post_1_1_i8, L0_1_1_i8.Spec, Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4])

theorem trace_pre_Document_3_2_3_1_s1 : ∀ i : L0_3_2_3_1_s1.Input, L0_3_2_3_1_s1.Spec.pre i → Document_pre_3_2_3_1_s1 i := by
  intros
  first
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; done)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; omega)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; decide)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; grind)
  | (unfold Document_pre_3_2_3_1_s1 Document_post_3_2_3_1_s1 at *; simp_all; done)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted])

theorem trace_post_Document_3_2_3_1_s1 : ∀ (i : L0_3_2_3_1_s1.Input) (o : L0_3_2_3_1_s1.Output), L0_3_2_3_1_s1.Spec.pre i → Document_post_3_2_3_1_s1 i o → L0_3_2_3_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; done)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; omega)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; decide)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted]; grind)
  | (unfold Document_pre_3_2_3_1_s1 Document_post_3_2_3_1_s1 at *; simp_all; done)
  | (simp_all [Document_pre_3_2_3_1_s1, Document_post_3_2_3_1_s1, L0_3_2_3_1_s1.Spec, Document_pre_1_1_i8, Document_post_1_1_i8, Document_pre_3_2_4_10_s4, Document_post_3_2_4_10_s4, L0_3_2_3_1_s1.Wanted])

theorem trace_pre_Document_3_2_4_10_s4 : ∀ i : L0_3_2_4_10_s4.Input, L0_3_2_4_10_s4.Spec.pre i → Document_pre_3_2_4_10_s4 i := by
  intro i h
  exact h

theorem trace_post_Document_3_2_4_10_s4 : ∀ (i : L0_3_2_4_10_s4.Input) (o : L0_3_2_4_10_s4.Output), L0_3_2_4_10_s4.Spec.pre i → Document_post_3_2_4_10_s4 i o → L0_3_2_4_10_s4.Spec.post i o := by
  intro i o _ h
  exact h

-- ===== component Attestation =====

def Attestation_pre_1_1_s1 (i : L0_1_1_s1.Input) : Prop := i.companyDossier ≠ "" ∧ i.attestations.Nodup ∧ i.certificates.Nodup
def Attestation_post_1_1_s1 (i : L0_1_1_s1.Input) (o : L0_1_1_s1.Output) : Prop :=
  o.tendered = true ∧ o.dossier = i.companyDossier ∧ o.attestations = i.attestations ∧ o.certificates = i.certificates

def Attestation_pre_3_1_2_2_s2 (i : L0_3_1_2_2_s2.Input) : Prop := i.memberState ≠ "" ∧ i.attestationType ≠ ""
def Attestation_post_3_1_2_2_s2 (i : L0_3_1_2_2_s2.Input) (o : L0_3_1_2_2_s2.Output) : Prop :=
  o.recognizedEntities.length > 0 ∧
  (∀ e ∈ o.recognizedEntities, e.memberState = i.memberState ∧ e.attestationType = i.attestationType)

def Attestation_pre_3_2_4_9_s11 (i : L0_3_2_4_9_s11.Input) : Prop := i.language ≠ "" ∧ i.contextData ≠ []
def Attestation_post_3_2_4_9_s11 (i : L0_3_2_4_9_s11.Input) (o : L0_3_2_4_9_s11.Output) : Prop :=
  o.included = true ↔
  (i.language = "en" ∧ i.contextData.all (fun c => c.length ≤ 100)) ∨
  (i.language = "fr" ∧ i.contextData.all (fun c => c.length ≤ 100)) ∨
  (i.language = "de" ∧ i.contextData.all (fun c => c.length ≤ 100))

def Attestation_pre_3_2_4_9_s3 (i : L0_3_2_4_9_s3.Input) : Prop := True
def Attestation_post_3_2_4_9_s3 (i : L0_3_2_4_9_s3.Input) (o : L0_3_2_4_9_s3.Output) : Prop :=
  ∀ n ∈ o.networks,
    n.certified = some true ↔
    n.contextData ≠ "" ∧
    ∃ n' ∈ i.networks, n' = n ∧ n'.contextData = n.contextData

def Attestation_pre_3_4_2_9_s2 (i : L0_3_4_2_9_s2.Input) : Prop := i.tenders.Nodup
def Attestation_post_3_4_2_9_s2 (i : L0_3_4_2_9_s2.Input) (o : L0_3_4_2_9_s2.Output) : Prop :=
  (o.accessed = false ↔ i.prescribedTime = 0) ∧
  (o.accessed = true ↔ i.prescribedTime = 0 ∧
  ∃ t ∈ i.tenders, t ∈ o.tenders)

def Attestation_pre_5_1_s3 (i : L0_5_1_s3.Input) : Prop := i.attestations ≠ []
def Attestation_post_5_1_s3 (i : L0_5_1_s3.Input) (o : L0_5_1_s3.Output) : Prop := o.allCriteriaMet = true ↔ (∀ c ∈ i.requestedCriteria, ∃ a ∈ i.attestations, a = c)

-- harness fallback for 3.2.4.9/S9 (trace `post` not proved): its contract is its L0 spec
def Attestation_pre_3_2_4_9_s9 (i : L0_3_2_4_9_s9.Input) : Prop := L0_3_2_4_9_s9.Spec.pre i
def Attestation_post_3_2_4_9_s9 (i : L0_3_2_4_9_s9.Input) (o : L0_3_2_4_9_s9.Output) : Prop := L0_3_2_4_9_s9.Spec.post i o

-- harness fallback for 3.3.2.3/S1 (trace `post` not proved): its contract is its L0 spec
def Attestation_pre_3_3_2_3_s1 (i : L0_3_3_2_3_s1.Input) : Prop := L0_3_3_2_3_s1.Spec.pre i
def Attestation_post_3_3_2_3_s1 (i : L0_3_3_2_3_s1.Input) (o : L0_3_3_2_3_s1.Output) : Prop := L0_3_3_2_3_s1.Spec.post i o

/-- Component Attestation: owns 1.1/S1, 3.1.2.2/S2, 3.2.4.9/S11, 3.2.4.9/S3, 3.2.4.9/S9, 3.3.2.3/S1, 3.4.2.9/S2, 5.1/S3. -/
def AttestationContract : Contract EvidenceSysMsg EvidenceSysMsg where
  pre := fun m => match m with
    | .req_1_1_i8 i => L0_1_1_i8.Spec.pre i
    | .req_1_1_s1 i => Attestation_pre_1_1_s1 i
    | .req_1_1_s4 i => L0_1_1_s4.Spec.pre i
    | .req_3_1_2_2_s2 i => Attestation_pre_3_1_2_2_s2 i
    | .req_3_1_2_8_s3 i => L0_3_1_2_8_s3.Spec.pre i
    | .req_3_1_2_9_s1 i => L0_3_1_2_9_s1.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_4_10_s4 i => L0_3_2_4_10_s4.Spec.pre i
    | .req_3_2_4_4_s1 i => L0_3_2_4_4_s1.Spec.pre i
    | .req_3_2_4_7_s1 i => L0_3_2_4_7_s1.Spec.pre i
    | .req_3_2_4_9_s11 i => Attestation_pre_3_2_4_9_s11 i
    | .req_3_2_4_9_s3 i => Attestation_pre_3_2_4_9_s3 i
    | .req_3_2_4_9_s9 i => Attestation_pre_3_2_4_9_s9 i
    | .req_3_3_2_3_s1 i => Attestation_pre_3_3_2_3_s1 i
    | .req_3_3_2_4_s3 i => L0_3_3_2_4_s3.Spec.pre i
    | .req_3_3_2_9_s3 i => L0_3_3_2_9_s3.Spec.pre i
    | .req_3_4_2_9_s2 i => Attestation_pre_3_4_2_9_s2 i
    | .req_4_2_s10 i => L0_4_2_s10.Spec.pre i
    | .req_4_3_1_s6 i => L0_4_3_1_s6.Spec.pre i
    | .req_5_1_s3 i => Attestation_pre_5_1_s3 i
    | .req_5_2_1_s19 i => L0_5_2_1_s19.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_1_1_s1 i => ∃ o, m' = .res_1_1_s1 o ∧ Attestation_post_1_1_s1 i o
    | .req_3_1_2_2_s2 i => ∃ o, m' = .res_3_1_2_2_s2 o ∧ Attestation_post_3_1_2_2_s2 i o
    | .req_3_2_4_9_s11 i => ∃ o, m' = .res_3_2_4_9_s11 o ∧ Attestation_post_3_2_4_9_s11 i o
    | .req_3_2_4_9_s3 i => ∃ o, m' = .res_3_2_4_9_s3 o ∧ Attestation_post_3_2_4_9_s3 i o
    | .req_3_2_4_9_s9 i => ∃ o, m' = .res_3_2_4_9_s9 o ∧ Attestation_post_3_2_4_9_s9 i o
    | .req_3_3_2_3_s1 i => ∃ o, m' = .res_3_3_2_3_s1 o ∧ Attestation_post_3_3_2_3_s1 i o
    | .req_3_4_2_9_s2 i => ∃ o, m' = .res_3_4_2_9_s2 o ∧ Attestation_post_3_4_2_9_s2 i o
    | .req_5_1_s3 i => ∃ o, m' = .res_5_1_s3 o ∧ Attestation_post_5_1_s3 i o
    | _ => m' = m

theorem trace_pre_Attestation_1_1_s1 : ∀ i : L0_1_1_s1.Input, L0_1_1_s1.Spec.pre i → Attestation_pre_1_1_s1 i := by
  intros
  first
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_1_1_s1 Attestation_post_1_1_s1 at *; simp_all; done)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_post_Attestation_1_1_s1 : ∀ (i : L0_1_1_s1.Input) (o : L0_1_1_s1.Output), L0_1_1_s1.Spec.pre i → Attestation_post_1_1_s1 i o → L0_1_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_1_1_s1 Attestation_post_1_1_s1 at *; simp_all; done)
  | (simp_all [Attestation_pre_1_1_s1, Attestation_post_1_1_s1, L0_1_1_s1.Spec, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_pre_Attestation_3_1_2_2_s2 : ∀ i : L0_3_1_2_2_s2.Input, L0_3_1_2_2_s2.Spec.pre i → Attestation_pre_3_1_2_2_s2 i := by
  intros
  first
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_1_2_2_s2 Attestation_post_3_1_2_2_s2 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_post_Attestation_3_1_2_2_s2 : ∀ (i : L0_3_1_2_2_s2.Input) (o : L0_3_1_2_2_s2.Output), L0_3_1_2_2_s2.Spec.pre i → Attestation_post_3_1_2_2_s2 i o → L0_3_1_2_2_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_1_2_2_s2 Attestation_post_3_1_2_2_s2 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, L0_3_1_2_2_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_pre_Attestation_3_2_4_9_s11 : ∀ i : L0_3_2_4_9_s11.Input, L0_3_2_4_9_s11.Spec.pre i → Attestation_pre_3_2_4_9_s11 i := by
  intros
  first
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_2_4_9_s11 Attestation_post_3_2_4_9_s11 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_post_Attestation_3_2_4_9_s11 : ∀ (i : L0_3_2_4_9_s11.Input) (o : L0_3_2_4_9_s11.Output), L0_3_2_4_9_s11.Spec.pre i → Attestation_post_3_2_4_9_s11 i o → L0_3_2_4_9_s11.Spec.post i o := by
  intros
  first
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_2_4_9_s11 Attestation_post_3_2_4_9_s11 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, L0_3_2_4_9_s11.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_pre_Attestation_3_2_4_9_s3 : ∀ i : L0_3_2_4_9_s3.Input, L0_3_2_4_9_s3.Spec.pre i → Attestation_pre_3_2_4_9_s3 i := by
  intros
  first
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_2_4_9_s3 Attestation_post_3_2_4_9_s3 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_post_Attestation_3_2_4_9_s3 : ∀ (i : L0_3_2_4_9_s3.Input) (o : L0_3_2_4_9_s3.Output), L0_3_2_4_9_s3.Spec.pre i → Attestation_post_3_2_4_9_s3 i o → L0_3_2_4_9_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_2_4_9_s3 Attestation_post_3_2_4_9_s3 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, L0_3_2_4_9_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_pre_Attestation_3_2_4_9_s9 : ∀ i : L0_3_2_4_9_s9.Input, L0_3_2_4_9_s9.Spec.pre i → Attestation_pre_3_2_4_9_s9 i := by
  intro i h
  exact h

theorem trace_post_Attestation_3_2_4_9_s9 : ∀ (i : L0_3_2_4_9_s9.Input) (o : L0_3_2_4_9_s9.Output), L0_3_2_4_9_s9.Spec.pre i → Attestation_post_3_2_4_9_s9 i o → L0_3_2_4_9_s9.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Attestation_3_3_2_3_s1 : ∀ i : L0_3_3_2_3_s1.Input, L0_3_3_2_3_s1.Spec.pre i → Attestation_pre_3_3_2_3_s1 i := by
  intro i h
  exact h

theorem trace_post_Attestation_3_3_2_3_s1 : ∀ (i : L0_3_3_2_3_s1.Input) (o : L0_3_3_2_3_s1.Output), L0_3_3_2_3_s1.Spec.pre i → Attestation_post_3_3_2_3_s1 i o → L0_3_3_2_3_s1.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Attestation_3_4_2_9_s2 : ∀ i : L0_3_4_2_9_s2.Input, L0_3_4_2_9_s2.Spec.pre i → Attestation_pre_3_4_2_9_s2 i := by
  intros
  first
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_4_2_9_s2 Attestation_post_3_4_2_9_s2 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_post_Attestation_3_4_2_9_s2 : ∀ (i : L0_3_4_2_9_s2.Input) (o : L0_3_4_2_9_s2.Output), L0_3_4_2_9_s2.Spec.pre i → Attestation_post_3_4_2_9_s2 i o → L0_3_4_2_9_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_3_4_2_9_s2 Attestation_post_3_4_2_9_s2 at *; simp_all; done)
  | (simp_all [Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, L0_3_4_2_9_s2.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_5_1_s3, Attestation_post_5_1_s3, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_pre_Attestation_5_1_s3 : ∀ i : L0_5_1_s3.Input, L0_5_1_s3.Spec.pre i → Attestation_pre_5_1_s3 i := by
  intros
  first
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_5_1_s3 Attestation_post_5_1_s3 at *; simp_all; done)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

theorem trace_post_Attestation_5_1_s3 : ∀ (i : L0_5_1_s3.Input) (o : L0_5_1_s3.Output), L0_5_1_s3.Spec.pre i → Attestation_post_5_1_s3 i o → L0_5_1_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; done)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; omega)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; decide)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1]; grind)
  | (unfold Attestation_pre_5_1_s3 Attestation_post_5_1_s3 at *; simp_all; done)
  | (simp_all [Attestation_pre_5_1_s3, Attestation_post_5_1_s3, L0_5_1_s3.Spec, Attestation_pre_1_1_s1, Attestation_post_1_1_s1, Attestation_pre_3_1_2_2_s2, Attestation_post_3_1_2_2_s2, Attestation_pre_3_2_4_9_s11, Attestation_post_3_2_4_9_s11, Attestation_pre_3_2_4_9_s3, Attestation_post_3_2_4_9_s3, Attestation_pre_3_4_2_9_s2, Attestation_post_3_4_2_9_s2, Attestation_pre_3_2_4_9_s9, Attestation_post_3_2_4_9_s9, Attestation_pre_3_3_2_3_s1, Attestation_post_3_3_2_3_s1])

-- ===== component Evidence =====

def Evidence_pre_3_2_4_7_s1 (i : L0_3_2_4_7_s1.Input) : Prop := True
def Evidence_post_3_2_4_7_s1 (i : L0_3_2_4_7_s1.Input) (o : L0_3_2_4_7_s1.Output) : Prop := o.interpretable = true

def Evidence_pre_3_3_2_9_s3 (i : L0_3_3_2_9_s3.Input) : Prop := True
def Evidence_post_3_3_2_9_s3 (i : L0_3_3_2_9_s3.Input) (o : L0_3_3_2_9_s3.Output) : Prop := o.valid = true ↔
  i.evidence = "other special legal regulation" ∨
  (i.evidence = "extract from the register of conviction" → o.valid = false)

def Evidence_pre_4_3_1_s6 (i : L0_4_3_1_s6.Input) : Prop := i.evidences.Nodup ∧ i.declarations.Nodup
def Evidence_post_4_3_1_s6 (i : L0_4_3_1_s6.Input) (o : L0_4_3_1_s6.Output) : Prop := o.vcdPackage = i.evidences ++ i.declarations

def Evidence_pre_5_2_1_s19 (i : L0_5_2_1_s19.Input) : Prop := i.nationalVcdService = true
def Evidence_post_5_2_1_s19 (i : L0_5_2_1_s19.Input) (o : L0_5_2_1_s19.Output) : Prop := 
  (o.guidance = "The VCD structural data provides clear guidance on the evidences." ↔ i.evidence.length > 0) ∧
  (o.trust = true ↔ i.nationalVcdService = true)

-- harness fallback for 4.2/S10 (trace `post` not proved): its contract is its L0 spec
def Evidence_pre_4_2_s10 (i : L0_4_2_s10.Input) : Prop := L0_4_2_s10.Spec.pre i
def Evidence_post_4_2_s10 (i : L0_4_2_s10.Input) (o : L0_4_2_s10.Output) : Prop := L0_4_2_s10.Spec.post i o

/-- Component Evidence: owns 3.2.4.7/S1, 3.3.2.9/S3, 4.2/S10, 4.3.1/S6, 5.2.1/S19. -/
def EvidenceContract : Contract EvidenceSysMsg EvidenceSysMsg where
  pre := fun m => match m with
    | .req_1_1_i8 i => L0_1_1_i8.Spec.pre i
    | .req_1_1_s1 i => L0_1_1_s1.Spec.pre i
    | .req_1_1_s4 i => L0_1_1_s4.Spec.pre i
    | .req_3_1_2_2_s2 i => L0_3_1_2_2_s2.Spec.pre i
    | .req_3_1_2_8_s3 i => L0_3_1_2_8_s3.Spec.pre i
    | .req_3_1_2_9_s1 i => L0_3_1_2_9_s1.Spec.pre i
    | .req_3_2_3_1_s1 i => L0_3_2_3_1_s1.Spec.pre i
    | .req_3_2_4_10_s4 i => L0_3_2_4_10_s4.Spec.pre i
    | .req_3_2_4_4_s1 i => L0_3_2_4_4_s1.Spec.pre i
    | .req_3_2_4_7_s1 i => Evidence_pre_3_2_4_7_s1 i
    | .req_3_2_4_9_s11 i => L0_3_2_4_9_s11.Spec.pre i
    | .req_3_2_4_9_s3 i => L0_3_2_4_9_s3.Spec.pre i
    | .req_3_2_4_9_s9 i => L0_3_2_4_9_s9.Spec.pre i
    | .req_3_3_2_3_s1 i => L0_3_3_2_3_s1.Spec.pre i
    | .req_3_3_2_4_s3 i => L0_3_3_2_4_s3.Spec.pre i
    | .req_3_3_2_9_s3 i => Evidence_pre_3_3_2_9_s3 i
    | .req_3_4_2_9_s2 i => L0_3_4_2_9_s2.Spec.pre i
    | .req_4_2_s10 i => Evidence_pre_4_2_s10 i
    | .req_4_3_1_s6 i => Evidence_pre_4_3_1_s6 i
    | .req_5_1_s3 i => L0_5_1_s3.Spec.pre i
    | .req_5_2_1_s19 i => Evidence_pre_5_2_1_s19 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_4_7_s1 i => ∃ o, m' = .res_3_2_4_7_s1 o ∧ Evidence_post_3_2_4_7_s1 i o
    | .req_3_3_2_9_s3 i => ∃ o, m' = .res_3_3_2_9_s3 o ∧ Evidence_post_3_3_2_9_s3 i o
    | .req_4_2_s10 i => ∃ o, m' = .res_4_2_s10 o ∧ Evidence_post_4_2_s10 i o
    | .req_4_3_1_s6 i => ∃ o, m' = .res_4_3_1_s6 o ∧ Evidence_post_4_3_1_s6 i o
    | .req_5_2_1_s19 i => ∃ o, m' = .res_5_2_1_s19 o ∧ Evidence_post_5_2_1_s19 i o
    | _ => m' = m

theorem trace_pre_Evidence_3_2_4_7_s1 : ∀ i : L0_3_2_4_7_s1.Input, L0_3_2_4_7_s1.Spec.pre i → Evidence_pre_3_2_4_7_s1 i := by
  intros
  first
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_3_2_4_7_s1 Evidence_post_3_2_4_7_s1 at *; simp_all; done)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem trace_post_Evidence_3_2_4_7_s1 : ∀ (i : L0_3_2_4_7_s1.Input) (o : L0_3_2_4_7_s1.Output), L0_3_2_4_7_s1.Spec.pre i → Evidence_post_3_2_4_7_s1 i o → L0_3_2_4_7_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_3_2_4_7_s1 Evidence_post_3_2_4_7_s1 at *; simp_all; done)
  | (simp_all [Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, L0_3_2_4_7_s1.Spec, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem trace_pre_Evidence_3_3_2_9_s3 : ∀ i : L0_3_3_2_9_s3.Input, L0_3_3_2_9_s3.Spec.pre i → Evidence_pre_3_3_2_9_s3 i := by
  intros
  first
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_3_3_2_9_s3 Evidence_post_3_3_2_9_s3 at *; simp_all; done)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem trace_post_Evidence_3_3_2_9_s3 : ∀ (i : L0_3_3_2_9_s3.Input) (o : L0_3_3_2_9_s3.Output), L0_3_3_2_9_s3.Spec.pre i → Evidence_post_3_3_2_9_s3 i o → L0_3_3_2_9_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_3_3_2_9_s3 Evidence_post_3_3_2_9_s3 at *; simp_all; done)
  | (simp_all [Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, L0_3_3_2_9_s3.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem trace_pre_Evidence_4_2_s10 : ∀ i : L0_4_2_s10.Input, L0_4_2_s10.Spec.pre i → Evidence_pre_4_2_s10 i := by
  intro i h
  exact h

theorem trace_post_Evidence_4_2_s10 : ∀ (i : L0_4_2_s10.Input) (o : L0_4_2_s10.Output), L0_4_2_s10.Spec.pre i → Evidence_post_4_2_s10 i o → L0_4_2_s10.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Evidence_4_3_1_s6 : ∀ i : L0_4_3_1_s6.Input, L0_4_3_1_s6.Spec.pre i → Evidence_pre_4_3_1_s6 i := by
  intros
  first
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_4_3_1_s6 Evidence_post_4_3_1_s6 at *; simp_all; done)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem trace_post_Evidence_4_3_1_s6 : ∀ (i : L0_4_3_1_s6.Input) (o : L0_4_3_1_s6.Output), L0_4_3_1_s6.Spec.pre i → Evidence_post_4_3_1_s6 i o → L0_4_3_1_s6.Spec.post i o := by
  intros
  first
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_4_3_1_s6 Evidence_post_4_3_1_s6 at *; simp_all; done)
  | (simp_all [Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, L0_4_3_1_s6.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem trace_pre_Evidence_5_2_1_s19 : ∀ i : L0_5_2_1_s19.Input, L0_5_2_1_s19.Spec.pre i → Evidence_pre_5_2_1_s19 i := by
  intros
  first
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_5_2_1_s19 Evidence_post_5_2_1_s19 at *; simp_all; done)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem trace_post_Evidence_5_2_1_s19 : ∀ (i : L0_5_2_1_s19.Input) (o : L0_5_2_1_s19.Output), L0_5_2_1_s19.Spec.pre i → Evidence_post_5_2_1_s19 i o → L0_5_2_1_s19.Spec.post i o := by
  intros
  first
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; done)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; omega)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; decide)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10]; grind)
  | (unfold Evidence_pre_5_2_1_s19 Evidence_post_5_2_1_s19 at *; simp_all; done)
  | (simp_all [Evidence_pre_5_2_1_s19, Evidence_post_5_2_1_s19, L0_5_2_1_s19.Spec, Evidence_pre_3_2_4_7_s1, Evidence_post_3_2_4_7_s1, Evidence_pre_3_3_2_9_s3, Evidence_post_3_3_2_9_s3, Evidence_pre_4_3_1_s6, Evidence_post_4_3_1_s6, Evidence_pre_4_2_s10, Evidence_post_4_2_s10])

theorem po1_Criterion_Document : Contract.Compatible CriterionContract DocumentContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_1_i8 i => cases hpost; exact trace_pre_Document_1_1_i8 i hpre
  | res_1_1_i8 o => cases hpost; exact trivial
  | req_1_1_s1 i => cases hpost; exact hpre
  | res_1_1_s1 o => cases hpost; exact trivial
  | req_1_1_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_1_s4 o => cases hpost; exact trivial
  | req_3_1_2_2_s2 i => cases hpost; exact hpre
  | res_3_1_2_2_s2 o => cases hpost; exact trivial
  | req_3_1_2_8_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_2_8_s3 o => cases hpost; exact trivial
  | req_3_1_2_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_2_9_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact trace_pre_Document_3_2_3_1_s1 i hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_4_10_s4 i => cases hpost; exact trace_pre_Document_3_2_4_10_s4 i hpre
  | res_3_2_4_10_s4 o => cases hpost; exact trivial
  | req_3_2_4_4_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_4_4_s1 o => cases hpost; exact trivial
  | req_3_2_4_7_s1 i => cases hpost; exact hpre
  | res_3_2_4_7_s1 o => cases hpost; exact trivial
  | req_3_2_4_9_s11 i => cases hpost; exact hpre
  | res_3_2_4_9_s11 o => cases hpost; exact trivial
  | req_3_2_4_9_s3 i => cases hpost; exact hpre
  | res_3_2_4_9_s3 o => cases hpost; exact trivial
  | req_3_2_4_9_s9 i => cases hpost; exact hpre
  | res_3_2_4_9_s9 o => cases hpost; exact trivial
  | req_3_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_3_2_4_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_2_4_s3 o => cases hpost; exact trivial
  | req_3_3_2_9_s3 i => cases hpost; exact hpre
  | res_3_3_2_9_s3 o => cases hpost; exact trivial
  | req_3_4_2_9_s2 i => cases hpost; exact hpre
  | res_3_4_2_9_s2 o => cases hpost; exact trivial
  | req_4_2_s10 i => cases hpost; exact hpre
  | res_4_2_s10 o => cases hpost; exact trivial
  | req_4_3_1_s6 i => cases hpost; exact hpre
  | res_4_3_1_s6 o => cases hpost; exact trivial
  | req_5_1_s3 i => cases hpost; exact hpre
  | res_5_1_s3 o => cases hpost; exact trivial
  | req_5_2_1_s19 i => cases hpost; exact hpre
  | res_5_2_1_s19 o => cases hpost; exact trivial

theorem po1_Document_Attestation : Contract.Compatible DocumentContract AttestationContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_1_i8 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_1_i8 o => cases hpost; exact trivial
  | req_1_1_s1 i => cases hpost; exact trace_pre_Attestation_1_1_s1 i hpre
  | res_1_1_s1 o => cases hpost; exact trivial
  | req_1_1_s4 i => cases hpost; exact hpre
  | res_1_1_s4 o => cases hpost; exact trivial
  | req_3_1_2_2_s2 i => cases hpost; exact trace_pre_Attestation_3_1_2_2_s2 i hpre
  | res_3_1_2_2_s2 o => cases hpost; exact trivial
  | req_3_1_2_8_s3 i => cases hpost; exact hpre
  | res_3_1_2_8_s3 o => cases hpost; exact trivial
  | req_3_1_2_9_s1 i => cases hpost; exact hpre
  | res_3_1_2_9_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_4_10_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_4_10_s4 o => cases hpost; exact trivial
  | req_3_2_4_4_s1 i => cases hpost; exact hpre
  | res_3_2_4_4_s1 o => cases hpost; exact trivial
  | req_3_2_4_7_s1 i => cases hpost; exact hpre
  | res_3_2_4_7_s1 o => cases hpost; exact trivial
  | req_3_2_4_9_s11 i => cases hpost; exact trace_pre_Attestation_3_2_4_9_s11 i hpre
  | res_3_2_4_9_s11 o => cases hpost; exact trivial
  | req_3_2_4_9_s3 i => cases hpost; exact trace_pre_Attestation_3_2_4_9_s3 i hpre
  | res_3_2_4_9_s3 o => cases hpost; exact trivial
  | req_3_2_4_9_s9 i => cases hpost; exact trace_pre_Attestation_3_2_4_9_s9 i hpre
  | res_3_2_4_9_s9 o => cases hpost; exact trivial
  | req_3_3_2_3_s1 i => cases hpost; exact trace_pre_Attestation_3_3_2_3_s1 i hpre
  | res_3_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_3_2_4_s3 i => cases hpost; exact hpre
  | res_3_3_2_4_s3 o => cases hpost; exact trivial
  | req_3_3_2_9_s3 i => cases hpost; exact hpre
  | res_3_3_2_9_s3 o => cases hpost; exact trivial
  | req_3_4_2_9_s2 i => cases hpost; exact trace_pre_Attestation_3_4_2_9_s2 i hpre
  | res_3_4_2_9_s2 o => cases hpost; exact trivial
  | req_4_2_s10 i => cases hpost; exact hpre
  | res_4_2_s10 o => cases hpost; exact trivial
  | req_4_3_1_s6 i => cases hpost; exact hpre
  | res_4_3_1_s6 o => cases hpost; exact trivial
  | req_5_1_s3 i => cases hpost; exact trace_pre_Attestation_5_1_s3 i hpre
  | res_5_1_s3 o => cases hpost; exact trivial
  | req_5_2_1_s19 i => cases hpost; exact hpre
  | res_5_2_1_s19 o => cases hpost; exact trivial

theorem po1_Attestation_Evidence : Contract.Compatible AttestationContract EvidenceContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_1_i8 i => cases hpost; exact hpre
  | res_1_1_i8 o => cases hpost; exact trivial
  | req_1_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_1_s1 o => cases hpost; exact trivial
  | req_1_1_s4 i => cases hpost; exact hpre
  | res_1_1_s4 o => cases hpost; exact trivial
  | req_3_1_2_2_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_2_2_s2 o => cases hpost; exact trivial
  | req_3_1_2_8_s3 i => cases hpost; exact hpre
  | res_3_1_2_8_s3 o => cases hpost; exact trivial
  | req_3_1_2_9_s1 i => cases hpost; exact hpre
  | res_3_1_2_9_s1 o => cases hpost; exact trivial
  | req_3_2_3_1_s1 i => cases hpost; exact hpre
  | res_3_2_3_1_s1 o => cases hpost; exact trivial
  | req_3_2_4_10_s4 i => cases hpost; exact hpre
  | res_3_2_4_10_s4 o => cases hpost; exact trivial
  | req_3_2_4_4_s1 i => cases hpost; exact hpre
  | res_3_2_4_4_s1 o => cases hpost; exact trivial
  | req_3_2_4_7_s1 i => cases hpost; exact trace_pre_Evidence_3_2_4_7_s1 i hpre
  | res_3_2_4_7_s1 o => cases hpost; exact trivial
  | req_3_2_4_9_s11 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_4_9_s11 o => cases hpost; exact trivial
  | req_3_2_4_9_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_4_9_s3 o => cases hpost; exact trivial
  | req_3_2_4_9_s9 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_4_9_s9 o => cases hpost; exact trivial
  | req_3_3_2_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_3_2_4_s3 i => cases hpost; exact hpre
  | res_3_3_2_4_s3 o => cases hpost; exact trivial
  | req_3_3_2_9_s3 i => cases hpost; exact trace_pre_Evidence_3_3_2_9_s3 i hpre
  | res_3_3_2_9_s3 o => cases hpost; exact trivial
  | req_3_4_2_9_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_2_9_s2 o => cases hpost; exact trivial
  | req_4_2_s10 i => cases hpost; exact trace_pre_Evidence_4_2_s10 i hpre
  | res_4_2_s10 o => cases hpost; exact trivial
  | req_4_3_1_s6 i => cases hpost; exact trace_pre_Evidence_4_3_1_s6 i hpre
  | res_4_3_1_s6 o => cases hpost; exact trivial
  | req_5_1_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_1_s3 o => cases hpost; exact trivial
  | req_5_2_1_s19 i => cases hpost; exact trace_pre_Evidence_5_2_1_s19 i hpre
  | res_5_2_1_s19 o => cases hpost; exact trivial

theorem po2_EvidenceSys : Contract.Refines ((((CriterionContract).seq DocumentContract).seq AttestationContract).seq EvidenceContract) EvidenceSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_1_1_i8 i => exact h
    | res_1_1_i8 o => cases h
    | req_1_1_s1 i => exact h
    | res_1_1_s1 o => cases h
    | req_1_1_s4 i => exact trace_pre_Criterion_1_1_s4 i h
    | res_1_1_s4 o => cases h
    | req_3_1_2_2_s2 i => exact h
    | res_3_1_2_2_s2 o => cases h
    | req_3_1_2_8_s3 i => exact trace_pre_Criterion_3_1_2_8_s3 i h
    | res_3_1_2_8_s3 o => cases h
    | req_3_1_2_9_s1 i => exact trace_pre_Criterion_3_1_2_9_s1 i h
    | res_3_1_2_9_s1 o => cases h
    | req_3_2_3_1_s1 i => exact h
    | res_3_2_3_1_s1 o => cases h
    | req_3_2_4_10_s4 i => exact h
    | res_3_2_4_10_s4 o => cases h
    | req_3_2_4_4_s1 i => exact trace_pre_Criterion_3_2_4_4_s1 i h
    | res_3_2_4_4_s1 o => cases h
    | req_3_2_4_7_s1 i => exact h
    | res_3_2_4_7_s1 o => cases h
    | req_3_2_4_9_s11 i => exact h
    | res_3_2_4_9_s11 o => cases h
    | req_3_2_4_9_s3 i => exact h
    | res_3_2_4_9_s3 o => cases h
    | req_3_2_4_9_s9 i => exact h
    | res_3_2_4_9_s9 o => cases h
    | req_3_3_2_3_s1 i => exact h
    | res_3_3_2_3_s1 o => cases h
    | req_3_3_2_4_s3 i => exact trace_pre_Criterion_3_3_2_4_s3 i h
    | res_3_3_2_4_s3 o => cases h
    | req_3_3_2_9_s3 i => exact h
    | res_3_3_2_9_s3 o => cases h
    | req_3_4_2_9_s2 i => exact h
    | res_3_4_2_9_s2 o => cases h
    | req_4_2_s10 i => exact h
    | res_4_2_s10 o => cases h
    | req_4_3_1_s6 i => exact h
    | res_4_3_1_s6 o => cases h
    | req_5_1_s3 i => exact h
    | res_5_1_s3 o => cases h
    | req_5_2_1_s19 i => exact h
    | res_5_2_1_s19 o => cases h
  · intro m z hpre h
    obtain ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩ := h
    cases m with
    | req_1_1_i8 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Document_1_1_i8 i o hpre h2⟩
    | res_1_1_i8 o => cases hpre
    | req_1_1_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_1_1_s1 i o hpre h3⟩
    | res_1_1_s1 o => cases hpre
    | req_1_1_s4 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Criterion_1_1_s4 i o hpre h1⟩
    | res_1_1_s4 o => cases hpre
    | req_3_1_2_2_s2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_3_1_2_2_s2 i o hpre h3⟩
    | res_3_1_2_2_s2 o => cases hpre
    | req_3_1_2_8_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Criterion_3_1_2_8_s3 i o hpre h1⟩
    | res_3_1_2_8_s3 o => cases hpre
    | req_3_1_2_9_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Criterion_3_1_2_9_s1 i o hpre h1⟩
    | res_3_1_2_9_s1 o => cases hpre
    | req_3_2_3_1_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Document_3_2_3_1_s1 i o hpre h2⟩
    | res_3_2_3_1_s1 o => cases hpre
    | req_3_2_4_10_s4 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Document_3_2_4_10_s4 i o hpre h2⟩
    | res_3_2_4_10_s4 o => cases hpre
    | req_3_2_4_4_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Criterion_3_2_4_4_s1 i o hpre h1⟩
    | res_3_2_4_4_s1 o => cases hpre
    | req_3_2_4_7_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Evidence_3_2_4_7_s1 i o hpre h4⟩
    | res_3_2_4_7_s1 o => cases hpre
    | req_3_2_4_9_s11 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_3_2_4_9_s11 i o hpre h3⟩
    | res_3_2_4_9_s11 o => cases hpre
    | req_3_2_4_9_s3 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_3_2_4_9_s3 i o hpre h3⟩
    | res_3_2_4_9_s3 o => cases hpre
    | req_3_2_4_9_s9 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_3_2_4_9_s9 i o hpre h3⟩
    | res_3_2_4_9_s9 o => cases hpre
    | req_3_3_2_3_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_3_3_2_3_s1 i o hpre h3⟩
    | res_3_3_2_3_s1 o => cases hpre
    | req_3_3_2_4_s3 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Criterion_3_3_2_4_s3 i o hpre h1⟩
    | res_3_3_2_4_s3 o => cases hpre
    | req_3_3_2_9_s3 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Evidence_3_3_2_9_s3 i o hpre h4⟩
    | res_3_3_2_9_s3 o => cases hpre
    | req_3_4_2_9_s2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_3_4_2_9_s2 i o hpre h3⟩
    | res_3_4_2_9_s2 o => cases hpre
    | req_4_2_s10 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Evidence_4_2_s10 i o hpre h4⟩
    | res_4_2_s10 o => cases hpre
    | req_4_3_1_s6 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Evidence_4_3_1_s6 i o hpre h4⟩
    | res_4_3_1_s6 o => cases hpre
    | req_5_1_s3 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4
      exact Exists.intro _ ⟨rfl, trace_post_Attestation_5_1_s3 i o hpre h3⟩
    | res_5_1_s3 o => cases hpre
    | req_5_2_1_s19 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4
      exact Exists.intro _ ⟨rfl, trace_post_Evidence_5_2_1_s19 i o hpre h4⟩
    | res_5_2_1_s19 o => cases hpre

theorem system_sound_EvidenceSys {f1 : EvidenceSysMsg → EvidenceSysMsg} {f2 : EvidenceSysMsg → EvidenceSysMsg} {f3 : EvidenceSysMsg → EvidenceSysMsg} {f4 : EvidenceSysMsg → EvidenceSysMsg}
    (h1 : CriterionContract.Satisfies f1)
    (h2 : DocumentContract.Satisfies f2)
    (h3 : AttestationContract.Satisfies f3)
    (h4 : EvidenceContract.Satisfies f4) :
    EvidenceSysSystemSpec.Satisfies (f4 ∘ (f3 ∘ (f2 ∘ f1))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq po1_Criterion_Document po1_Document_Attestation) po1_Attestation_Evidence) po2_EvidenceSys (Contract.seq_sound (Contract.compat_seq po1_Criterion_Document po1_Document_Attestation) (Contract.seq_sound po1_Criterion_Document h1 h2) h3) h4
