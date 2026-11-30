import ContractForge
open ContractForge

-- 2.2.6.7/S1: Information about batch shipments of specimens/samples that are transferred to test laboratories or other facilities must be collected, including the shipper (e.g., UPS, FedEx), shipment tracking number, and the sending organization's contact information.

-- L0 spec

structure Shipment where
  shipper   : String
  tracking  : String
  contact   : String
  deriving DecidableEq, Repr

structure Input where
  shipments : List Shipment
  deriving DecidableEq, Repr

structure Output where
  shipments : List Shipment
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shipments.Nodup ∧
                  i.shipments.all (fun s => s.shipper ≠ "" ∧ s.tracking ≠ "" ∧ s.contact ≠ "")
  post := fun i o => o.shipments = i.shipments.filter (fun s => s.shipper ≠ "" ∧ s.tracking ≠ "" ∧ s.contact ≠ "")

example : Spec.pre { shipments := [{ shipper := "UPS", tracking := "1Z2345678901234567",
                                      contact := "John Doe" },
                                    { shipper := "FedEx", tracking := "1Z2345678901234568",
                                      contact := "Jane Smith" }] } ∧
          Spec.post { shipments := [{ shipper := "UPS", tracking := "1Z2345678901234567",
                                      contact := "John Doe" },
                                    { shipper := "FedEx", tracking := "1Z2345678901234568",
                                      contact := "Jane Smith" }] }
                    { shipments := [{ shipper := "UPS", tracking := "1Z2345678901234567",
                                      contact := "John Doe" },
                                    { shipper := "FedEx", tracking := "1Z2345678901234568",
                                      contact := "Jane Smith" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { shipments := x.shipments.filter (fun s => s.shipper ≠ "" ∧ s.tracking ≠ "" ∧ s.contact ≠ "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
