import ContractForge
open ContractForge

-- L1 architecture of SpecimanSys (generated; statements by the harness)

-- locked context sha d9d7ac78019d; chain: Object → Speciman → Countermeasure → Status → Activity → Case

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_1_s5
-- 1/S5
structure Object where
  id    : Nat
  name  : String
  data  : String
  deriving DecidableEq, Repr

structure Input where
  objects : List Object
  deriving DecidableEq, Repr

structure Output where
  objects : List Object
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.objects.length = i.objects.length + 1 ∧
                     ∃ obj ∈ o.objects, obj.id = o.objects.length - 1 ∧
                     obj.name ≠ "" ∧ obj.data ≠ ""
end L0_1_s5

namespace L0_2_2_2_4_s1
-- 2.2.2.4/S1
structure CaseDefinition where
  criteria : String
  deriving DecidableEq, Repr

structure HealthEvent where
  caseDefinitions : List CaseDefinition
  deriving DecidableEq, Repr

structure Input where
  caseDefinitions : List CaseDefinition
  deriving DecidableEq, Repr

structure Output where
  caseDefinitions : List CaseDefinition
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.caseDefinitions.Nodup
  post := fun i o => o.caseDefinitions = i.caseDefinitions ∧
                     o.caseDefinitions.Nodup ∧
                     (∀ cd ∈ o.caseDefinitions, cd ∈ i.caseDefinitions)
end L0_2_2_2_4_s1

namespace L0_2_2_4_2a_s1
-- 2.2.4.2a/S1
structure Input where
  caseId         : String
  jurisdiction   : String
  suspectedAgent : String
  diagnosis      : String
  healthStatus   : String
  caseStatus     : String
  investigationDates : List String
  clinicalHistory : String
  symptomOnset   : String
  epidemiologicalLinks : List String
  priority       : String
  deriving DecidableEq, Repr

structure Output where
  caseId         : String
  jurisdiction   : String
  suspectedAgent : String
  diagnosis      : String
  healthStatus   : String
  caseStatus     : String
  investigationDates : List String
  clinicalHistory : String
  symptomOnset   : String
  epidemiologicalLinks : List String
  priority       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    i.caseId ≠ "" ∧
    i.suspectedAgent ≠ "" ∧
    i.diagnosis ≠ "" ∧
    i.healthStatus ≠ "" ∧
    i.caseStatus ≠ "" ∧
    i.investigationDates.Nodup ∧
    i.investigationDates.all (fun d => d ≠ "") ∧
    i.clinicalHistory ≠ "" ∧
    i.symptomOnset ≠ "" ∧
    i.epidemiologicalLinks.Nodup ∧
    i.epidemiologicalLinks.all (fun l => l ≠ "") ∧
    i.priority ≠ ""
  post := fun i o => 
    o.caseId = i.caseId ∧
    o.jurisdiction = i.jurisdiction ∧
    o.suspectedAgent = i.suspectedAgent ∧
    o.diagnosis = i.diagnosis ∧
    o.healthStatus = i.healthStatus ∧
    o.caseStatus = i.caseStatus ∧
    o.investigationDates = i.investigationDates ∧
    o.clinicalHistory = i.clinicalHistory ∧
    o.symptomOnset = i.symptomOnset ∧
    o.epidemiologicalLinks = i.epidemiologicalLinks ∧
    o.priority = i.priority ∧
    ¬ (∃ a ∈ i.investigationDates, a = "") ∧
    ¬ (∃ a ∈ i.epidemiologicalLinks, a = "") ∧
    o.caseId = i.caseId ∧
    o.jurisdiction = i.jurisdiction ∧
    o.suspectedAgent = i.suspectedAgent ∧
    o.diagnosis = i.diagnosis ∧
    o.healthStatus = i.healthStatus ∧
    o.caseStatus = i.caseStatus ∧
    o.investigationDates = i.investigationDates ∧
    o.clinicalHistory = i.clinicalHistory ∧
    o.symptomOnset = i.symptomOnset ∧
    o.epidemiologicalLinks = i.epidemiologicalLinks ∧
    o.priority = i.priority
end L0_2_2_4_2a_s1

namespace L0_2_2_4_2b_s1
-- 2.2.4.2b/S1
structure Case where
  diagnosis : String
  eventId   : Nat
  deriving DecidableEq, Repr

structure Input where
  diagnosis  : String
  newDiagnosis : String
  eventId    : Nat
  deriving DecidableEq, Repr

structure Output where
  diagnosis  : String
  eventId    : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.eventId > 0
  post := fun i o => o.diagnosis = i.newDiagnosis ∧ o.eventId = i.eventId
end L0_2_2_4_2b_s1

namespace L0_2_2_6_1_s1
-- 2.2.6.1/S1
structure Specimen where
  id         : String
  jurisdiction : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  jurisdiction : String
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.jurisdiction ≠ ""
  post := fun i o => o.specimens.Nodup ∧
                     (∀ s ∈ o.specimens, s.jurisdiction = i.jurisdiction ∧
                      ∃ s' ∈ i.specimens, s'.id = s.id) ∧
                     o.specimens ≠ []
end L0_2_2_6_1_s1

namespace L0_2_2_6_10_s1
-- 2.2.6.10/S1
structure Specimen where
  id          : Nat
  patientName : String
  testResult  : String
  status      : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup
  post := fun i o => o.specimens = i.specimens.filter (fun s => s.testResult ≠ "" ∧ s.status ∈ ["Pending", "Processed", "Rejected"])
end L0_2_2_6_10_s1

namespace L0_2_2_6_2_s1
-- 2.2.6.2/S1
structure Specimen where
  subjectId : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  subjectId : String
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subjectId ≠ ""
  post := fun i o => o.specimens.length = i.specimens.length ∧
                     (∀ s ∈ o.specimens, s.subjectId = i.subjectId) ∧
                     o.specimens.Nodup
end L0_2_2_6_2_s1

namespace L0_2_2_6_3_a_s1
-- 2.2.6.3.a/S1
structure Specimen where
  source  : String
  symptomDate : Nat
  isAcute : Bool
  deriving DecidableEq, Repr

structure Input where
  specimen : Specimen
  deriving DecidableEq, Repr

structure Output where
  source  : String
  symptomDate : Nat
  isAcute : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.source = i.specimen.source ∧
                     o.symptomDate = i.specimen.symptomDate ∧
                     o.isAcute = i.specimen.isAcute
end L0_2_2_6_3_a_s1

namespace L0_2_2_6_3_c_s1
-- 2.2.6.3.c/S1
structure Input where
  lotNumber      : String
  batchNumber    : String
  manufacturer   : String
  shippingInvoice: String
  temperature    : Nat
  sampleType     : String
  storageCondition: String
  deriving DecidableEq, Repr

structure Output where
  lotNumber      : String
  batchNumber    : String
  manufacturer   : String
  shippingInvoice: String
  temperature    : Nat
  sampleType     : String
  storageCondition: String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.lotNumber ≠ "" ∧ i.batchNumber ≠ "" ∧ i.manufacturer ≠ "" ∧
                 i.shippingInvoice ≠ "" ∧ i.temperature ≥ 10 ∧
                 i.sampleType ≠ "" ∧ i.storageCondition ≠ ""
  post := fun i o => o.lotNumber = i.lotNumber ∧
                     o.batchNumber = i.batchNumber ∧
                     o.manufacturer = i.manufacturer ∧
                     o.shippingInvoice = i.shippingInvoice ∧
                     o.temperature = i.temperature ∧
                     o.sampleType = i.sampleType ∧
                     o.storageCondition = i.storageCondition
end L0_2_2_6_3_c_s1

namespace L0_2_2_6_6_s1
-- 2.2.6.6/S1
structure Specimen where
  id          : Nat
  patientName : String
  testType    : String
  status      : String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  testType  : String
  patientName : String
  deriving DecidableEq, Repr

structure Output where
  requestCreated : Bool
  testRequest : Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.Nodup ∧ i.patientName ≠ "" ∧ i.testType ≠ ""
  post := fun i o => o.requestCreated = true ↔
    ∃ s ∈ i.specimens, s.patientName = i.patientName ∧ s.testType = i.testType ∧
    o.testRequest = { id := s.id, patientName := s.patientName, testType := s.testType, status := "requested" } ∧
    o.requestCreated = true → o.testRequest.status = "requested"
end L0_2_2_6_6_s1

namespace L0_2_2_6_9_s1
-- 2.2.6.9/S1
structure TestRequest where
  specimenId : Nat
  testType   : String
  results    : List String
  deriving DecidableEq, Repr

structure Input where
  specimenId : Nat
  testType   : String
  results    : List String
  deriving DecidableEq, Repr

structure Output where
  specimenId : Nat
  testType   : String
  results    : List String
  linked     : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimenId ≠ 0 ∧ i.results.length > 0
  post := fun i o => o.specimenId = i.specimenId ∧
                     o.testType = i.testType ∧
                     o.results = i.results ∧
                     o.linked = true
end L0_2_2_6_9_s1

namespace L0_2_2_9_1_s1
-- 2.2.9.1/S1
structure Input where
  date       : String
  time       : String
  activity   : String
  initiator  : String
  contact    : String
  deriving DecidableEq, Repr

structure Output where
  logged     : Bool
  date       : String
  time       : String
  activity   : String
  initiator  : String
  contact    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.date ≠ "" ∧ i.time ≠ "" ∧ i.activity ≠ "" ∧ i.initiator ≠ "" ∧ i.contact ≠ ""
  post := fun i o => o.logged = true ∧
                     (if i.date = "" then o.date = "N/A" else o.date = i.date) ∧
                     (if i.time = "" then o.time = "N/A" else o.time = i.time) ∧
                     (if i.activity = "" then o.activity = "N/A" else o.activity = i.activity) ∧
                     (if i.initiator = "" then o.initiator = "N/A" else o.initiator = i.initiator) ∧
                     (if i.contact = "" then o.contact = "N/A" else o.contact = i.contact)
end L0_2_2_9_1_s1

namespace L0_2_2_9_2_s1
-- 2.2.9.2/S1
structure Activity where
  investigator : String
  action      : String
  timestamp   : Nat
  deriving DecidableEq, Repr

structure Input where
  activities : List Activity
  deriving DecidableEq, Repr

structure Output where
  activities : List Activity
  deriving DecidableEq, Repr

-- An activity log must be unique and must not be modified.
def UniqueActivity (a : Activity) : Bool :=
  a.investigator ≠ "" ∧ a.action ≠ "" ∧ 0 < a.timestamp

def Spec : Contract Input Output where
  pre  := fun i => i.activities.Nodup ∧ i.activities.all (fun a => UniqueActivity a)
  post := fun i o => o.activities = i.activities ∧
                     o.activities.Nodup ∧ o.activities.all (fun a => UniqueActivity a)
end L0_2_2_9_2_s1

namespace L0_2_3_1_5_s1
-- 2.3.1.5/S1
structure CaseRecord where
  status : String
  notes  : String
  deriving DecidableEq, Repr

structure Input where
  records : List CaseRecord
  newStatus : String
  deriving DecidableEq, Repr

structure Output where
  updatedRecords : List CaseRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.records.Nodup
  post := fun i o => o.updatedRecords = i.records.map (fun cr => { cr with status := i.newStatus }) ∧
                     o.updatedRecords.length = i.records.length
end L0_2_3_1_5_s1

namespace L0_2_3_1_6_s1
-- 2.3.1.6/S1
structure CaseRecord where
  status : String
  deriving DecidableEq, Repr

structure Input where
  originalStatus : String
  newStatus      : String
  deriving DecidableEq, Repr

structure Output where
  originalStatus : String
  newStatus      : String
  statusChanges  : List (String × String)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.originalStatus ≠ "" ∧ i.newStatus ≠ ""
  post := fun i o => o.originalStatus = i.originalStatus ∧
                     o.newStatus = i.newStatus ∧
                     o.statusChanges.length = 1 ∧
                     o.statusChanges.contains (i.originalStatus, i.newStatus)
end L0_2_3_1_6_s1

namespace L0_2_3_2_5_a_s1
-- 2.3.2.5.a/S1
structure Specimen where
  id          : Nat
  parent      : Option Nat
  testResults : List String
  deriving DecidableEq, Repr

structure Input where
  specimens : List Specimen
  deriving DecidableEq, Repr

structure Output where
  specimens : List Specimen
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.specimens.all (fun s => s.parent.isNone ∨ s.parent.isSome)
  post := fun i o =>
    ∀ s ∈ o.specimens, 
      s.parent.isSome → 
      ∃ p ∈ i.specimens, 
        p.id = s.parent.getD 0 ∧
        s.testResults = p.testResults
end L0_2_3_2_5_a_s1

namespace L0_2_3_3_3_s1
-- 2.3.3.3/S1
structure Contact where
  name       : String
  contactType: String
  deriving DecidableEq, Repr

structure CaseRecord where
  name       : String
  contactType: String
  deriving DecidableEq, Repr

structure Input where
  caseRecords : List CaseRecord
  deriving DecidableEq, Repr

structure Output where
  newContacts : List Contact
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.caseRecords.Nodup
  post := fun i o => o.newContacts.length = i.caseRecords.length ∧
                     ∀ c ∈ i.caseRecords, ∃ nc ∈ o.newContacts, nc.name = c.name ∧
                     nc.contactType = c.contactType
end L0_2_3_3_3_s1

namespace L0_2_4_1_s1
-- 2.4.1/S1
structure DataPoint where
  name   : String
  value  : Nat
  source : String
  deriving DecidableEq, Repr

structure Input where
  criteria : List String
  data     : List DataPoint
  deriving DecidableEq, Repr

structure Output where
  results : List DataPoint
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ []
  post := fun i o =>
    (∀ dp ∈ o.results, ∃ c ∈ i.criteria, dp.name = c) ∧
    (o.results.length ≤ 100 → ∀ dp ∈ i.data, (∃ c ∈ i.criteria, dp.name = c) → dp ∈ o.results)
end L0_2_4_1_s1

namespace L0_2_4_11_s1
-- 2.4.11/S1
structure EventData where
  date       : Nat -- day of the year
  location   : String
  severity   : Nat -- on a scale of 1 to 10
  num_cases  : Nat
  deriving DecidableEq, Repr

structure Input where
  events : List EventData
  deriving DecidableEq, Repr

structure Output where
  aggregated : List EventData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.events.Nodup
  post := fun i o => o.aggregated.length = i.events.length ∧
                     (∀ e ∈ i.events, ∃ a ∈ o.aggregated, a.date = e.date ∧
                      a.location = e.location ∧ a.severity = e.severity ∧
                      a.num_cases = e.num_cases)
end L0_2_4_11_s1

namespace L0_2_4_3_s1
-- 2.4.3/S1
structure Input where
  dynamicData : List String
  lineLists    : List String
  activityLogs : List String
  aggregateData : List String
  callbackLists : List String
  deriving DecidableEq, Repr

structure Output where
  dataDictionary : List String
  lineList       : List String
  activityLog    : List String
  aggregateData  : List String
  callbackList   : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dynamicData.Nodup ∧ i.lineLists.Nodup ∧ i.activityLogs.Nodup ∧
                 i.aggregateData.Nodup ∧ i.callbackLists.Nodup
  post := fun i o => o.dataDictionary = i.dynamicData ∧
                     o.lineList = i.lineLists ∧
                     o.activityLog = i.activityLogs ∧
                     o.aggregateData = i.aggregateData ∧
                     o.callbackList = i.callbackLists
