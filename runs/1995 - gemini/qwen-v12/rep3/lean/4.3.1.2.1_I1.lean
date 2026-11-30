import ContractForge
open ContractForge

-- 4.3.1.2.1/I1: Database The heart of an IOC is a memory resident database together with various memory resident structures describing the contents of the database. EPICS supports a large and extensible set of record types, e.g. ai (Analog Input), ao (Analog Output), etc. Each record type has a fixed set of fields. Some fields are common to all record types and others are specific to particular record types. Every record has a record name and every field has a field name. The first field of every database record holds the record name, which must be unique across all IOCs attached to the same TCP/IP subnet. A number of data structures are provided so that the database can be accessed efficiently. Most software components, because they access the database via database access routines, do not need to be aware of these structures.
-- compiles: True · rejects_bad_example: True · checked: True

structure Record where
  recordName : String
  fieldName  : String
  value      : Nat
  deriving DecidableEq, Repr

structure Input where
  recordName : String
  fieldName  : String
  value      : Nat
  deriving DecidableEq, Repr

structure Output where
  recordName : String
  fieldName  : String
  value      : Nat
  deriving DecidableEq, Repr

-- IMPL: Database record structure

def Spec : Contract Input Output where
  pre  := fun i => i.recordName ≠ "" ∧ i.fieldName ≠ "" ∧ 0 < i.value
  post := fun i o => o.recordName = i.recordName ∧
                     (o.fieldName = i.fieldName ↔ i.fieldName = "recordName") ∧
                     (o.value = i.value ↔ i.fieldName ≠ "recordName")

example : Spec.pre { recordName := "sensor1", fieldName := "temp", value := 25 } ∧ Spec.post { recordName := "sensor1", fieldName := "temp", value := 25 } { recordName := "sensor1", fieldName := "", value := 25 } := by
  unfold Spec; decide
