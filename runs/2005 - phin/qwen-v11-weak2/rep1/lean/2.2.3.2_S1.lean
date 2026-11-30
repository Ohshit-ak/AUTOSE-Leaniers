import ContractForge
open ContractForge

-- 2.2.3.2/S1: Travel history data to be collected for an animal or object should include shipping invoices, animal shelter delivery and adoption receipts, and delivery schedules (including delivery vehicle and driver information).
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  animalId : String
  objects  : List String
  shippingInvoices : List String
  shelterDeliveries : List String
  adoptionReceipts : List String
  deliverySchedules : List String
  deriving DecidableEq, Repr

structure Output where
  animalId : String
  objects  : List String
  shippingInvoices : List String
  shelterDeliveries : List String
  adoptionReceipts : List String
  deliverySchedules : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.animalId ≠ "" ∧ i.shippingInvoices.Nodup ∧ i.shelterDeliveries.Nodup ∧ i.adoptionReceipts.Nodup ∧ i.deliverySchedules.Nodup
  post := fun i o => (o.animalId = i.animalId) ∧
                     (o.objects = i.objects) ∧
                     (o.shippingInvoices = i.shippingInvoices) ∧
                     (o.shelterDeliveries = i.shelterDeliveries) ∧
                     (o.adoptionReceipts = i.adoptionReceipts) ∧
                     (o.deliverySchedules = i.deliverySchedules) ∧
                     (i.shippingInvoices.all (fun inv => o.shippingInvoices.contains inv)) ∧
                     (i.shelterDeliveries.all (fun del => o.shelterDeliveries.contains del)) ∧
                     (i.adoptionReceipts.all (fun rec => o.adoptionReceipts.contains rec)) ∧
                     (i.deliverySchedules.all (fun sched => o.deliverySchedules.contains sched))

example : Spec.pre { animalId := "A123", objects := ["obj1", "obj2"], shippingInvoices := ["SI1", "SI2"], shelterDeliveries := ["SD1"], adoptionReceipts := ["AR1"], deliverySchedules := ["DS1", "DS2"] } ∧
          Spec.post { animalId := "A123", objects := ["obj1", "obj2"], shippingInvoices := ["SI1", "SI2"], shelterDeliveries := ["SD1"], adoptionReceipts := ["AR1"], deliverySchedules := ["DS1", "DS2"] }
                    { animalId := "A123", objects := ["obj1", "obj2"], shippingInvoices := ["SI1", "SI2"], shelterDeliveries := ["SD1"], adoptionReceipts := ["AR1"], deliverySchedules := ["DS1", "DS2"] } := by
  unfold Spec; decide