end L0_2_4_3_s1

namespace L0_2_5_10_s1
-- 2.5.10/S1
structure Input where
  countermeasure : String
  patientID      : String
  dose           : Nat
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  messageID : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasure ≠ "" ∧ i.patientID ≠ "" ∧ 0 < i.dose
  post := fun i o => (o.sent = true ↔
    i.countermeasure = "vaccine" ∧ i.patientID.toList.all (fun c => c.isAlpha || c.isDigit) = true ∧ 0 < i.dose)
end L0_2_5_10_s1

namespace L0_2_5_12_s1
-- 2.5.12/S1
structure SuspectCase where
  id : Nat
  location : String
  status : String
  deriving DecidableEq, Repr

structure IsolationQuarantine where
  id : Nat
  location : String
  status : String
  deriving DecidableEq, Repr

structure Countermeasure where
  id : Nat
  patient : Nat
  type : String
  status : String
  deriving DecidableEq, Repr

structure Input where
  suspectCases : List SuspectCase
  isolationsQuarantines : List IsolationQuarantine
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

structure Output where
  suspectCasesCount : Nat
  isolationsQuarantinesCount : Nat
  countermeasuresCount : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.suspectCases.Nodup ∧ i.isolationsQuarantines.Nodup ∧ i.countermeasures.Nodup
  post := fun i o => o.suspectCasesCount = i.suspectCases.length ∧
                     o.isolationsQuarantinesCount = i.isolationsQuarantines.length ∧
                     o.countermeasuresCount = i.countermeasures.length
end L0_2_5_12_s1

namespace L0_2_5_3_s1
-- 2.5.3/S1
structure TestRequest where
  patientID : Nat
  testCode  : String
  results   : Option String
  deriving DecidableEq, Repr

structure Input where
  patientID : Nat
  testCode  : String
  results   : Option String
  send      : Bool
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  messageID : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.patientID ≠ 0 ∧ i.testCode ≠ "" ∧ i.send
  post := fun i o => (o.sent = true ↔ i.results.isSome) ∧
                     (o.sent = false ↔ i.results.isNone) ∧
                     (o.sent = true → o.messageID ≠ 0)
end L0_2_5_3_s1

namespace L0_2_5_7_s1
-- 2.5.7/S1
structure Case where
  classification : String
  details        : String
  deriving DecidableEq, Repr

structure Input where
  cases : List Case
  deriving DecidableEq, Repr

structure Output where
  cases : List Case
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.length > 0
  post := fun i o => o.cases.length = i.cases.length ∧
                     ∀ c ∈ i.cases, c ∈ o.cases ∧
                     (c.classification = "confirmed" ∨
                      c.classification = "probable" ∨
                      c.classification = "suspect" ∨
                      c.classification = "other" ∨
                      c.classification = "unclassified")
end L0_2_5_7_s1

namespace L0_2_5_9_s1
-- 2.5.9/S1
structure Countermeasure where
  id       : Nat
  patient  : String
  dose     : Nat
  adminDate: String
  deriving DecidableEq, Repr

structure Message where
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

structure Input where
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasures.Nodup
  post := fun i o => o.processed = true ∧
    (o.processed = false → o.countermeasures = i.countermeasures) ∧
    (∃ cm ∈ i.countermeasures, o.processed = true →
      o.countermeasures.contains cm ∧
      o.countermeasures.count cm = i.countermeasures.count cm)
end L0_2_5_9_s1

namespace L0_2_5_s1
-- 2.5/S1
structure Input where
  outbreakData : String
  patientData  : List String
  locationData : String
  deriving DecidableEq, Repr

structure Output where
  receivedOutbreakData : String
  receivedPatientData  : List String
  receivedLocationData : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.outbreakData ≠ "" ∧ i.patientData.Nodup ∧ i.locationData ≠ ""
  post := fun i o => o.receivedOutbreakData = i.outbreakData ∧
                     o.receivedPatientData = i.patientData ∧
                     o.receivedLocationData = i.locationData
end L0_2_5_s1

namespace L0_2_i5
-- 2/I5
structure Input where
  omData : String
  deriving DecidableEq, Repr

structure Output where
  exchanged : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.omData ≠ ""
  post := fun i o => o.exchanged = true ↔
    (i.omData.length ≤ 1024 ∧ i.omData.toList.all Char.isAlphanum = true)
end L0_2_i5

namespace L0_2_i8
-- 2/I8
structure Input where
  data : String
  systemStatus : String
  deriving DecidableEq, Repr

structure Output where
  dataProtected : Bool
  systemAvailable : Bool
  contingencyPlan : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ "" ∧ i.systemStatus ≠ ""
  post := fun i o => o.dataProtected = true ∧
                     (o.systemAvailable ↔ i.systemStatus = "active") ∧
                     o.contingencyPlan = true
end L0_2_i8

/-- Messages of SpecimanSys: a request to and a response from each operation. -/
inductive SpecimanSysMsg where
  | req_1_s5 (i : L0_1_s5.Input)
  | res_1_s5 (o : L0_1_s5.Output)
  | req_2_2_2_4_s1 (i : L0_2_2_2_4_s1.Input)
  | res_2_2_2_4_s1 (o : L0_2_2_2_4_s1.Output)
  | req_2_2_4_2a_s1 (i : L0_2_2_4_2a_s1.Input)
  | res_2_2_4_2a_s1 (o : L0_2_2_4_2a_s1.Output)
  | req_2_2_4_2b_s1 (i : L0_2_2_4_2b_s1.Input)
  | res_2_2_4_2b_s1 (o : L0_2_2_4_2b_s1.Output)
  | req_2_2_6_1_s1 (i : L0_2_2_6_1_s1.Input)
  | res_2_2_6_1_s1 (o : L0_2_2_6_1_s1.Output)
  | req_2_2_6_10_s1 (i : L0_2_2_6_10_s1.Input)
  | res_2_2_6_10_s1 (o : L0_2_2_6_10_s1.Output)
  | req_2_2_6_2_s1 (i : L0_2_2_6_2_s1.Input)
  | res_2_2_6_2_s1 (o : L0_2_2_6_2_s1.Output)
  | req_2_2_6_3_a_s1 (i : L0_2_2_6_3_a_s1.Input)
  | res_2_2_6_3_a_s1 (o : L0_2_2_6_3_a_s1.Output)
  | req_2_2_6_3_c_s1 (i : L0_2_2_6_3_c_s1.Input)
  | res_2_2_6_3_c_s1 (o : L0_2_2_6_3_c_s1.Output)
  | req_2_2_6_6_s1 (i : L0_2_2_6_6_s1.Input)
  | res_2_2_6_6_s1 (o : L0_2_2_6_6_s1.Output)
  | req_2_2_6_9_s1 (i : L0_2_2_6_9_s1.Input)
  | res_2_2_6_9_s1 (o : L0_2_2_6_9_s1.Output)
  | req_2_2_9_1_s1 (i : L0_2_2_9_1_s1.Input)
  | res_2_2_9_1_s1 (o : L0_2_2_9_1_s1.Output)
  | req_2_2_9_2_s1 (i : L0_2_2_9_2_s1.Input)
  | res_2_2_9_2_s1 (o : L0_2_2_9_2_s1.Output)
  | req_2_3_1_5_s1 (i : L0_2_3_1_5_s1.Input)
  | res_2_3_1_5_s1 (o : L0_2_3_1_5_s1.Output)
  | req_2_3_1_6_s1 (i : L0_2_3_1_6_s1.Input)
  | res_2_3_1_6_s1 (o : L0_2_3_1_6_s1.Output)
  | req_2_3_2_5_a_s1 (i : L0_2_3_2_5_a_s1.Input)
  | res_2_3_2_5_a_s1 (o : L0_2_3_2_5_a_s1.Output)
  | req_2_3_3_3_s1 (i : L0_2_3_3_3_s1.Input)
  | res_2_3_3_3_s1 (o : L0_2_3_3_3_s1.Output)
  | req_2_4_1_s1 (i : L0_2_4_1_s1.Input)
  | res_2_4_1_s1 (o : L0_2_4_1_s1.Output)
  | req_2_4_11_s1 (i : L0_2_4_11_s1.Input)
  | res_2_4_11_s1 (o : L0_2_4_11_s1.Output)
  | req_2_4_3_s1 (i : L0_2_4_3_s1.Input)
  | res_2_4_3_s1 (o : L0_2_4_3_s1.Output)
  | req_2_5_10_s1 (i : L0_2_5_10_s1.Input)
  | res_2_5_10_s1 (o : L0_2_5_10_s1.Output)
  | req_2_5_12_s1 (i : L0_2_5_12_s1.Input)
  | res_2_5_12_s1 (o : L0_2_5_12_s1.Output)
  | req_2_5_3_s1 (i : L0_2_5_3_s1.Input)
  | res_2_5_3_s1 (o : L0_2_5_3_s1.Output)
  | req_2_5_7_s1 (i : L0_2_5_7_s1.Input)
  | res_2_5_7_s1 (o : L0_2_5_7_s1.Output)
  | req_2_5_9_s1 (i : L0_2_5_9_s1.Input)
  | res_2_5_9_s1 (o : L0_2_5_9_s1.Output)
  | req_2_5_s1 (i : L0_2_5_s1.Input)
  | res_2_5_s1 (o : L0_2_5_s1.Output)
  | req_2_i5 (i : L0_2_i5.Input)
  | res_2_i5 (o : L0_2_i5.Output)
  | req_2_i8 (i : L0_2_i8.Input)
  | res_2_i8 (o : L0_2_i8.Output)

/-- The system spec of SpecimanSys: every L0 spec of the group, one case per operation. -/
def SpecimanSysSystemSpec : Contract SpecimanSysMsg SpecimanSysMsg where
  pre := fun m => match m with
    | .req_1_s5 i => L0_1_s5.Spec.pre i
    | .req_2_2_2_4_s1 i => L0_2_2_2_4_s1.Spec.pre i
    | .req_2_2_4_2a_s1 i => L0_2_2_4_2a_s1.Spec.pre i
    | .req_2_2_4_2b_s1 i => L0_2_2_4_2b_s1.Spec.pre i
    | .req_2_2_6_1_s1 i => L0_2_2_6_1_s1.Spec.pre i
    | .req_2_2_6_10_s1 i => L0_2_2_6_10_s1.Spec.pre i
    | .req_2_2_6_2_s1 i => L0_2_2_6_2_s1.Spec.pre i
    | .req_2_2_6_3_a_s1 i => L0_2_2_6_3_a_s1.Spec.pre i
    | .req_2_2_6_3_c_s1 i => L0_2_2_6_3_c_s1.Spec.pre i
    | .req_2_2_6_6_s1 i => L0_2_2_6_6_s1.Spec.pre i
    | .req_2_2_6_9_s1 i => L0_2_2_6_9_s1.Spec.pre i
    | .req_2_2_9_1_s1 i => L0_2_2_9_1_s1.Spec.pre i
    | .req_2_2_9_2_s1 i => L0_2_2_9_2_s1.Spec.pre i
    | .req_2_3_1_5_s1 i => L0_2_3_1_5_s1.Spec.pre i
    | .req_2_3_1_6_s1 i => L0_2_3_1_6_s1.Spec.pre i
    | .req_2_3_2_5_a_s1 i => L0_2_3_2_5_a_s1.Spec.pre i
    | .req_2_3_3_3_s1 i => L0_2_3_3_3_s1.Spec.pre i
    | .req_2_4_1_s1 i => L0_2_4_1_s1.Spec.pre i
    | .req_2_4_11_s1 i => L0_2_4_11_s1.Spec.pre i
    | .req_2_4_3_s1 i => L0_2_4_3_s1.Spec.pre i
    | .req_2_5_10_s1 i => L0_2_5_10_s1.Spec.pre i
    | .req_2_5_12_s1 i => L0_2_5_12_s1.Spec.pre i
    | .req_2_5_3_s1 i => L0_2_5_3_s1.Spec.pre i
    | .req_2_5_7_s1 i => L0_2_5_7_s1.Spec.pre i
    | .req_2_5_9_s1 i => L0_2_5_9_s1.Spec.pre i
    | .req_2_5_s1 i => L0_2_5_s1.Spec.pre i
    | .req_2_i5 i => L0_2_i5.Spec.pre i
    | .req_2_i8 i => L0_2_i8.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_1_s5 i => ∃ o, m' = .res_1_s5 o ∧ L0_1_s5.Spec.post i o
    | .req_2_2_2_4_s1 i => ∃ o, m' = .res_2_2_2_4_s1 o ∧ L0_2_2_2_4_s1.Spec.post i o
    | .req_2_2_4_2a_s1 i => ∃ o, m' = .res_2_2_4_2a_s1 o ∧ L0_2_2_4_2a_s1.Spec.post i o
    | .req_2_2_4_2b_s1 i => ∃ o, m' = .res_2_2_4_2b_s1 o ∧ L0_2_2_4_2b_s1.Spec.post i o
    | .req_2_2_6_1_s1 i => ∃ o, m' = .res_2_2_6_1_s1 o ∧ L0_2_2_6_1_s1.Spec.post i o
    | .req_2_2_6_10_s1 i => ∃ o, m' = .res_2_2_6_10_s1 o ∧ L0_2_2_6_10_s1.Spec.post i o
    | .req_2_2_6_2_s1 i => ∃ o, m' = .res_2_2_6_2_s1 o ∧ L0_2_2_6_2_s1.Spec.post i o
    | .req_2_2_6_3_a_s1 i => ∃ o, m' = .res_2_2_6_3_a_s1 o ∧ L0_2_2_6_3_a_s1.Spec.post i o
    | .req_2_2_6_3_c_s1 i => ∃ o, m' = .res_2_2_6_3_c_s1 o ∧ L0_2_2_6_3_c_s1.Spec.post i o
    | .req_2_2_6_6_s1 i => ∃ o, m' = .res_2_2_6_6_s1 o ∧ L0_2_2_6_6_s1.Spec.post i o
    | .req_2_2_6_9_s1 i => ∃ o, m' = .res_2_2_6_9_s1 o ∧ L0_2_2_6_9_s1.Spec.post i o
    | .req_2_2_9_1_s1 i => ∃ o, m' = .res_2_2_9_1_s1 o ∧ L0_2_2_9_1_s1.Spec.post i o
    | .req_2_2_9_2_s1 i => ∃ o, m' = .res_2_2_9_2_s1 o ∧ L0_2_2_9_2_s1.Spec.post i o
    | .req_2_3_1_5_s1 i => ∃ o, m' = .res_2_3_1_5_s1 o ∧ L0_2_3_1_5_s1.Spec.post i o
    | .req_2_3_1_6_s1 i => ∃ o, m' = .res_2_3_1_6_s1 o ∧ L0_2_3_1_6_s1.Spec.post i o
    | .req_2_3_2_5_a_s1 i => ∃ o, m' = .res_2_3_2_5_a_s1 o ∧ L0_2_3_2_5_a_s1.Spec.post i o
    | .req_2_3_3_3_s1 i => ∃ o, m' = .res_2_3_3_3_s1 o ∧ L0_2_3_3_3_s1.Spec.post i o
    | .req_2_4_1_s1 i => ∃ o, m' = .res_2_4_1_s1 o ∧ L0_2_4_1_s1.Spec.post i o
    | .req_2_4_11_s1 i => ∃ o, m' = .res_2_4_11_s1 o ∧ L0_2_4_11_s1.Spec.post i o
    | .req_2_4_3_s1 i => ∃ o, m' = .res_2_4_3_s1 o ∧ L0_2_4_3_s1.Spec.post i o
    | .req_2_5_10_s1 i => ∃ o, m' = .res_2_5_10_s1 o ∧ L0_2_5_10_s1.Spec.post i o
    | .req_2_5_12_s1 i => ∃ o, m' = .res_2_5_12_s1 o ∧ L0_2_5_12_s1.Spec.post i o
    | .req_2_5_3_s1 i => ∃ o, m' = .res_2_5_3_s1 o ∧ L0_2_5_3_s1.Spec.post i o
    | .req_2_5_7_s1 i => ∃ o, m' = .res_2_5_7_s1 o ∧ L0_2_5_7_s1.Spec.post i o
    | .req_2_5_9_s1 i => ∃ o, m' = .res_2_5_9_s1 o ∧ L0_2_5_9_s1.Spec.post i o
    | .req_2_5_s1 i => ∃ o, m' = .res_2_5_s1 o ∧ L0_2_5_s1.Spec.post i o
    | .req_2_i5 i => ∃ o, m' = .res_2_i5 o ∧ L0_2_i5.Spec.post i o
    | .req_2_i8 i => ∃ o, m' = .res_2_i8 o ∧ L0_2_i8.Spec.post i o
    | _ => False

