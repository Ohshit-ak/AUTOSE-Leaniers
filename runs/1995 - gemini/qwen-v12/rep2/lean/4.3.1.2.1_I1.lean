import ContractForge
open ContractForge

-- 4.3.1.2.1/I1: Database The heart of an IOC is a memory resident database together with various memory resident structures describing the contents of the database. EPICS supports a large and extensible set of record types, e.g. ai (Analog Input), ao (Analog Output), etc. Each record type has a fixed set of fields. Some fields are common to all record types and others are specific to particular record types. Every record has a record name and every field has a field name. The first field of every database record holds the record name, which must be unique across all IOCs attached to the same TCP/IP subnet. A number of data structures are provided so that the database can be accessed efficiently. Most software components, because they access the database via database access routines, do not need to be aware of these structures.
-- compiles: True · rejects_bad_example: None · checked: False

structure Record where
  name   : String
  field1 : String
  field2 : String
  -- Add more fields as needed
  deriving DecidableEq, Repr

structure Input where
  records : List Record
  deriving DecidableEq, Repr

structure Output where
  uniqueNames : List String
  deriving DecidableEq, Repr

-- IMPL: Database access routines access the database by record names and field names.

def Spec : Contract Input Output where
  pre  := fun i => i.records.all (fun r => r.field1 ≠ "" ∧ r.field2 ≠ "")
  post := fun i o => o.uniqueNames = i.records.map (fun r => r.name) ∧
                     o.uniqueNames.length = i.records.length ∧
                     o.uniqueNames.all (fun n => o.uniqueNames.count n = 1)

example : Spec.pre { records := [{ name := "rec1", field1 := "val1", field2 := "val2" },
                                  { name := "rec2", field1 := "val3", field2 := "val4" }] } ∧
          Spec.post { records := [{ name := "rec1", field1 := "val1", field2 := "val2" },
                                   { name := "rec2", field1 := "val3", field2 := "val4" }] }
                    { uniqueNames := ["rec1", "rec2"] } := by
  unfold Spec; decide
