import ContractForge
open ContractForge

-- 2.2.3.2/S1: Travel history data to be collected for an animal or object should include shipping invoices, animal shelter delivery and adoption receipts, and delivery schedules (including delivery vehicle and driver information).
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  animalID : String
  shippingInvoices : List String
  animalShelterDeliveryReceipts : List String
  adoptionReceipts : List String
  deliverySchedules : List DeliverySchedule
  deriving DecidableEq, Repr

structure Output where
  travelHistoryData : String
  deriving DecidableEq, Repr

structure DeliverySchedule where
  vehicleID : String
  driverName : String
  date : String
  time : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.animalID ≠ ""
  post := fun i o => o.travelHistoryData = i.animalID ++ " " ++
    (i.shippingInvoices.map (fun s => s ++ " ") ++ 
     i.animalShelterDeliveryReceipts.map (fun s => s ++ " ") ++ 
     i.adoptionReceipts.map (fun s => s ++ " ") ++ 
     i.deliverySchedules.map (fun ds => ds.vehicleID ++ " " ++ ds.driverName ++ " " ++ ds.date ++ " " ++ ds.time ++ " "))

example : Spec.pre { animalID := "A123", shippingInvoices := ["INV123", "INV456"], 
                     animalShelterDeliveryReceipts := ["R123", "R456"], 
                     adoptionReceipts := ["A123", "A456"], 
                     deliverySchedules := [{ vehicleID := "V1", driverName := "D1", date := "2023-01-01", time := "10:00" },
                                           { vehicleID := "V2", driverName := "D2", date := "2023-01-02", time := "11:00" }] } ∧
          Spec.post { animalID := "A123", shippingInvoices := ["INV123", "INV456"], 
                      animalShelterDeliveryReceipts := ["R123", "R456"], 
                      adoptionReceipts := ["A123", "A456"], 
                      deliverySchedules := [{ vehicleID := "V1", driverName := "D1", date := "2023-01-01", time := "10:00" },
                                            { vehicleID := "V2", driverName := "D2", date := "2023-01-02", time := "11:00" }] }
                    { travelHistoryData := "A123 INV123 INV456 R123 R456 A123 A456 V1 D1 2023-01-01 10:00 V2 D2 2023-01-02 11:00" } := by
  unfold Spec; decide