-- ===== component Object =====

def Object_pre_1_s5 (i : L0_1_s5.Input) : Prop := true
def Object_post_1_s5 (i : L0_1_s5.Input) (o : L0_1_s5.Output) : Prop := 
  o.objects.length = i.objects.length + 1 ∧ 
  ∃ obj ∈ o.objects, obj.id = o.objects.length - 1 ∧ 
  obj.name ≠ "" ∧ obj.data ≠ ""

def Object_pre_2_2_2_4_s1 (i : L0_2_2_2_4_s1.Input) : Prop := i.caseDefinitions.Nodup
def Object_post_2_2_2_4_s1 (i : L0_2_2_2_4_s1.Input) (o : L0_2_2_2_4_s1.Output) : Prop := 
  o.caseDefinitions = i.caseDefinitions ∧ o.caseDefinitions.Nodup ∧ ∀ cd ∈ o.caseDefinitions, cd ∈ i.caseDefinitions

def Object_pre_2_4_1_s1 (i : L0_2_4_1_s1.Input) : Prop := i.criteria ≠ []
def Object_post_2_4_1_s1 (i : L0_2_4_1_s1.Input) (o : L0_2_4_1_s1.Output) : Prop := 
  (∀ dp ∈ o.results, ∃ c ∈ i.criteria, dp.name = c) ∧
  (o.results.length ≤ 100 → ∀ dp ∈ i.data, (∃ c ∈ i.criteria, dp.name = c) → dp ∈ o.results)

def Object_pre_2_5_s1 (i : L0_2_5_s1.Input) : Prop := i.outbreakData ≠ "" ∧ i.patientData.Nodup ∧ i.locationData ≠ ""
def Object_post_2_5_s1 (i : L0_2_5_s1.Input) (o : L0_2_5_s1.Output) : Prop := o.receivedOutbreakData = i.outbreakData ∧ o.receivedPatientData = i.patientData ∧ o.receivedLocationData = i.locationData

def Object_pre_2_i5 (i : L0_2_i5.Input) : Prop := i.omData ≠ ""
def Object_post_2_i5 (i : L0_2_i5.Input) (o : L0_2_i5.Output) : Prop := o.exchanged = true ↔ (i.omData.length ≤ 1024 ∧ i.omData.toList.all Char.isAlphanum = true)

/-- Component Object: owns 1/S5, 2.2.2.4/S1, 2.4.1/S1, 2.5/S1, 2/I5. -/
def ObjectContract : Contract SpecimanSysMsg SpecimanSysMsg where
  pre := fun m => match m with
    | .req_1_s5 i => Object_pre_1_s5 i
    | .req_2_2_2_4_s1 i => Object_pre_2_2_2_4_s1 i
    | .req_2_2_4_2a_s1 i => L0_2_2_4_2a_s1.Spec.pre i
    | .req_2_2_4_2b_s1 i => L0_2_2_4_2b_s1.Spec.pre i
    | .req_2_2_6_1_s1 i => L0_2_2_6_1_s1.Spec.pre i
    | .req_2_2_6_10_s1 i => L0_2_2_6_10_s1.Spec.pre i
    | .req_2_2_6_2_s1 i => L0_2_2_6_2_s1.Spec.pre i
    | .req_2_2_6_3_a_s1 i => L0_2_2_6_3_a_s1.Spec.pre i
    | .req_2_2_6_3_c_s1 i => L0_2_2_6_3_c_s1.Spec.pre i
    | .req_2_2_6_6_s1 i => L0_2_2_6_6_s1.Spec.pre i
    | .req_2_2_6_9_s1 i => L0_2_2_6_9_s1.Spec.pre i
    | .req_2_2_9_1_s1 i => L0_2_2_9_1_s1.Spec.pre i
    | .req_2_2_9_2_s1 i => L0_2_2_9_2_s1.Spec.pre i
    | .req_2_3_1_5_s1 i => L0_2_3_1_5_s1.Spec.pre i
    | .req_2_3_1_6_s1 i => L0_2_3_1_6_s1.Spec.pre i
    | .req_2_3_2_5_a_s1 i => L0_2_3_2_5_a_s1.Spec.pre i
    | .req_2_3_3_3_s1 i => L0_2_3_3_3_s1.Spec.pre i
    | .req_2_4_1_s1 i => Object_pre_2_4_1_s1 i
    | .req_2_4_11_s1 i => L0_2_4_11_s1.Spec.pre i
    | .req_2_4_3_s1 i => L0_2_4_3_s1.Spec.pre i
    | .req_2_5_10_s1 i => L0_2_5_10_s1.Spec.pre i
    | .req_2_5_12_s1 i => L0_2_5_12_s1.Spec.pre i
    | .req_2_5_3_s1 i => L0_2_5_3_s1.Spec.pre i
    | .req_2_5_7_s1 i => L0_2_5_7_s1.Spec.pre i
    | .req_2_5_9_s1 i => L0_2_5_9_s1.Spec.pre i
    | .req_2_5_s1 i => Object_pre_2_5_s1 i
    | .req_2_i5 i => Object_pre_2_i5 i
    | .req_2_i8 i => L0_2_i8.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_1_s5 i => ∃ o, m' = .res_1_s5 o ∧ Object_post_1_s5 i o
    | .req_2_2_2_4_s1 i => ∃ o, m' = .res_2_2_2_4_s1 o ∧ Object_post_2_2_2_4_s1 i o
    | .req_2_4_1_s1 i => ∃ o, m' = .res_2_4_1_s1 o ∧ Object_post_2_4_1_s1 i o
    | .req_2_5_s1 i => ∃ o, m' = .res_2_5_s1 o ∧ Object_post_2_5_s1 i o
    | .req_2_i5 i => ∃ o, m' = .res_2_i5 o ∧ Object_post_2_i5 i o
    | _ => m' = m

theorem trace_pre_Object_1_s5 : ∀ i : L0_1_s5.Input, L0_1_s5.Spec.pre i → Object_pre_1_s5 i := by
  intros
  first
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_1_s5 Object_post_1_s5 at *; simp_all; done)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_post_Object_1_s5 : ∀ (i : L0_1_s5.Input) (o : L0_1_s5.Output), L0_1_s5.Spec.pre i → Object_post_1_s5 i o → L0_1_s5.Spec.post i o := by
  intros
  first
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_1_s5 Object_post_1_s5 at *; simp_all; done)
  | (simp_all [Object_pre_1_s5, Object_post_1_s5, L0_1_s5.Spec, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_pre_Object_2_2_2_4_s1 : ∀ i : L0_2_2_2_4_s1.Input, L0_2_2_2_4_s1.Spec.pre i → Object_pre_2_2_2_4_s1 i := by
  intros
  first
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_2_2_2_4_s1 Object_post_2_2_2_4_s1 at *; simp_all; done)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_post_Object_2_2_2_4_s1 : ∀ (i : L0_2_2_2_4_s1.Input) (o : L0_2_2_2_4_s1.Output), L0_2_2_2_4_s1.Spec.pre i → Object_post_2_2_2_4_s1 i o → L0_2_2_2_4_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_2_2_2_4_s1 Object_post_2_2_2_4_s1 at *; simp_all; done)
  | (simp_all [Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, L0_2_2_2_4_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_pre_Object_2_4_1_s1 : ∀ i : L0_2_4_1_s1.Input, L0_2_4_1_s1.Spec.pre i → Object_pre_2_4_1_s1 i := by
  intros
  first
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_2_4_1_s1 Object_post_2_4_1_s1 at *; simp_all; done)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_post_Object_2_4_1_s1 : ∀ (i : L0_2_4_1_s1.Input) (o : L0_2_4_1_s1.Output), L0_2_4_1_s1.Spec.pre i → Object_post_2_4_1_s1 i o → L0_2_4_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_2_4_1_s1 Object_post_2_4_1_s1 at *; simp_all; done)
  | (simp_all [Object_pre_2_4_1_s1, Object_post_2_4_1_s1, L0_2_4_1_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_5_s1, Object_post_2_5_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_pre_Object_2_5_s1 : ∀ i : L0_2_5_s1.Input, L0_2_5_s1.Spec.pre i → Object_pre_2_5_s1 i := by
  intros
  first
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_2_5_s1 Object_post_2_5_s1 at *; simp_all; done)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_post_Object_2_5_s1 : ∀ (i : L0_2_5_s1.Input) (o : L0_2_5_s1.Output), L0_2_5_s1.Spec.pre i → Object_post_2_5_s1 i o → L0_2_5_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; done)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; omega)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; decide)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5]; grind)
  | (unfold Object_pre_2_5_s1 Object_post_2_5_s1 at *; simp_all; done)
  | (simp_all [Object_pre_2_5_s1, Object_post_2_5_s1, L0_2_5_s1.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_i5, Object_post_2_i5])

theorem trace_pre_Object_2_i5 : ∀ i : L0_2_i5.Input, L0_2_i5.Spec.pre i → Object_pre_2_i5 i := by
  intros
  first
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; done)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; omega)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; decide)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; grind)
  | (unfold Object_pre_2_i5 Object_post_2_i5 at *; simp_all; done)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1])

theorem trace_post_Object_2_i5 : ∀ (i : L0_2_i5.Input) (o : L0_2_i5.Output), L0_2_i5.Spec.pre i → Object_post_2_i5 i o → L0_2_i5.Spec.post i o := by
  intros
  first
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; done)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; omega)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; decide)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1]; grind)
  | (unfold Object_pre_2_i5 Object_post_2_i5 at *; simp_all; done)
  | (simp_all [Object_pre_2_i5, Object_post_2_i5, L0_2_i5.Spec, Object_pre_1_s5, Object_post_1_s5, Object_pre_2_2_2_4_s1, Object_post_2_2_2_4_s1, Object_pre_2_4_1_s1, Object_post_2_4_1_s1, Object_pre_2_5_s1, Object_post_2_5_s1])

-- ===== component Speciman =====

def Speciman_pre_2_2_6_1_s1 (i : L0_2_2_6_1_s1.Input) : Prop := i.jurisdiction ≠ ""
def Speciman_post_2_2_6_1_s1 (i : L0_2_2_6_1_s1.Input) (o : L0_2_2_6_1_s1.Output) : Prop := 
  o.specimens.Nodup ∧
  (∀ s ∈ o.specimens, s.jurisdiction = i.jurisdiction ∧
   ∃ s' ∈ i.specimens, s'.id = s.id) ∧
  o.specimens ≠ []

def Speciman_pre_2_2_6_10_s1 (i : L0_2_2_6_10_s1.Input) : Prop := i.specimens.Nodup
def Speciman_post_2_2_6_10_s1 (i : L0_2_2_6_10_s1.Input) (o : L0_2_2_6_10_s1.Output) : Prop := o.specimens = i.specimens.filter (fun s => s.testResult ≠ "" ∧ s.status ∈ ["Pending", "Processed", "Rejected"])

def Speciman_pre_2_2_6_2_s1 (i : L0_2_2_6_2_s1.Input) : Prop := i.subjectId ≠ ""
def Speciman_post_2_2_6_2_s1 (i : L0_2_2_6_2_s1.Input) (o : L0_2_2_6_2_s1.Output) : Prop := 
  o.specimens.length = i.specimens.length ∧
  (∀ s ∈ o.specimens, s.subjectId = i.subjectId) ∧
  o.specimens.Nodup

def Speciman_pre_2_2_6_3_a_s1 (i : L0_2_2_6_3_a_s1.Input) : Prop := true
def Speciman_post_2_2_6_3_a_s1 (i : L0_2_2_6_3_a_s1.Input) (o : L0_2_2_6_3_a_s1.Output) : Prop := 
  o.source = i.specimen.source ∧
  o.symptomDate = i.specimen.symptomDate ∧
  o.isAcute = i.specimen.isAcute

def Speciman_pre_2_2_6_6_s1 (i : L0_2_2_6_6_s1.Input) : Prop := i.specimens.Nodup ∧ i.patientName ≠ "" ∧ i.testType ≠ ""
def Speciman_post_2_2_6_6_s1 (i : L0_2_2_6_6_s1.Input) (o : L0_2_2_6_6_s1.Output) : Prop := o.requestCreated = true ↔
  ∃ s ∈ i.specimens, s.patientName = i.patientName ∧ s.testType = i.testType ∧
  o.testRequest = { id := s.id, patientName := s.patientName, testType := s.testType, status := "requested" } ∧
  o.requestCreated = true → o.testRequest.status = "requested"

def Speciman_pre_2_3_2_5_a_s1 (i : L0_2_3_2_5_a_s1.Input) : Prop := true
def Speciman_post_2_3_2_5_a_s1 (i : L0_2_3_2_5_a_s1.Input) (o : L0_2_3_2_5_a_s1.Output) : Prop := 
  o.specimens.all (fun s => s.parent.isNone ∨ s.parent.isSome)
  ∧
  ∀ s ∈ o.specimens, 
    s.parent.isSome → 
    ∃ p ∈ i.specimens, 
      p.id = s.parent.getD 0 ∧
      s.testResults = p.testResults

