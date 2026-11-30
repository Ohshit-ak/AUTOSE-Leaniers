import ContractForge
open ContractForge

-- 4.3.1.2.1/I1: Database The heart of an IOC is a memory resident database together with various memory resident structures describing the contents of the database. EPICS supports a large and extensible set of record types, e.g. ai (Analog Input), ao (Analog Output), etc. Each record type has a fixed set of fields. Some fields are common to all record types and others are specific to particular record types. Every record has a record name and every field has a field name. The first field of every database record holds the record name, which must be unique across all IOCs attached to the same TCP/IP subnet. A number of data structures are provided so that the database can be accessed efficiently. Most software components, because they access the database via database access routines, do not need to be aware of these structures.

-- L0 spec

structure Record where
  name   : String
  field1 : String
  field2 : String
  -- Add other fields as necessary
  deriving DecidableEq, Repr

structure Input where
  records : List Record
  deriving DecidableEq, Repr

structure Output where
  uniqueNames : List String
  deriving DecidableEq, Repr

-- IMPL: Database with unique record names

def Spec : Contract Input Output where
  pre  := fun i => i.records.all (fun r => r.field1 = r.name) ∧
                 (i.records.map (fun r => r.name)).Nodup
  post := fun i o => o.uniqueNames = i.records.map (fun r => r.name) ∧
                     o.uniqueNames.Nodup

example : Spec.pre { records := [{ name := "rec1", field1 := "rec1", field2 := "val1" },
                                  { name := "rec2", field1 := "rec2", field2 := "val2" }] } ∧
          Spec.post { records := [{ name := "rec1", field1 := "rec1", field2 := "val1" },
                                   { name := "rec2", field1 := "rec2", field2 := "val2" }] }
                    { uniqueNames := ["rec1", "rec2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { uniqueNames := x.records.map (fun r => r.name) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
