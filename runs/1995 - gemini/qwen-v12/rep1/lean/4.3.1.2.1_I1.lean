import ContractForge
open ContractForge

-- 4.3.1.2.1/I1: Database The heart of an IOC is a memory resident database together with various memory resident structures describing the contents of the database. EPICS supports a large and extensible set of record types, e.g. ai (Analog Input), ao (Analog Output), etc. Each record type has a fixed set of fields. Some fields are common to all record types and others are specific to particular record types. Every record has a record name and every field has a field name. The first field of every database record holds the record name, which must be unique across all IOCs attached to the same TCP/IP subnet. A number of data structures are provided so that the database can be accessed efficiently. Most software components, because they access the database via database access routines, do not need to be aware of these structures.
-- compiles: False · rejects_bad_example: None · checked: False

structure Record where
  name   : String
  field1 : String
  field2 : String
  -- Add other fields as necessary
  deriving DecidableEq, Repr

structure Input where
  records : List Record
  subnet  : String
  deriving DecidableEq, Repr

structure Output where
  records : List Record
  deriving DecidableEq, Repr

-- IMPL: Database record structure

def Spec : Contract Input Output where
  pre  := fun i => 
    i.records.all (fun r => r.name ≠ "" ∧ r.field1 ≠ "" ∧ r.field2 ≠ "" ∧
                         i.records.count (fun r' => r'.name = r.name) = 1)
  post := fun i o => 
    o.records = i.records ∧
    o.records.all (fun r => r.name ≠ "" ∧ r.field1 ≠ "" ∧ r.field2 ≠ "" ∧
                      i.records.count (fun r' => r'.name = r.name) = 1)

example : Spec.pre { records := [{ name := "rec1", field1 := "f1", field2 := "f2" },
                                  { name := "rec2", field1 := "f3", field2 := "f4" }],
                     subnet := "subnet1" } ∧
          Spec.post { records := [{ name := "rec1", field1 := "f1", field2 := "f2" },
                                  { name := "rec2", field1 := "f3", field2 := "f4" }],
                      subnet := "subnet1" } := by
  unfold Spec; decide