/-- Component Speciman: owns 2.2.6.1/S1, 2.2.6.10/S1, 2.2.6.2/S1, 2.2.6.3.a/S1, 2.2.6.6/S1, 2.3.2.5.a/S1. -/
def SpecimanContract : Contract SpecimanSysMsg SpecimanSysMsg where
  pre := fun m => match m with
    | .req_1_s5 i => L0_1_s5.Spec.pre i
    | .req_2_2_2_4_s1 i => L0_2_2_2_4_s1.Spec.pre i
    | .req_2_2_4_2a_s1 i => L0_2_2_4_2a_s1.Spec.pre i
    | .req_2_2_4_2b_s1 i => L0_2_2_4_2b_s1.Spec.pre i
    | .req_2_2_6_1_s1 i => Speciman_pre_2_2_6_1_s1 i
    | .req_2_2_6_10_s1 i => Speciman_pre_2_2_6_10_s1 i
    | .req_2_2_6_2_s1 i => Speciman_pre_2_2_6_2_s1 i
    | .req_2_2_6_3_a_s1 i => Speciman_pre_2_2_6_3_a_s1 i
    | .req_2_2_6_3_c_s1 i => L0_2_2_6_3_c_s1.Spec.pre i
    | .req_2_2_6_6_s1 i => Speciman_pre_2_2_6_6_s1 i
    | .req_2_2_6_9_s1 i => L0_2_2_6_9_s1.Spec.pre i
    | .req_2_2_9_1_s1 i => L0_2_2_9_1_s1.Spec.pre i
    | .req_2_2_9_2_s1 i => L0_2_2_9_2_s1.Spec.pre i
    | .req_2_3_1_5_s1 i => L0_2_3_1_5_s1.Spec.pre i
    | .req_2_3_1_6_s1 i => L0_2_3_1_6_s1.Spec.pre i
    | .req_2_3_2_5_a_s1 i => Speciman_pre_2_3_2_5_a_s1 i
    | .req_2_3_3_3_s1 i => L0_2_3_3_3_s1.Spec.pre i
    | .req_2_4_1_s1 i => L0_2_4_1_s1.Spec.pre i
    | .req_2_4_11_s1 i => L0_2_4_11_s1.Spec.pre i
    | .req_2_4_3_s1 i => L0_2_4_3_s1.Spec.pre i
    | .req_2_5_10_s1 i => L0_2_5_10_s1.Spec.pre i
    | .req_2_5_12_s1 i => L0_2_5_12_s1.Spec.pre i
    | .req_2_5_3_s1 i => L0_2_5_3_s1.Spec.pre i
    | .req_2_5_7_s1 i => L0_2_5_7_s1.Spec.pre i
    | .req_2_5_9_s1 i => L0_2_5_9_s1.Spec.pre i
    | .req_2_5_s1 i => L0_2_5_s1.Spec.pre i
    | .req_2_i5 i => L0_2_i5.Spec.pre i
    | .req_2_i8 i => L0_2_i8.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_2_6_1_s1 i => ∃ o, m' = .res_2_2_6_1_s1 o ∧ Speciman_post_2_2_6_1_s1 i o
    | .req_2_2_6_10_s1 i => ∃ o, m' = .res_2_2_6_10_s1 o ∧ Speciman_post_2_2_6_10_s1 i o
    | .req_2_2_6_2_s1 i => ∃ o, m' = .res_2_2_6_2_s1 o ∧ Speciman_post_2_2_6_2_s1 i o
    | .req_2_2_6_3_a_s1 i => ∃ o, m' = .res_2_2_6_3_a_s1 o ∧ Speciman_post_2_2_6_3_a_s1 i o
    | .req_2_2_6_6_s1 i => ∃ o, m' = .res_2_2_6_6_s1 o ∧ Speciman_post_2_2_6_6_s1 i o
    | .req_2_3_2_5_a_s1 i => ∃ o, m' = .res_2_3_2_5_a_s1 o ∧ Speciman_post_2_3_2_5_a_s1 i o
    | _ => m' = m

theorem trace_pre_Speciman_2_2_6_1_s1 : ∀ i : L0_2_2_6_1_s1.Input, L0_2_2_6_1_s1.Spec.pre i → Speciman_pre_2_2_6_1_s1 i := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_1_s1 Speciman_post_2_2_6_1_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_post_Speciman_2_2_6_1_s1 : ∀ (i : L0_2_2_6_1_s1.Input) (o : L0_2_2_6_1_s1.Output), L0_2_2_6_1_s1.Spec.pre i → Speciman_post_2_2_6_1_s1 i o → L0_2_2_6_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_1_s1 Speciman_post_2_2_6_1_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, L0_2_2_6_1_s1.Spec, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_pre_Speciman_2_2_6_10_s1 : ∀ i : L0_2_2_6_10_s1.Input, L0_2_2_6_10_s1.Spec.pre i → Speciman_pre_2_2_6_10_s1 i := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_10_s1 Speciman_post_2_2_6_10_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_post_Speciman_2_2_6_10_s1 : ∀ (i : L0_2_2_6_10_s1.Input) (o : L0_2_2_6_10_s1.Output), L0_2_2_6_10_s1.Spec.pre i → Speciman_post_2_2_6_10_s1 i o → L0_2_2_6_10_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_10_s1 Speciman_post_2_2_6_10_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, L0_2_2_6_10_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_pre_Speciman_2_2_6_2_s1 : ∀ i : L0_2_2_6_2_s1.Input, L0_2_2_6_2_s1.Spec.pre i → Speciman_pre_2_2_6_2_s1 i := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_2_s1 Speciman_post_2_2_6_2_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_post_Speciman_2_2_6_2_s1 : ∀ (i : L0_2_2_6_2_s1.Input) (o : L0_2_2_6_2_s1.Output), L0_2_2_6_2_s1.Spec.pre i → Speciman_post_2_2_6_2_s1 i o → L0_2_2_6_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_2_s1 Speciman_post_2_2_6_2_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, L0_2_2_6_2_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_pre_Speciman_2_2_6_3_a_s1 : ∀ i : L0_2_2_6_3_a_s1.Input, L0_2_2_6_3_a_s1.Spec.pre i → Speciman_pre_2_2_6_3_a_s1 i := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_3_a_s1 Speciman_post_2_2_6_3_a_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_post_Speciman_2_2_6_3_a_s1 : ∀ (i : L0_2_2_6_3_a_s1.Input) (o : L0_2_2_6_3_a_s1.Output), L0_2_2_6_3_a_s1.Spec.pre i → Speciman_post_2_2_6_3_a_s1 i o → L0_2_2_6_3_a_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_3_a_s1 Speciman_post_2_2_6_3_a_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, L0_2_2_6_3_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_pre_Speciman_2_2_6_6_s1 : ∀ i : L0_2_2_6_6_s1.Input, L0_2_2_6_6_s1.Spec.pre i → Speciman_pre_2_2_6_6_s1 i := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_6_s1 Speciman_post_2_2_6_6_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_post_Speciman_2_2_6_6_s1 : ∀ (i : L0_2_2_6_6_s1.Input) (o : L0_2_2_6_6_s1.Output), L0_2_2_6_6_s1.Spec.pre i → Speciman_post_2_2_6_6_s1 i o → L0_2_2_6_6_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; done)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; omega)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; decide)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1]; grind)
  | (unfold Speciman_pre_2_2_6_6_s1 Speciman_post_2_2_6_6_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1, L0_2_2_6_6_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1])

theorem trace_pre_Speciman_2_3_2_5_a_s1 : ∀ i : L0_2_3_2_5_a_s1.Input, L0_2_3_2_5_a_s1.Spec.pre i → Speciman_pre_2_3_2_5_a_s1 i := by
  intros
  first
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; done)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; omega)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; decide)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; grind)
  | (unfold Speciman_pre_2_3_2_5_a_s1 Speciman_post_2_3_2_5_a_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1])

theorem trace_post_Speciman_2_3_2_5_a_s1 : ∀ (i : L0_2_3_2_5_a_s1.Input) (o : L0_2_3_2_5_a_s1.Output), L0_2_3_2_5_a_s1.Spec.pre i → Speciman_post_2_3_2_5_a_s1 i o → L0_2_3_2_5_a_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; done)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; omega)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; decide)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1]; grind)
  | (unfold Speciman_pre_2_3_2_5_a_s1 Speciman_post_2_3_2_5_a_s1 at *; simp_all; done)
  | (simp_all [Speciman_pre_2_3_2_5_a_s1, Speciman_post_2_3_2_5_a_s1, L0_2_3_2_5_a_s1.Spec, Speciman_pre_2_2_6_1_s1, Speciman_post_2_2_6_1_s1, Speciman_pre_2_2_6_10_s1, Speciman_post_2_2_6_10_s1, Speciman_pre_2_2_6_2_s1, Speciman_post_2_2_6_2_s1, Speciman_pre_2_2_6_3_a_s1, Speciman_post_2_2_6_3_a_s1, Speciman_pre_2_2_6_6_s1, Speciman_post_2_2_6_6_s1])

-- ===== component Countermeasure =====

def Countermeasure_pre_2_2_6_9_s1 (i : L0_2_2_6_9_s1.Input) : Prop := i.specimenId ≠ 0 ∧ i.results.length > 0
def Countermeasure_post_2_2_6_9_s1 (i : L0_2_2_6_9_s1.Input) (o : L0_2_2_6_9_s1.Output) : Prop := 
  o.specimenId = i.specimenId ∧
  o.testType = i.testType ∧
  o.results = i.results ∧
  o.linked = true

def Countermeasure_pre_2_5_10_s1 (i : L0_2_5_10_s1.Input) : Prop := i.countermeasure ≠ "" ∧ i.patientID ≠ "" ∧ 0 < i.dose
def Countermeasure_post_2_5_10_s1 (i : L0_2_5_10_s1.Input) (o : L0_2_5_10_s1.Output) : Prop := o.sent = true ↔
  i.countermeasure = "vaccine" ∧ i.patientID.toList.all (fun c => c.isAlpha || c.isDigit) = true ∧ 0 < i.dose

def Countermeasure_pre_2_5_12_s1 (i : L0_2_5_12_s1.Input) : Prop := i.countermeasures.Nodup
def Countermeasure_post_2_5_12_s1 (i : L0_2_5_12_s1.Input) (o : L0_2_5_12_s1.Output) : Prop := 
  o.countermeasuresCount = i.countermeasures.length ∧ 
  o.suspectCasesCount = i.suspectCases.length ∧ 
  o.isolationsQuarantinesCount = i.isolationsQuarantines.length

def Countermeasure_pre_2_5_3_s1 (i : L0_2_5_3_s1.Input) : Prop := i.patientID ≠ 0 ∧ i.testCode ≠ "" ∧ i.send
def Countermeasure_post_2_5_3_s1 (i : L0_2_5_3_s1.Input) (o : L0_2_5_3_s1.Output) : Prop := 
  (o.sent = true ↔ i.results.isSome) ∧
  (o.sent = false ↔ i.results.isNone) ∧
  (o.sent = true → o.messageID ≠ 0)

def Countermeasure_pre_2_5_9_s1 (i : L0_2_5_9_s1.Input) : Prop := i.countermeasures.Nodup
def Countermeasure_post_2_5_9_s1 (i : L0_2_5_9_s1.Input) (o : L0_2_5_9_s1.Output) : Prop := 
  o.processed = true ∧
  (o.processed = false → o.countermeasures = i.countermeasures) ∧
  (∃ cm ∈ i.countermeasures, o.processed = true →
    o.countermeasures.contains cm ∧
    o.countermeasures.count cm = i.countermeasures.count cm)

/-- Component Countermeasure: owns 2.2.6.9/S1, 2.5.10/S1, 2.5.12/S1, 2.5.3/S1, 2.5.9/S1. -/
def CountermeasureContract : Contract SpecimanSysMsg SpecimanSysMsg where
  pre := fun m => match m with
    | .req_1_s5 i => L0_1_s5.Spec.pre i
    | .req_2_2_2_4_s1 i => L0_2_2_2_4_s1.Spec.pre i
    | .req_2_2_4_2a_s1 i => L0_2_2_4_2a_s1.Spec.pre i
    | .req_2_2_4_2b_s1 i => L0_2_2_4_2b_s1.Spec.pre i
    | .req_2_2_6_1_s1 i => L0_2_2_6_1_s1.Spec.pre i
    | .req_2_2_6_10_s1 i => L0_2_2_6_10_s1.Spec.pre i
    | .req_2_2_6_2_s1 i => L0_2_2_6_2_s1.Spec.pre i
    | .req_2_2_6_3_a_s1 i => L0_2_2_6_3_a_s1.Spec.pre i
    | .req_2_2_6_3_c_s1 i => L0_2_2_6_3_c_s1.Spec.pre i
    | .req_2_2_6_6_s1 i => L0_2_2_6_6_s1.Spec.pre i
    | .req_2_2_6_9_s1 i => Countermeasure_pre_2_2_6_9_s1 i
    | .req_2_2_9_1_s1 i => L0_2_2_9_1_s1.Spec.pre i
    | .req_2_2_9_2_s1 i => L0_2_2_9_2_s1.Spec.pre i
    | .req_2_3_1_5_s1 i => L0_2_3_1_5_s1.Spec.pre i
    | .req_2_3_1_6_s1 i => L0_2_3_1_6_s1.Spec.pre i
    | .req_2_3_2_5_a_s1 i => L0_2_3_2_5_a_s1.Spec.pre i
    | .req_2_3_3_3_s1 i => L0_2_3_3_3_s1.Spec.pre i
    | .req_2_4_1_s1 i => L0_2_4_1_s1.Spec.pre i
    | .req_2_4_11_s1 i => L0_2_4_11_s1.Spec.pre i
    | .req_2_4_3_s1 i => L0_2_4_3_s1.Spec.pre i
    | .req_2_5_10_s1 i => Countermeasure_pre_2_5_10_s1 i
    | .req_2_5_12_s1 i => Countermeasure_pre_2_5_12_s1 i
    | .req_2_5_3_s1 i => Countermeasure_pre_2_5_3_s1 i
    | .req_2_5_7_s1 i => L0_2_5_7_s1.Spec.pre i
    | .req_2_5_9_s1 i => Countermeasure_pre_2_5_9_s1 i
    | .req_2_5_s1 i => L0_2_5_s1.Spec.pre i
    | .req_2_i5 i => L0_2_i5.Spec.pre i
    | .req_2_i8 i => L0_2_i8.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_2_6_9_s1 i => ∃ o, m' = .res_2_2_6_9_s1 o ∧ Countermeasure_post_2_2_6_9_s1 i o
    | .req_2_5_10_s1 i => ∃ o, m' = .res_2_5_10_s1 o ∧ Countermeasure_post_2_5_10_s1 i o
    | .req_2_5_12_s1 i => ∃ o, m' = .res_2_5_12_s1 o ∧ Countermeasure_post_2_5_12_s1 i o
    | .req_2_5_3_s1 i => ∃ o, m' = .res_2_5_3_s1 o ∧ Countermeasure_post_2_5_3_s1 i o
    | .req_2_5_9_s1 i => ∃ o, m' = .res_2_5_9_s1 o ∧ Countermeasure_post_2_5_9_s1 i o
    | _ => m' = m

