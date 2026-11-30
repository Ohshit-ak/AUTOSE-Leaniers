import ContractForge
open ContractForge

-- 2.2.3.2/S1: Travel history data to be collected for an animal or object should include shipping invoices, animal shelter delivery and adoption receipts, and delivery schedules (including delivery vehicle and driver information).
-- compiles: True · rejects_bad_example: True · checked: True

structure ShippingInvoice where
  invoiceNumber : String
  date         : String
  deriving DecidableEq, Repr

structure DeliverySchedule where
  date          : String
  vehicleNumber : String
  driverName    : String
  deriving DecidableEq, Repr

structure TravelHistoryData where
  animalID         : String
  objectID         : String
  shippingInvoices : List ShippingInvoice
  deliverySchedules : List DeliverySchedule
  deriving DecidableEq, Repr

structure Input where
  animalID         : String
  objectID         : String
  shippingInvoices : List ShippingInvoice
  deliverySchedules : List DeliverySchedule
  deriving DecidableEq, Repr

structure Output where
  travelHistoryData : TravelHistoryData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.animalID ≠ "" ∨ i.objectID ≠ ""
  post := fun i o => o.travelHistoryData.animalID = i.animalID ∧
                     o.travelHistoryData.objectID = i.objectID ∧
                     o.travelHistoryData.shippingInvoices = i.shippingInvoices ∧
                     o.travelHistoryData.deliverySchedules = i.deliverySchedules ∧
                     (o.travelHistoryData.shippingInvoices ≠ [] ∨ o.travelHistoryData.deliverySchedules ≠ [])

example : Spec.pre { animalID := "A123", objectID := "", shippingInvoices := [{ invoiceNumber := "INV1", date := "2023-10-01" }], deliverySchedules := [] } ∧
          Spec.post { animalID := "A123", objectID := "", shippingInvoices := [{ invoiceNumber := "INV1", date := "2023-10-01" }], deliverySchedules := [] }
                    { travelHistoryData := { animalID := "A123", objectID := "", shippingInvoices := [{ invoiceNumber := "INV1", date := "2023-10-01" }], deliverySchedules := [] } } := by
  unfold Spec; decide