theorem trace_pre_Countermeasure_2_2_6_9_s1 : ∀ i : L0_2_2_6_9_s1.Input, L0_2_2_6_9_s1.Spec.pre i → Countermeasure_pre_2_2_6_9_s1 i := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_2_6_9_s1 Countermeasure_post_2_2_6_9_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_post_Countermeasure_2_2_6_9_s1 : ∀ (i : L0_2_2_6_9_s1.Input) (o : L0_2_2_6_9_s1.Output), L0_2_2_6_9_s1.Spec.pre i → Countermeasure_post_2_2_6_9_s1 i o → L0_2_2_6_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_2_6_9_s1 Countermeasure_post_2_2_6_9_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, L0_2_2_6_9_s1.Spec, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_pre_Countermeasure_2_5_10_s1 : ∀ i : L0_2_5_10_s1.Input, L0_2_5_10_s1.Spec.pre i → Countermeasure_pre_2_5_10_s1 i := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_5_10_s1 Countermeasure_post_2_5_10_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_post_Countermeasure_2_5_10_s1 : ∀ (i : L0_2_5_10_s1.Input) (o : L0_2_5_10_s1.Output), L0_2_5_10_s1.Spec.pre i → Countermeasure_post_2_5_10_s1 i o → L0_2_5_10_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_5_10_s1 Countermeasure_post_2_5_10_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, L0_2_5_10_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_pre_Countermeasure_2_5_12_s1 : ∀ i : L0_2_5_12_s1.Input, L0_2_5_12_s1.Spec.pre i → Countermeasure_pre_2_5_12_s1 i := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_5_12_s1 Countermeasure_post_2_5_12_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_post_Countermeasure_2_5_12_s1 : ∀ (i : L0_2_5_12_s1.Input) (o : L0_2_5_12_s1.Output), L0_2_5_12_s1.Spec.pre i → Countermeasure_post_2_5_12_s1 i o → L0_2_5_12_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_5_12_s1 Countermeasure_post_2_5_12_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, L0_2_5_12_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_pre_Countermeasure_2_5_3_s1 : ∀ i : L0_2_5_3_s1.Input, L0_2_5_3_s1.Spec.pre i → Countermeasure_pre_2_5_3_s1 i := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_5_3_s1 Countermeasure_post_2_5_3_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_post_Countermeasure_2_5_3_s1 : ∀ (i : L0_2_5_3_s1.Input) (o : L0_2_5_3_s1.Output), L0_2_5_3_s1.Spec.pre i → Countermeasure_post_2_5_3_s1 i o → L0_2_5_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1]; grind)
  | (unfold Countermeasure_pre_2_5_3_s1 Countermeasure_post_2_5_3_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1, L0_2_5_3_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1])

theorem trace_pre_Countermeasure_2_5_9_s1 : ∀ i : L0_2_5_9_s1.Input, L0_2_5_9_s1.Spec.pre i → Countermeasure_pre_2_5_9_s1 i := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; grind)
  | (unfold Countermeasure_pre_2_5_9_s1 Countermeasure_post_2_5_9_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1])

theorem trace_post_Countermeasure_2_5_9_s1 : ∀ (i : L0_2_5_9_s1.Input) (o : L0_2_5_9_s1.Output), L0_2_5_9_s1.Spec.pre i → Countermeasure_post_2_5_9_s1 i o → L0_2_5_9_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; done)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; omega)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; decide)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1]; grind)
  | (unfold Countermeasure_pre_2_5_9_s1 Countermeasure_post_2_5_9_s1 at *; simp_all; done)
  | (simp_all [Countermeasure_pre_2_5_9_s1, Countermeasure_post_2_5_9_s1, L0_2_5_9_s1.Spec, Countermeasure_pre_2_2_6_9_s1, Countermeasure_post_2_2_6_9_s1, Countermeasure_pre_2_5_10_s1, Countermeasure_post_2_5_10_s1, Countermeasure_pre_2_5_12_s1, Countermeasure_post_2_5_12_s1, Countermeasure_pre_2_5_3_s1, Countermeasure_post_2_5_3_s1])

-- ===== component Status =====

def Status_pre_2_3_1_5_s1 (i : L0_2_3_1_5_s1.Input) : Prop := i.records.Nodup
def Status_post_2_3_1_5_s1 (i : L0_2_3_1_5_s1.Input) (o : L0_2_3_1_5_s1.Output) : Prop := 
  o.updatedRecords = i.records.map (fun cr => { cr with status := i.newStatus }) ∧
  o.updatedRecords.length = i.records.length

def Status_pre_2_3_1_6_s1 (i : L0_2_3_1_6_s1.Input) : Prop := i.originalStatus ≠ "" ∧ i.newStatus ≠ ""
def Status_post_2_3_1_6_s1 (i : L0_2_3_1_6_s1.Input) (o : L0_2_3_1_6_s1.Output) : Prop := 
  o.originalStatus = i.originalStatus ∧
  o.newStatus = i.newStatus ∧
  o.statusChanges.length = 1 ∧
  o.statusChanges.contains (i.originalStatus, i.newStatus)

def Status_pre_2_3_3_3_s1 (i : L0_2_3_3_3_s1.Input) : Prop := i.caseRecords.Nodup
def Status_post_2_3_3_3_s1 (i : L0_2_3_3_3_s1.Input) (o : L0_2_3_3_3_s1.Output) : Prop := 
  o.newContacts.length = i.caseRecords.length ∧
  ∀ c ∈ i.caseRecords, ∃ nc ∈ o.newContacts, nc.name = c.name ∧ nc.contactType = c.contactType

def Status_pre_2_i8 (i : L0_2_i8.Input) : Prop := i.data ≠ "" ∧ i.systemStatus ≠ ""
def Status_post_2_i8 (i : L0_2_i8.Input) (o : L0_2_i8.Output) : Prop := 
  o.dataProtected = true ∧ (o.systemAvailable ↔ i.systemStatus = "active") ∧ o.contingencyPlan = true

/-- Component Status: owns 2.3.1.5/S1, 2.3.1.6/S1, 2.3.3.3/S1, 2/I8. -/
def StatusContract : Contract SpecimanSysMsg SpecimanSysMsg where
  pre := fun m => match m with
    | .req_1_s5 i => L0_1_s5.Spec.pre i
    | .req_2_2_2_4_s1 i => L0_2_2_2_4_s1.Spec.pre i
    | .req_2_2_4_2a_s1 i => L0_2_2_4_2a_s1.Spec.pre i
    | .req_2_2_4_2b_s1 i => L0_2_2_4_2b_s1.Spec.pre i
    | .req_2_2_6_1_s1 i => L0_2_2_6_1_s1.Spec.pre i
    | .req_2_2_6_10_s1 i => L0_2_2_6_10_s1.Spec.pre i
    | .req_2_2_6_2_s1 i => L0_2_2_6_2_s1.Spec.pre i
    | .req_2_2_6_3_a_s1 i => L0_2_2_6_3_a_s1.Spec.pre i
    | .req_2_2_6_3_c_s1 i => L0_2_2_6_3_c_s1.Spec.pre i
    | .req_2_2_6_6_s1 i => L0_2_2_6_6_s1.Spec.pre i
    | .req_2_2_6_9_s1 i => L0_2_2_6_9_s1.Spec.pre i
    | .req_2_2_9_1_s1 i => L0_2_2_9_1_s1.Spec.pre i
    | .req_2_2_9_2_s1 i => L0_2_2_9_2_s1.Spec.pre i
    | .req_2_3_1_5_s1 i => Status_pre_2_3_1_5_s1 i
    | .req_2_3_1_6_s1 i => Status_pre_2_3_1_6_s1 i
    | .req_2_3_2_5_a_s1 i => L0_2_3_2_5_a_s1.Spec.pre i
    | .req_2_3_3_3_s1 i => Status_pre_2_3_3_3_s1 i
    | .req_2_4_1_s1 i => L0_2_4_1_s1.Spec.pre i
    | .req_2_4_11_s1 i => L0_2_4_11_s1.Spec.pre i
    | .req_2_4_3_s1 i => L0_2_4_3_s1.Spec.pre i
    | .req_2_5_10_s1 i => L0_2_5_10_s1.Spec.pre i
    | .req_2_5_12_s1 i => L0_2_5_12_s1.Spec.pre i
    | .req_2_5_3_s1 i => L0_2_5_3_s1.Spec.pre i
    | .req_2_5_7_s1 i => L0_2_5_7_s1.Spec.pre i
    | .req_2_5_9_s1 i => L0_2_5_9_s1.Spec.pre i
    | .req_2_5_s1 i => L0_2_5_s1.Spec.pre i
    | .req_2_i5 i => L0_2_i5.Spec.pre i
    | .req_2_i8 i => Status_pre_2_i8 i
    | _ => True
  post := fun m m' => match m with
    | .req_2_3_1_5_s1 i => ∃ o, m' = .res_2_3_1_5_s1 o ∧ Status_post_2_3_1_5_s1 i o
    | .req_2_3_1_6_s1 i => ∃ o, m' = .res_2_3_1_6_s1 o ∧ Status_post_2_3_1_6_s1 i o
    | .req_2_3_3_3_s1 i => ∃ o, m' = .res_2_3_3_3_s1 o ∧ Status_post_2_3_3_3_s1 i o
    | .req_2_i8 i => ∃ o, m' = .res_2_i8 o ∧ Status_post_2_i8 i o
    | _ => m' = m

theorem trace_pre_Status_2_3_1_5_s1 : ∀ i : L0_2_3_1_5_s1.Input, L0_2_3_1_5_s1.Spec.pre i → Status_pre_2_3_1_5_s1 i := by
  intros
  first
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; done)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; omega)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; decide)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; grind)
  | (unfold Status_pre_2_3_1_5_s1 Status_post_2_3_1_5_s1 at *; simp_all; done)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8])

theorem trace_post_Status_2_3_1_5_s1 : ∀ (i : L0_2_3_1_5_s1.Input) (o : L0_2_3_1_5_s1.Output), L0_2_3_1_5_s1.Spec.pre i → Status_post_2_3_1_5_s1 i o → L0_2_3_1_5_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; done)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; omega)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; decide)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; grind)
  | (unfold Status_pre_2_3_1_5_s1 Status_post_2_3_1_5_s1 at *; simp_all; done)
  | (simp_all [Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, L0_2_3_1_5_s1.Spec, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8])

theorem trace_pre_Status_2_3_1_6_s1 : ∀ i : L0_2_3_1_6_s1.Input, L0_2_3_1_6_s1.Spec.pre i → Status_pre_2_3_1_6_s1 i := by
  intros
  first
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; done)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; omega)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; decide)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; grind)
  | (unfold Status_pre_2_3_1_6_s1 Status_post_2_3_1_6_s1 at *; simp_all; done)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8])

theorem trace_post_Status_2_3_1_6_s1 : ∀ (i : L0_2_3_1_6_s1.Input) (o : L0_2_3_1_6_s1.Output), L0_2_3_1_6_s1.Spec.pre i → Status_post_2_3_1_6_s1 i o → L0_2_3_1_6_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; done)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; omega)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; decide)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8]; grind)
  | (unfold Status_pre_2_3_1_6_s1 Status_post_2_3_1_6_s1 at *; simp_all; done)
  | (simp_all [Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, L0_2_3_1_6_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, Status_pre_2_i8, Status_post_2_i8])

theorem trace_pre_Status_2_3_3_3_s1 : ∀ i : L0_2_3_3_3_s1.Input, L0_2_3_3_3_s1.Spec.pre i → Status_pre_2_3_3_3_s1 i := by
  intros
  first
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; done)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; omega)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; decide)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; grind)
  | (unfold Status_pre_2_3_3_3_s1 Status_post_2_3_3_3_s1 at *; simp_all; done)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8])

theorem trace_post_Status_2_3_3_3_s1 : ∀ (i : L0_2_3_3_3_s1.Input) (o : L0_2_3_3_3_s1.Output), L0_2_3_3_3_s1.Spec.pre i → Status_post_2_3_3_3_s1 i o → L0_2_3_3_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; done)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; omega)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; decide)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8]; grind)
  | (unfold Status_pre_2_3_3_3_s1 Status_post_2_3_3_3_s1 at *; simp_all; done)
  | (simp_all [Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1, L0_2_3_3_3_s1.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_i8, Status_post_2_i8])

theorem trace_pre_Status_2_i8 : ∀ i : L0_2_i8.Input, L0_2_i8.Spec.pre i → Status_pre_2_i8 i := by
  intros
  first
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; done)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; omega)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; decide)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; grind)
  | (unfold Status_pre_2_i8 Status_post_2_i8 at *; simp_all; done)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1])

theorem trace_post_Status_2_i8 : ∀ (i : L0_2_i8.Input) (o : L0_2_i8.Output), L0_2_i8.Spec.pre i → Status_post_2_i8 i o → L0_2_i8.Spec.post i o := by
  intros
  first
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; done)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; omega)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; decide)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1]; grind)
  | (unfold Status_pre_2_i8 Status_post_2_i8 at *; simp_all; done)
  | (simp_all [Status_pre_2_i8, Status_post_2_i8, L0_2_i8.Spec, Status_pre_2_3_1_5_s1, Status_post_2_3_1_5_s1, Status_pre_2_3_1_6_s1, Status_post_2_3_1_6_s1, Status_pre_2_3_3_3_s1, Status_post_2_3_3_3_s1])

-- ===== component Activity =====

def Activity_pre_2_2_9_1_s1 (i : L0_2_2_9_1_s1.Input) : Prop := i.date ≠ "" ∧ i.time ≠ "" ∧ i.activity ≠ "" ∧ i.initiator ≠ "" ∧ i.contact ≠ ""
def Activity_post_2_2_9_1_s1 (i : L0_2_2_9_1_s1.Input) (o : L0_2_2_9_1_s1.Output) : Prop := o.logged = true ∧
                     (if i.date = "" then o.date = "N/A" else o.date = i.date) ∧
                     (if i.time = "" then o.time = "N/A" else o.time = i.time) ∧
                     (if i.activity = "" then o.activity = "N/A" else o.activity = i.activity) ∧
                     (if i.initiator = "" then o.initiator = "N/A" else o.initiator = i.initiator) ∧
                     (if i.contact = "" then o.contact = "N/A" else o.contact = i.contact)

def Activity_pre_2_2_9_2_s1 (i : L0_2_2_9_2_s1.Input) : Prop := i.activities.Nodup ∧ i.activities.all (fun a => a.investigator ≠ "" ∧ a.action ≠ "" ∧ 0 < a.timestamp)
def Activity_post_2_2_9_2_s1 (i : L0_2_2_9_2_s1.Input) (o : L0_2_2_9_2_s1.Output) : Prop := o.activities = i.activities ∧ o.activities.Nodup ∧ o.activities.all (fun a => a.investigator ≠ "" ∧ a.action ≠ "" ∧ 0 < a.timestamp)

def Activity_pre_2_4_11_s1 (i : L0_2_4_11_s1.Input) : Prop := i.events.Nodup
def Activity_post_2_4_11_s1 (i : L0_2_4_11_s1.Input) (o : L0_2_4_11_s1.Output) : Prop := 
  o.aggregated.length = i.events.length ∧
  (∀ e ∈ i.events, ∃ a ∈ o.aggregated, a.date = e.date ∧
   a.location = e.location ∧ a.severity = e.severity ∧
   a.num_cases = e.num_cases)

def Activity_pre_2_4_3_s1 (i : L0_2_4_3_s1.Input) : Prop := i.dynamicData.Nodup ∧ i.lineLists.Nodup ∧ i.activityLogs.Nodup ∧ i.aggregateData.Nodup ∧ i.callbackLists.Nodup
def Activity_post_2_4_3_s1 (i : L0_2_4_3_s1.Input) (o : L0_2_4_3_s1.Output) : Prop := o.dataDictionary = i.dynamicData ∧ o.lineList = i.lineLists ∧ o.activityLog = i.activityLogs ∧ o.aggregateData = i.aggregateData ∧ o.callbackList = i.callbackLists

/-- Component Activity: owns 2.2.9.1/S1, 2.2.9.2/S1, 2.4.11/S1, 2.4.3/S1. -/
def ActivityContract : Contract SpecimanSysMsg SpecimanSysMsg where
  pre := fun m => match m with
    | .req_1_s5 i => L0_1_s5.Spec.pre i
    | .req_2_2_2_4_s1 i => L0_2_2_2_4_s1.Spec.pre i
    | .req_2_2_4_2a_s1 i => L0_2_2_4_2a_s1.Spec.pre i
    | .req_2_2_4_2b_s1 i => L0_2_2_4_2b_s1.Spec.pre i
    | .req_2_2_6_1_s1 i => L0_2_2_6_1_s1.Spec.pre i
    | .req_2_2_6_10_s1 i => L0_2_2_6_10_s1.Spec.pre i
    | .req_2_2_6_2_s1 i => L0_2_2_6_2_s1.Spec.pre i
    | .req_2_2_6_3_a_s1 i => L0_2_2_6_3_a_s1.Spec.pre i
    | .req_2_2_6_3_c_s1 i => L0_2_2_6_3_c_s1.Spec.pre i
    | .req_2_2_6_6_s1 i => L0_2_2_6_6_s1.Spec.pre i
    | .req_2_2_6_9_s1 i => L0_2_2_6_9_s1.Spec.pre i
    | .req_2_2_9_1_s1 i => Activity_pre_2_2_9_1_s1 i
    | .req_2_2_9_2_s1 i => Activity_pre_2_2_9_2_s1 i
    | .req_2_3_1_5_s1 i => L0_2_3_1_5_s1.Spec.pre i
    | .req_2_3_1_6_s1 i => L0_2_3_1_6_s1.Spec.pre i
    | .req_2_3_2_5_a_s1 i => L0_2_3_2_5_a_s1.Spec.pre i
    | .req_2_3_3_3_s1 i => L0_2_3_3_3_s1.Spec.pre i
    | .req_2_4_1_s1 i => L0_2_4_1_s1.Spec.pre i
    | .req_2_4_11_s1 i => Activity_pre_2_4_11_s1 i
    | .req_2_4_3_s1 i => Activity_pre_2_4_3_s1 i
    | .req_2_5_10_s1 i => L0_2_5_10_s1.Spec.pre i
    | .req_2_5_12_s1 i => L0_2_5_12_s1.Spec.pre i
    | .req_2_5_3_s1 i => L0_2_5_3_s1.Spec.pre i
    | .req_2_5_7_s1 i => L0_2_5_7_s1.Spec.pre i
    | .req_2_5_9_s1 i => L0_2_5_9_s1.Spec.pre i
    | .req_2_5_s1 i => L0_2_5_s1.Spec.pre i
    | .req_2_i5 i => L0_2_i5.Spec.pre i
    | .req_2_i8 i => L0_2_i8.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_2_9_1_s1 i => ∃ o, m' = .res_2_2_9_1_s1 o ∧ Activity_post_2_2_9_1_s1 i o
    | .req_2_2_9_2_s1 i => ∃ o, m' = .res_2_2_9_2_s1 o ∧ Activity_post_2_2_9_2_s1 i o
    | .req_2_4_11_s1 i => ∃ o, m' = .res_2_4_11_s1 o ∧ Activity_post_2_4_11_s1 i o
    | .req_2_4_3_s1 i => ∃ o, m' = .res_2_4_3_s1 o ∧ Activity_post_2_4_3_s1 i o
    | _ => m' = m

theorem trace_pre_Activity_2_2_9_1_s1 : ∀ i : L0_2_2_9_1_s1.Input, L0_2_2_9_1_s1.Spec.pre i → Activity_pre_2_2_9_1_s1 i := by
  intros
  first
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; done)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; omega)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; decide)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; grind)
  | (unfold Activity_pre_2_2_9_1_s1 Activity_post_2_2_9_1_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1])

theorem trace_post_Activity_2_2_9_1_s1 : ∀ (i : L0_2_2_9_1_s1.Input) (o : L0_2_2_9_1_s1.Output), L0_2_2_9_1_s1.Spec.pre i → Activity_post_2_2_9_1_s1 i o → L0_2_2_9_1_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; done)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; omega)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; decide)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; grind)
  | (unfold Activity_pre_2_2_9_1_s1 Activity_post_2_2_9_1_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, L0_2_2_9_1_s1.Spec, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1])

theorem trace_pre_Activity_2_2_9_2_s1 : ∀ i : L0_2_2_9_2_s1.Input, L0_2_2_9_2_s1.Spec.pre i → Activity_pre_2_2_9_2_s1 i := by
  intros
  first
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; done)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; omega)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; decide)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; grind)
  | (unfold Activity_pre_2_2_9_2_s1 Activity_post_2_2_9_2_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity])

theorem trace_post_Activity_2_2_9_2_s1 : ∀ (i : L0_2_2_9_2_s1.Input) (o : L0_2_2_9_2_s1.Output), L0_2_2_9_2_s1.Spec.pre i → Activity_post_2_2_9_2_s1 i o → L0_2_2_9_2_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; done)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; omega)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; decide)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity]; grind)
  | (unfold Activity_pre_2_2_9_2_s1 Activity_post_2_2_9_2_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, L0_2_2_9_2_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_2_9_2_s1.UniqueActivity])

theorem trace_pre_Activity_2_4_11_s1 : ∀ i : L0_2_4_11_s1.Input, L0_2_4_11_s1.Spec.pre i → Activity_pre_2_4_11_s1 i := by
  intros
  first
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; done)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; omega)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; decide)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; grind)
  | (unfold Activity_pre_2_4_11_s1 Activity_post_2_4_11_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1])

theorem trace_post_Activity_2_4_11_s1 : ∀ (i : L0_2_4_11_s1.Input) (o : L0_2_4_11_s1.Output), L0_2_4_11_s1.Spec.pre i → Activity_post_2_4_11_s1 i o → L0_2_4_11_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; done)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; omega)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; decide)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1]; grind)
  | (unfold Activity_pre_2_4_11_s1 Activity_post_2_4_11_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1, L0_2_4_11_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1])

theorem trace_pre_Activity_2_4_3_s1 : ∀ i : L0_2_4_3_s1.Input, L0_2_4_3_s1.Spec.pre i → Activity_pre_2_4_3_s1 i := by
  intros
  first
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; done)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; omega)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; decide)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; grind)
  | (unfold Activity_pre_2_4_3_s1 Activity_post_2_4_3_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1])

theorem trace_post_Activity_2_4_3_s1 : ∀ (i : L0_2_4_3_s1.Input) (o : L0_2_4_3_s1.Output), L0_2_4_3_s1.Spec.pre i → Activity_post_2_4_3_s1 i o → L0_2_4_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; done)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; omega)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; decide)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1]; grind)
  | (unfold Activity_pre_2_4_3_s1 Activity_post_2_4_3_s1 at *; simp_all; done)
  | (simp_all [Activity_pre_2_4_3_s1, Activity_post_2_4_3_s1, L0_2_4_3_s1.Spec, Activity_pre_2_2_9_1_s1, Activity_post_2_2_9_1_s1, Activity_pre_2_2_9_2_s1, Activity_post_2_2_9_2_s1, Activity_pre_2_4_11_s1, Activity_post_2_4_11_s1])

-- ===== component Case =====

def Case_pre_2_2_4_2a_s1 (i : L0_2_2_4_2a_s1.Input) : Prop := 
  i.caseId ≠ "" ∧
  i.suspectedAgent ≠ "" ∧
  i.diagnosis ≠ "" ∧
  i.healthStatus ≠ "" ∧
  i.caseStatus ≠ "" ∧
  i.investigationDates.Nodup ∧
  i.investigationDates.all (fun d => d ≠ "") ∧
  i.clinicalHistory ≠ "" ∧
  i.symptomOnset ≠ "" ∧
  i.epidemiologicalLinks.Nodup ∧
  i.epidemiologicalLinks.all (fun l => l ≠ "") ∧
  i.priority ≠ ""

def Case_post_2_2_4_2a_s1 (i : L0_2_2_4_2a_s1.Input) (o : L0_2_2_4_2a_s1.Output) : Prop := 
  o.caseId = i.caseId ∧
  o.jurisdiction = i.jurisdiction ∧
  o.suspectedAgent = i.suspectedAgent ∧
  o.diagnosis = i.diagnosis ∧
  o.healthStatus = i.healthStatus ∧
  o.caseStatus = i.caseStatus ∧
  o.investigationDates = i.investigationDates ∧
  o.clinicalHistory = i.clinicalHistory ∧
  o.symptomOnset = i.symptomOnset ∧
  o.epidemiologicalLinks = i.epidemiologicalLinks ∧
  o.priority = i.priority ∧
  ¬ (∃ a ∈ i.investigationDates, a = "") ∧
  ¬ (∃ a ∈ i.epidemiologicalLinks, a = "")

def Case_pre_2_2_4_2b_s1 (i : L0_2_2_4_2b_s1.Input) : Prop := i.eventId > 0
def Case_post_2_2_4_2b_s1 (i : L0_2_2_4_2b_s1.Input) (o : L0_2_2_4_2b_s1.Output) : Prop := o.diagnosis = i.newDiagnosis ∧ o.eventId = i.eventId

def Case_pre_2_2_6_3_c_s1 (i : L0_2_2_6_3_c_s1.Input) : Prop := i.lotNumber ≠ "" ∧ i.batchNumber ≠ "" ∧ i.manufacturer ≠ "" ∧ i.shippingInvoice ≠ "" ∧ i.temperature ≥ 10 ∧ i.sampleType ≠ "" ∧ i.storageCondition ≠ ""
def Case_post_2_2_6_3_c_s1 (i : L0_2_2_6_3_c_s1.Input) (o : L0_2_2_6_3_c_s1.Output) : Prop := o.lotNumber = i.lotNumber ∧ o.batchNumber = i.batchNumber ∧ o.manufacturer = i.manufacturer ∧ o.shippingInvoice = i.shippingInvoice ∧ o.temperature = i.temperature ∧ o.sampleType = i.sampleType ∧ o.storageCondition = i.storageCondition

def Case_pre_2_5_7_s1 (i : L0_2_5_7_s1.Input) : Prop := i.cases.length > 0
def Case_post_2_5_7_s1 (i : L0_2_5_7_s1.Input) (o : L0_2_5_7_s1.Output) : Prop := 
  o.cases.length = i.cases.length ∧
  ∀ c ∈ i.cases, c ∈ o.cases ∧
  (c.classification = "confirmed" ∨
   c.classification = "probable" ∨
   c.classification = "suspect" ∨
   c.classification = "other" ∨
   c.classification = "unclassified")

/-- Component Case: owns 2.2.4.2a/S1, 2.2.4.2b/S1, 2.2.6.3.c/S1, 2.5.7/S1. -/
def CaseContract : Contract SpecimanSysMsg SpecimanSysMsg where
  pre := fun m => match m with
    | .req_1_s5 i => L0_1_s5.Spec.pre i
    | .req_2_2_2_4_s1 i => L0_2_2_2_4_s1.Spec.pre i
    | .req_2_2_4_2a_s1 i => Case_pre_2_2_4_2a_s1 i
    | .req_2_2_4_2b_s1 i => Case_pre_2_2_4_2b_s1 i
    | .req_2_2_6_1_s1 i => L0_2_2_6_1_s1.Spec.pre i
    | .req_2_2_6_10_s1 i => L0_2_2_6_10_s1.Spec.pre i
    | .req_2_2_6_2_s1 i => L0_2_2_6_2_s1.Spec.pre i
    | .req_2_2_6_3_a_s1 i => L0_2_2_6_3_a_s1.Spec.pre i
    | .req_2_2_6_3_c_s1 i => Case_pre_2_2_6_3_c_s1 i
    | .req_2_2_6_6_s1 i => L0_2_2_6_6_s1.Spec.pre i
    | .req_2_2_6_9_s1 i => L0_2_2_6_9_s1.Spec.pre i
    | .req_2_2_9_1_s1 i => L0_2_2_9_1_s1.Spec.pre i
    | .req_2_2_9_2_s1 i => L0_2_2_9_2_s1.Spec.pre i
    | .req_2_3_1_5_s1 i => L0_2_3_1_5_s1.Spec.pre i
    | .req_2_3_1_6_s1 i => L0_2_3_1_6_s1.Spec.pre i
    | .req_2_3_2_5_a_s1 i => L0_2_3_2_5_a_s1.Spec.pre i
    | .req_2_3_3_3_s1 i => L0_2_3_3_3_s1.Spec.pre i
    | .req_2_4_1_s1 i => L0_2_4_1_s1.Spec.pre i
    | .req_2_4_11_s1 i => L0_2_4_11_s1.Spec.pre i
    | .req_2_4_3_s1 i => L0_2_4_3_s1.Spec.pre i
    | .req_2_5_10_s1 i => L0_2_5_10_s1.Spec.pre i
    | .req_2_5_12_s1 i => L0_2_5_12_s1.Spec.pre i
    | .req_2_5_3_s1 i => L0_2_5_3_s1.Spec.pre i
    | .req_2_5_7_s1 i => Case_pre_2_5_7_s1 i
    | .req_2_5_9_s1 i => L0_2_5_9_s1.Spec.pre i
    | .req_2_5_s1 i => L0_2_5_s1.Spec.pre i
    | .req_2_i5 i => L0_2_i5.Spec.pre i
    | .req_2_i8 i => L0_2_i8.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_2_2_4_2a_s1 i => ∃ o, m' = .res_2_2_4_2a_s1 o ∧ Case_post_2_2_4_2a_s1 i o
    | .req_2_2_4_2b_s1 i => ∃ o, m' = .res_2_2_4_2b_s1 o ∧ Case_post_2_2_4_2b_s1 i o
    | .req_2_2_6_3_c_s1 i => ∃ o, m' = .res_2_2_6_3_c_s1 o ∧ Case_post_2_2_6_3_c_s1 i o
    | .req_2_5_7_s1 i => ∃ o, m' = .res_2_5_7_s1 o ∧ Case_post_2_5_7_s1 i o
    | _ => m' = m

theorem trace_pre_Case_2_2_4_2a_s1 : ∀ i : L0_2_2_4_2a_s1.Input, L0_2_2_4_2a_s1.Spec.pre i → Case_pre_2_2_4_2a_s1 i := by
  intros
  first
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; done)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; omega)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; decide)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; grind)
  | (unfold Case_pre_2_2_4_2a_s1 Case_post_2_2_4_2a_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1])

theorem trace_post_Case_2_2_4_2a_s1 : ∀ (i : L0_2_2_4_2a_s1.Input) (o : L0_2_2_4_2a_s1.Output), L0_2_2_4_2a_s1.Spec.pre i → Case_post_2_2_4_2a_s1 i o → L0_2_2_4_2a_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; done)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; omega)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; decide)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; grind)
  | (unfold Case_pre_2_2_4_2a_s1 Case_post_2_2_4_2a_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, L0_2_2_4_2a_s1.Spec, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1])

theorem trace_pre_Case_2_2_4_2b_s1 : ∀ i : L0_2_2_4_2b_s1.Input, L0_2_2_4_2b_s1.Spec.pre i → Case_pre_2_2_4_2b_s1 i := by
  intros
  first
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; done)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; omega)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; decide)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; grind)
  | (unfold Case_pre_2_2_4_2b_s1 Case_post_2_2_4_2b_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1])

theorem trace_post_Case_2_2_4_2b_s1 : ∀ (i : L0_2_2_4_2b_s1.Input) (o : L0_2_2_4_2b_s1.Output), L0_2_2_4_2b_s1.Spec.pre i → Case_post_2_2_4_2b_s1 i o → L0_2_2_4_2b_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; done)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; omega)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; decide)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; grind)
  | (unfold Case_pre_2_2_4_2b_s1 Case_post_2_2_4_2b_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, L0_2_2_4_2b_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1])

theorem trace_pre_Case_2_2_6_3_c_s1 : ∀ i : L0_2_2_6_3_c_s1.Input, L0_2_2_6_3_c_s1.Spec.pre i → Case_pre_2_2_6_3_c_s1 i := by
  intros
  first
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; done)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; omega)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; decide)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; grind)
  | (unfold Case_pre_2_2_6_3_c_s1 Case_post_2_2_6_3_c_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1])

theorem trace_post_Case_2_2_6_3_c_s1 : ∀ (i : L0_2_2_6_3_c_s1.Input) (o : L0_2_2_6_3_c_s1.Output), L0_2_2_6_3_c_s1.Spec.pre i → Case_post_2_2_6_3_c_s1 i o → L0_2_2_6_3_c_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; done)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; omega)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; decide)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1]; grind)
  | (unfold Case_pre_2_2_6_3_c_s1 Case_post_2_2_6_3_c_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1, L0_2_2_6_3_c_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_5_7_s1, Case_post_2_5_7_s1])

theorem trace_pre_Case_2_5_7_s1 : ∀ i : L0_2_5_7_s1.Input, L0_2_5_7_s1.Spec.pre i → Case_pre_2_5_7_s1 i := by
  intros
  first
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; done)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; omega)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; decide)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; grind)
  | (unfold Case_pre_2_5_7_s1 Case_post_2_5_7_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1])

theorem trace_post_Case_2_5_7_s1 : ∀ (i : L0_2_5_7_s1.Input) (o : L0_2_5_7_s1.Output), L0_2_5_7_s1.Spec.pre i → Case_post_2_5_7_s1 i o → L0_2_5_7_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; done)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; omega)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; decide)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1]; grind)
  | (unfold Case_pre_2_5_7_s1 Case_post_2_5_7_s1 at *; simp_all; done)
  | (simp_all [Case_pre_2_5_7_s1, Case_post_2_5_7_s1, L0_2_5_7_s1.Spec, Case_pre_2_2_4_2a_s1, Case_post_2_2_4_2a_s1, Case_pre_2_2_4_2b_s1, Case_post_2_2_4_2b_s1, Case_pre_2_2_6_3_c_s1, Case_post_2_2_6_3_c_s1])

theorem po1_Object_Speciman : Contract.Compatible ObjectContract SpecimanContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_s5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_s5 o => cases hpost; exact trivial
  | req_2_2_2_4_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_2_4_s1 o => cases hpost; exact trivial
  | req_2_2_4_2a_s1 i => cases hpost; exact hpre
  | res_2_2_4_2a_s1 o => cases hpost; exact trivial
  | req_2_2_4_2b_s1 i => cases hpost; exact hpre
  | res_2_2_4_2b_s1 o => cases hpost; exact trivial
  | req_2_2_6_1_s1 i => cases hpost; exact trace_pre_Speciman_2_2_6_1_s1 i hpre
  | res_2_2_6_1_s1 o => cases hpost; exact trivial
  | req_2_2_6_10_s1 i => cases hpost; exact trace_pre_Speciman_2_2_6_10_s1 i hpre
  | res_2_2_6_10_s1 o => cases hpost; exact trivial
  | req_2_2_6_2_s1 i => cases hpost; exact trace_pre_Speciman_2_2_6_2_s1 i hpre
  | res_2_2_6_2_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_a_s1 i => cases hpost; exact trace_pre_Speciman_2_2_6_3_a_s1 i hpre
  | res_2_2_6_3_a_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_c_s1 i => cases hpost; exact hpre
  | res_2_2_6_3_c_s1 o => cases hpost; exact trivial
  | req_2_2_6_6_s1 i => cases hpost; exact trace_pre_Speciman_2_2_6_6_s1 i hpre
  | res_2_2_6_6_s1 o => cases hpost; exact trivial
  | req_2_2_6_9_s1 i => cases hpost; exact hpre
  | res_2_2_6_9_s1 o => cases hpost; exact trivial
  | req_2_2_9_1_s1 i => cases hpost; exact hpre
  | res_2_2_9_1_s1 o => cases hpost; exact trivial
  | req_2_2_9_2_s1 i => cases hpost; exact hpre
  | res_2_2_9_2_s1 o => cases hpost; exact trivial
  | req_2_3_1_5_s1 i => cases hpost; exact hpre
  | res_2_3_1_5_s1 o => cases hpost; exact trivial
  | req_2_3_1_6_s1 i => cases hpost; exact hpre
  | res_2_3_1_6_s1 o => cases hpost; exact trivial
  | req_2_3_2_5_a_s1 i => cases hpost; exact trace_pre_Speciman_2_3_2_5_a_s1 i hpre
  | res_2_3_2_5_a_s1 o => cases hpost; exact trivial
  | req_2_3_3_3_s1 i => cases hpost; exact hpre
  | res_2_3_3_3_s1 o => cases hpost; exact trivial
  | req_2_4_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_4_1_s1 o => cases hpost; exact trivial
  | req_2_4_11_s1 i => cases hpost; exact hpre
  | res_2_4_11_s1 o => cases hpost; exact trivial
  | req_2_4_3_s1 i => cases hpost; exact hpre
  | res_2_4_3_s1 o => cases hpost; exact trivial
  | req_2_5_10_s1 i => cases hpost; exact hpre
  | res_2_5_10_s1 o => cases hpost; exact trivial
  | req_2_5_12_s1 i => cases hpost; exact hpre
  | res_2_5_12_s1 o => cases hpost; exact trivial
  | req_2_5_3_s1 i => cases hpost; exact hpre
  | res_2_5_3_s1 o => cases hpost; exact trivial
  | req_2_5_7_s1 i => cases hpost; exact hpre
  | res_2_5_7_s1 o => cases hpost; exact trivial
  | req_2_5_9_s1 i => cases hpost; exact hpre
  | res_2_5_9_s1 o => cases hpost; exact trivial
  | req_2_5_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_5_s1 o => cases hpost; exact trivial
  | req_2_i5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_i5 o => cases hpost; exact trivial
  | req_2_i8 i => cases hpost; exact hpre
  | res_2_i8 o => cases hpost; exact trivial

theorem po1_Speciman_Countermeasure : Contract.Compatible SpecimanContract CountermeasureContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_s5 i => cases hpost; exact hpre
  | res_1_s5 o => cases hpost; exact trivial
  | req_2_2_2_4_s1 i => cases hpost; exact hpre
  | res_2_2_2_4_s1 o => cases hpost; exact trivial
  | req_2_2_4_2a_s1 i => cases hpost; exact hpre
  | res_2_2_4_2a_s1 o => cases hpost; exact trivial
  | req_2_2_4_2b_s1 i => cases hpost; exact hpre
  | res_2_2_4_2b_s1 o => cases hpost; exact trivial
  | req_2_2_6_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_6_1_s1 o => cases hpost; exact trivial
  | req_2_2_6_10_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_6_10_s1 o => cases hpost; exact trivial
  | req_2_2_6_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_6_2_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_a_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_6_3_a_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_c_s1 i => cases hpost; exact hpre
  | res_2_2_6_3_c_s1 o => cases hpost; exact trivial
  | req_2_2_6_6_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_6_6_s1 o => cases hpost; exact trivial
  | req_2_2_6_9_s1 i => cases hpost; exact trace_pre_Countermeasure_2_2_6_9_s1 i hpre
  | res_2_2_6_9_s1 o => cases hpost; exact trivial
  | req_2_2_9_1_s1 i => cases hpost; exact hpre
  | res_2_2_9_1_s1 o => cases hpost; exact trivial
  | req_2_2_9_2_s1 i => cases hpost; exact hpre
  | res_2_2_9_2_s1 o => cases hpost; exact trivial
  | req_2_3_1_5_s1 i => cases hpost; exact hpre
  | res_2_3_1_5_s1 o => cases hpost; exact trivial
  | req_2_3_1_6_s1 i => cases hpost; exact hpre
  | res_2_3_1_6_s1 o => cases hpost; exact trivial
  | req_2_3_2_5_a_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_3_2_5_a_s1 o => cases hpost; exact trivial
  | req_2_3_3_3_s1 i => cases hpost; exact hpre
  | res_2_3_3_3_s1 o => cases hpost; exact trivial
  | req_2_4_1_s1 i => cases hpost; exact hpre
  | res_2_4_1_s1 o => cases hpost; exact trivial
  | req_2_4_11_s1 i => cases hpost; exact hpre
  | res_2_4_11_s1 o => cases hpost; exact trivial
  | req_2_4_3_s1 i => cases hpost; exact hpre
  | res_2_4_3_s1 o => cases hpost; exact trivial
  | req_2_5_10_s1 i => cases hpost; exact trace_pre_Countermeasure_2_5_10_s1 i hpre
  | res_2_5_10_s1 o => cases hpost; exact trivial
  | req_2_5_12_s1 i => cases hpost; exact trace_pre_Countermeasure_2_5_12_s1 i hpre
  | res_2_5_12_s1 o => cases hpost; exact trivial
  | req_2_5_3_s1 i => cases hpost; exact trace_pre_Countermeasure_2_5_3_s1 i hpre
  | res_2_5_3_s1 o => cases hpost; exact trivial
  | req_2_5_7_s1 i => cases hpost; exact hpre
  | res_2_5_7_s1 o => cases hpost; exact trivial
  | req_2_5_9_s1 i => cases hpost; exact trace_pre_Countermeasure_2_5_9_s1 i hpre
  | res_2_5_9_s1 o => cases hpost; exact trivial
  | req_2_5_s1 i => cases hpost; exact hpre
  | res_2_5_s1 o => cases hpost; exact trivial
  | req_2_i5 i => cases hpost; exact hpre
  | res_2_i5 o => cases hpost; exact trivial
  | req_2_i8 i => cases hpost; exact hpre
  | res_2_i8 o => cases hpost; exact trivial

theorem po1_Countermeasure_Status : Contract.Compatible CountermeasureContract StatusContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_s5 i => cases hpost; exact hpre
  | res_1_s5 o => cases hpost; exact trivial
  | req_2_2_2_4_s1 i => cases hpost; exact hpre
  | res_2_2_2_4_s1 o => cases hpost; exact trivial
  | req_2_2_4_2a_s1 i => cases hpost; exact hpre
  | res_2_2_4_2a_s1 o => cases hpost; exact trivial
  | req_2_2_4_2b_s1 i => cases hpost; exact hpre
  | res_2_2_4_2b_s1 o => cases hpost; exact trivial
  | req_2_2_6_1_s1 i => cases hpost; exact hpre
  | res_2_2_6_1_s1 o => cases hpost; exact trivial
  | req_2_2_6_10_s1 i => cases hpost; exact hpre
  | res_2_2_6_10_s1 o => cases hpost; exact trivial
  | req_2_2_6_2_s1 i => cases hpost; exact hpre
  | res_2_2_6_2_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_a_s1 i => cases hpost; exact hpre
  | res_2_2_6_3_a_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_c_s1 i => cases hpost; exact hpre
  | res_2_2_6_3_c_s1 o => cases hpost; exact trivial
  | req_2_2_6_6_s1 i => cases hpost; exact hpre
  | res_2_2_6_6_s1 o => cases hpost; exact trivial
  | req_2_2_6_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_6_9_s1 o => cases hpost; exact trivial
  | req_2_2_9_1_s1 i => cases hpost; exact hpre
  | res_2_2_9_1_s1 o => cases hpost; exact trivial
  | req_2_2_9_2_s1 i => cases hpost; exact hpre
  | res_2_2_9_2_s1 o => cases hpost; exact trivial
  | req_2_3_1_5_s1 i => cases hpost; exact trace_pre_Status_2_3_1_5_s1 i hpre
  | res_2_3_1_5_s1 o => cases hpost; exact trivial
  | req_2_3_1_6_s1 i => cases hpost; exact trace_pre_Status_2_3_1_6_s1 i hpre
  | res_2_3_1_6_s1 o => cases hpost; exact trivial
  | req_2_3_2_5_a_s1 i => cases hpost; exact hpre
  | res_2_3_2_5_a_s1 o => cases hpost; exact trivial
  | req_2_3_3_3_s1 i => cases hpost; exact trace_pre_Status_2_3_3_3_s1 i hpre
  | res_2_3_3_3_s1 o => cases hpost; exact trivial
  | req_2_4_1_s1 i => cases hpost; exact hpre
  | res_2_4_1_s1 o => cases hpost; exact trivial
  | req_2_4_11_s1 i => cases hpost; exact hpre
  | res_2_4_11_s1 o => cases hpost; exact trivial
  | req_2_4_3_s1 i => cases hpost; exact hpre
  | res_2_4_3_s1 o => cases hpost; exact trivial
  | req_2_5_10_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_5_10_s1 o => cases hpost; exact trivial
  | req_2_5_12_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_5_12_s1 o => cases hpost; exact trivial
  | req_2_5_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_5_3_s1 o => cases hpost; exact trivial
  | req_2_5_7_s1 i => cases hpost; exact hpre
  | res_2_5_7_s1 o => cases hpost; exact trivial
  | req_2_5_9_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_5_9_s1 o => cases hpost; exact trivial
  | req_2_5_s1 i => cases hpost; exact hpre
  | res_2_5_s1 o => cases hpost; exact trivial
  | req_2_i5 i => cases hpost; exact hpre
  | res_2_i5 o => cases hpost; exact trivial
  | req_2_i8 i => cases hpost; exact trace_pre_Status_2_i8 i hpre
  | res_2_i8 o => cases hpost; exact trivial

theorem po1_Status_Activity : Contract.Compatible StatusContract ActivityContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_s5 i => cases hpost; exact hpre
  | res_1_s5 o => cases hpost; exact trivial
  | req_2_2_2_4_s1 i => cases hpost; exact hpre
  | res_2_2_2_4_s1 o => cases hpost; exact trivial
  | req_2_2_4_2a_s1 i => cases hpost; exact hpre
  | res_2_2_4_2a_s1 o => cases hpost; exact trivial
  | req_2_2_4_2b_s1 i => cases hpost; exact hpre
  | res_2_2_4_2b_s1 o => cases hpost; exact trivial
  | req_2_2_6_1_s1 i => cases hpost; exact hpre
  | res_2_2_6_1_s1 o => cases hpost; exact trivial
  | req_2_2_6_10_s1 i => cases hpost; exact hpre
  | res_2_2_6_10_s1 o => cases hpost; exact trivial
  | req_2_2_6_2_s1 i => cases hpost; exact hpre
  | res_2_2_6_2_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_a_s1 i => cases hpost; exact hpre
  | res_2_2_6_3_a_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_c_s1 i => cases hpost; exact hpre
  | res_2_2_6_3_c_s1 o => cases hpost; exact trivial
  | req_2_2_6_6_s1 i => cases hpost; exact hpre
  | res_2_2_6_6_s1 o => cases hpost; exact trivial
  | req_2_2_6_9_s1 i => cases hpost; exact hpre
  | res_2_2_6_9_s1 o => cases hpost; exact trivial
  | req_2_2_9_1_s1 i => cases hpost; exact trace_pre_Activity_2_2_9_1_s1 i hpre
  | res_2_2_9_1_s1 o => cases hpost; exact trivial
  | req_2_2_9_2_s1 i => cases hpost; exact trace_pre_Activity_2_2_9_2_s1 i hpre
  | res_2_2_9_2_s1 o => cases hpost; exact trivial
  | req_2_3_1_5_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_3_1_5_s1 o => cases hpost; exact trivial
  | req_2_3_1_6_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_3_1_6_s1 o => cases hpost; exact trivial
  | req_2_3_2_5_a_s1 i => cases hpost; exact hpre
  | res_2_3_2_5_a_s1 o => cases hpost; exact trivial
  | req_2_3_3_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_3_3_3_s1 o => cases hpost; exact trivial
  | req_2_4_1_s1 i => cases hpost; exact hpre
  | res_2_4_1_s1 o => cases hpost; exact trivial
  | req_2_4_11_s1 i => cases hpost; exact trace_pre_Activity_2_4_11_s1 i hpre
  | res_2_4_11_s1 o => cases hpost; exact trivial
  | req_2_4_3_s1 i => cases hpost; exact trace_pre_Activity_2_4_3_s1 i hpre
  | res_2_4_3_s1 o => cases hpost; exact trivial
  | req_2_5_10_s1 i => cases hpost; exact hpre
  | res_2_5_10_s1 o => cases hpost; exact trivial
  | req_2_5_12_s1 i => cases hpost; exact hpre
  | res_2_5_12_s1 o => cases hpost; exact trivial
  | req_2_5_3_s1 i => cases hpost; exact hpre
  | res_2_5_3_s1 o => cases hpost; exact trivial
  | req_2_5_7_s1 i => cases hpost; exact hpre
  | res_2_5_7_s1 o => cases hpost; exact trivial
  | req_2_5_9_s1 i => cases hpost; exact hpre
  | res_2_5_9_s1 o => cases hpost; exact trivial
  | req_2_5_s1 i => cases hpost; exact hpre
  | res_2_5_s1 o => cases hpost; exact trivial
  | req_2_i5 i => cases hpost; exact hpre
  | res_2_i5 o => cases hpost; exact trivial
  | req_2_i8 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_i8 o => cases hpost; exact trivial

theorem po1_Activity_Case : Contract.Compatible ActivityContract CaseContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_s5 i => cases hpost; exact hpre
  | res_1_s5 o => cases hpost; exact trivial
  | req_2_2_2_4_s1 i => cases hpost; exact hpre
  | res_2_2_2_4_s1 o => cases hpost; exact trivial
  | req_2_2_4_2a_s1 i => cases hpost; exact trace_pre_Case_2_2_4_2a_s1 i hpre
  | res_2_2_4_2a_s1 o => cases hpost; exact trivial
  | req_2_2_4_2b_s1 i => cases hpost; exact trace_pre_Case_2_2_4_2b_s1 i hpre
  | res_2_2_4_2b_s1 o => cases hpost; exact trivial
  | req_2_2_6_1_s1 i => cases hpost; exact hpre
  | res_2_2_6_1_s1 o => cases hpost; exact trivial
  | req_2_2_6_10_s1 i => cases hpost; exact hpre
  | res_2_2_6_10_s1 o => cases hpost; exact trivial
  | req_2_2_6_2_s1 i => cases hpost; exact hpre
  | res_2_2_6_2_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_a_s1 i => cases hpost; exact hpre
  | res_2_2_6_3_a_s1 o => cases hpost; exact trivial
  | req_2_2_6_3_c_s1 i => cases hpost; exact trace_pre_Case_2_2_6_3_c_s1 i hpre
  | res_2_2_6_3_c_s1 o => cases hpost; exact trivial
  | req_2_2_6_6_s1 i => cases hpost; exact hpre
  | res_2_2_6_6_s1 o => cases hpost; exact trivial
  | req_2_2_6_9_s1 i => cases hpost; exact hpre
  | res_2_2_6_9_s1 o => cases hpost; exact trivial
  | req_2_2_9_1_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_9_1_s1 o => cases hpost; exact trivial
  | req_2_2_9_2_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_2_9_2_s1 o => cases hpost; exact trivial
  | req_2_3_1_5_s1 i => cases hpost; exact hpre
  | res_2_3_1_5_s1 o => cases hpost; exact trivial
  | req_2_3_1_6_s1 i => cases hpost; exact hpre
  | res_2_3_1_6_s1 o => cases hpost; exact trivial
  | req_2_3_2_5_a_s1 i => cases hpost; exact hpre
  | res_2_3_2_5_a_s1 o => cases hpost; exact trivial
  | req_2_3_3_3_s1 i => cases hpost; exact hpre
  | res_2_3_3_3_s1 o => cases hpost; exact trivial
  | req_2_4_1_s1 i => cases hpost; exact hpre
  | res_2_4_1_s1 o => cases hpost; exact trivial
  | req_2_4_11_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_4_11_s1 o => cases hpost; exact trivial
  | req_2_4_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_2_4_3_s1 o => cases hpost; exact trivial
  | req_2_5_10_s1 i => cases hpost; exact hpre
  | res_2_5_10_s1 o => cases hpost; exact trivial
  | req_2_5_12_s1 i => cases hpost; exact hpre
  | res_2_5_12_s1 o => cases hpost; exact trivial
  | req_2_5_3_s1 i => cases hpost; exact hpre
  | res_2_5_3_s1 o => cases hpost; exact trivial
  | req_2_5_7_s1 i => cases hpost; exact trace_pre_Case_2_5_7_s1 i hpre
  | res_2_5_7_s1 o => cases hpost; exact trivial
  | req_2_5_9_s1 i => cases hpost; exact hpre
  | res_2_5_9_s1 o => cases hpost; exact trivial
  | req_2_5_s1 i => cases hpost; exact hpre
  | res_2_5_s1 o => cases hpost; exact trivial
  | req_2_i5 i => cases hpost; exact hpre
  | res_2_i5 o => cases hpost; exact trivial
  | req_2_i8 i => cases hpost; exact hpre
  | res_2_i8 o => cases hpost; exact trivial

theorem po2_SpecimanSys : Contract.Refines ((((((ObjectContract).seq SpecimanContract).seq CountermeasureContract).seq StatusContract).seq ActivityContract).seq CaseContract) SpecimanSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_1_s5 i => exact trace_pre_Object_1_s5 i h
    | res_1_s5 o => cases h
    | req_2_2_2_4_s1 i => exact trace_pre_Object_2_2_2_4_s1 i h
    | res_2_2_2_4_s1 o => cases h
    | req_2_2_4_2a_s1 i => exact h
    | res_2_2_4_2a_s1 o => cases h
    | req_2_2_4_2b_s1 i => exact h
    | res_2_2_4_2b_s1 o => cases h
    | req_2_2_6_1_s1 i => exact h
    | res_2_2_6_1_s1 o => cases h
    | req_2_2_6_10_s1 i => exact h
    | res_2_2_6_10_s1 o => cases h
    | req_2_2_6_2_s1 i => exact h
    | res_2_2_6_2_s1 o => cases h
    | req_2_2_6_3_a_s1 i => exact h
    | res_2_2_6_3_a_s1 o => cases h
    | req_2_2_6_3_c_s1 i => exact h
    | res_2_2_6_3_c_s1 o => cases h
    | req_2_2_6_6_s1 i => exact h
    | res_2_2_6_6_s1 o => cases h
    | req_2_2_6_9_s1 i => exact h
    | res_2_2_6_9_s1 o => cases h
    | req_2_2_9_1_s1 i => exact h
    | res_2_2_9_1_s1 o => cases h
    | req_2_2_9_2_s1 i => exact h
    | res_2_2_9_2_s1 o => cases h
    | req_2_3_1_5_s1 i => exact h
    | res_2_3_1_5_s1 o => cases h
    | req_2_3_1_6_s1 i => exact h
    | res_2_3_1_6_s1 o => cases h
    | req_2_3_2_5_a_s1 i => exact h
    | res_2_3_2_5_a_s1 o => cases h
    | req_2_3_3_3_s1 i => exact h
    | res_2_3_3_3_s1 o => cases h
    | req_2_4_1_s1 i => exact trace_pre_Object_2_4_1_s1 i h
    | res_2_4_1_s1 o => cases h
    | req_2_4_11_s1 i => exact h
    | res_2_4_11_s1 o => cases h
    | req_2_4_3_s1 i => exact h
    | res_2_4_3_s1 o => cases h
    | req_2_5_10_s1 i => exact h
    | res_2_5_10_s1 o => cases h
    | req_2_5_12_s1 i => exact h
    | res_2_5_12_s1 o => cases h
    | req_2_5_3_s1 i => exact h
    | res_2_5_3_s1 o => cases h
    | req_2_5_7_s1 i => exact h
    | res_2_5_7_s1 o => cases h
    | req_2_5_9_s1 i => exact h
    | res_2_5_9_s1 o => cases h
    | req_2_5_s1 i => exact trace_pre_Object_2_5_s1 i h
    | res_2_5_s1 o => cases h
    | req_2_i5 i => exact trace_pre_Object_2_i5 i h
    | res_2_i5 o => cases h
    | req_2_i8 i => exact h
    | res_2_i8 o => cases h
  · intro m z hpre h
    obtain ⟨y5, ⟨y4, ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
    cases m with
    | req_1_s5 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Object_1_s5 i o hpre h1⟩
    | res_1_s5 o => cases hpre
    | req_2_2_2_4_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Object_2_2_2_4_s1 i o hpre h1⟩
    | res_2_2_2_4_s1 o => cases hpre
    | req_2_2_4_2a_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6
      exact Exists.intro _ ⟨rfl, trace_post_Case_2_2_4_2a_s1 i o hpre h6⟩
    | res_2_2_4_2a_s1 o => cases hpre
    | req_2_2_4_2b_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6
      exact Exists.intro _ ⟨rfl, trace_post_Case_2_2_4_2b_s1 i o hpre h6⟩
    | res_2_2_4_2b_s1 o => cases hpre
    | req_2_2_6_1_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Speciman_2_2_6_1_s1 i o hpre h2⟩
    | res_2_2_6_1_s1 o => cases hpre
    | req_2_2_6_10_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Speciman_2_2_6_10_s1 i o hpre h2⟩
    | res_2_2_6_10_s1 o => cases hpre
    | req_2_2_6_2_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Speciman_2_2_6_2_s1 i o hpre h2⟩
    | res_2_2_6_2_s1 o => cases hpre
    | req_2_2_6_3_a_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Speciman_2_2_6_3_a_s1 i o hpre h2⟩
    | res_2_2_6_3_a_s1 o => cases hpre
    | req_2_2_6_3_c_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6
      exact Exists.intro _ ⟨rfl, trace_post_Case_2_2_6_3_c_s1 i o hpre h6⟩
    | res_2_2_6_3_c_s1 o => cases hpre
    | req_2_2_6_6_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Speciman_2_2_6_6_s1 i o hpre h2⟩
    | res_2_2_6_6_s1 o => cases hpre
    | req_2_2_6_9_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Countermeasure_2_2_6_9_s1 i o hpre h3⟩
    | res_2_2_6_9_s1 o => cases hpre
    | req_2_2_9_1_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Activity_2_2_9_1_s1 i o hpre h5⟩
    | res_2_2_9_1_s1 o => cases hpre
    | req_2_2_9_2_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Activity_2_2_9_2_s1 i o hpre h5⟩
    | res_2_2_9_2_s1 o => cases hpre
    | req_2_3_1_5_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Status_2_3_1_5_s1 i o hpre h4⟩
    | res_2_3_1_5_s1 o => cases hpre
    | req_2_3_1_6_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Status_2_3_1_6_s1 i o hpre h4⟩
    | res_2_3_1_6_s1 o => cases hpre
    | req_2_3_2_5_a_s1 i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Speciman_2_3_2_5_a_s1 i o hpre h2⟩
    | res_2_3_2_5_a_s1 o => cases hpre
    | req_2_3_3_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Status_2_3_3_3_s1 i o hpre h4⟩
    | res_2_3_3_3_s1 o => cases hpre
    | req_2_4_1_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Object_2_4_1_s1 i o hpre h1⟩
    | res_2_4_1_s1 o => cases hpre
    | req_2_4_11_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Activity_2_4_11_s1 i o hpre h5⟩
    | res_2_4_11_s1 o => cases hpre
    | req_2_4_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Activity_2_4_3_s1 i o hpre h5⟩
    | res_2_4_3_s1 o => cases hpre
    | req_2_5_10_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Countermeasure_2_5_10_s1 i o hpre h3⟩
    | res_2_5_10_s1 o => cases hpre
    | req_2_5_12_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Countermeasure_2_5_12_s1 i o hpre h3⟩
    | res_2_5_12_s1 o => cases hpre
    | req_2_5_3_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Countermeasure_2_5_3_s1 i o hpre h3⟩
    | res_2_5_3_s1 o => cases hpre
    | req_2_5_7_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6
      exact Exists.intro _ ⟨rfl, trace_post_Case_2_5_7_s1 i o hpre h6⟩
    | res_2_5_7_s1 o => cases hpre
    | req_2_5_9_s1 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Countermeasure_2_5_9_s1 i o hpre h3⟩
    | res_2_5_9_s1 o => cases hpre
    | req_2_5_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Object_2_5_s1 i o hpre h1⟩
    | res_2_5_s1 o => cases hpre
    | req_2_i5 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Object_2_i5 i o hpre h1⟩
    | res_2_i5 o => cases hpre
    | req_2_i8 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6
      exact Exists.intro _ ⟨rfl, trace_post_Status_2_i8 i o hpre h4⟩
    | res_2_i8 o => cases hpre

theorem system_sound_SpecimanSys {f1 : SpecimanSysMsg → SpecimanSysMsg} {f2 : SpecimanSysMsg → SpecimanSysMsg} {f3 : SpecimanSysMsg → SpecimanSysMsg} {f4 : SpecimanSysMsg → SpecimanSysMsg} {f5 : SpecimanSysMsg → SpecimanSysMsg} {f6 : SpecimanSysMsg → SpecimanSysMsg}
    (h1 : ObjectContract.Satisfies f1)
    (h2 : SpecimanContract.Satisfies f2)
    (h3 : CountermeasureContract.Satisfies f3)
    (h4 : StatusContract.Satisfies f4)
    (h5 : ActivityContract.Satisfies f5)
    (h6 : CaseContract.Satisfies f6) :
    SpecimanSysSystemSpec.Satisfies (f6 ∘ (f5 ∘ (f4 ∘ (f3 ∘ (f2 ∘ f1))))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_Object_Speciman po1_Speciman_Countermeasure) po1_Countermeasure_Status) po1_Status_Activity) po1_Activity_Case) po2_SpecimanSys (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_Object_Speciman po1_Speciman_Countermeasure) po1_Countermeasure_Status) po1_Status_Activity) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq po1_Object_Speciman po1_Speciman_Countermeasure) po1_Countermeasure_Status) (Contract.seq_sound (Contract.compat_seq po1_Object_Speciman po1_Speciman_Countermeasure) (Contract.seq_sound po1_Object_Speciman h1 h2) h3) h4) h5) h6
