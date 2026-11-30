import ContractForge
open ContractForge

-- 9.2.8/S1: The functional numbers of the Shunting Team Members, Maintenance Team Members and Train Controller (and any associated MSISDN numbers) shall be stored as entries in the routing database of the home GSM-R network.
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  team : String
  number : String
  msisdn : Option String
  deriving DecidableEq, Repr

structure RoutingEntry where
  functionalNumber : FunctionalNumber
  deriving DecidableEq, Repr

structure Input where
  shuntingTeamMembers : List FunctionalNumber
  maintenanceTeamMembers : List FunctionalNumber
  trainControllers : List FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  entries : List RoutingEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shuntingTeamMembers.Nodup ∧
                  i.maintenanceTeamMembers.Nodup ∧
                  i.trainControllers.Nodup
  post := fun i o =>
    (∀ fn ∈ i.shuntingTeamMembers, o.entries.contains { functionalNumber := fn } = true) ∧
    (∀ fn ∈ i.maintenanceTeamMembers, o.entries.contains { functionalNumber := fn } = true) ∧
    (∀ fn ∈ i.trainControllers, o.entries.contains { functionalNumber := fn } = true) ∧
    o.entries.length = i.shuntingTeamMembers.length + i.maintenanceTeamMembers.length + i.trainControllers.length

example : Spec.pre { shuntingTeamMembers := [{ team := "Shunting", number := "123", msisdn := some "987654321" }],
                     maintenanceTeamMembers := [{ team := "Maintenance", number := "456", msisdn := some "876543210" }],
                     trainControllers := [{ team := "Train", number := "789", msisdn := none }] } ∧
          Spec.post { shuntingTeamMembers := [{ team := "Shunting", number := "123", msisdn := some "987654321" }],
                      maintenanceTeamMembers := [{ team := "Maintenance", number := "456", msisdn := some "876543210" }],
                      trainControllers := [{ team := "Train", number := "789", msisdn := none }] }
                    { entries := [{ functionalNumber := { team := "Shunting", number := "123", msisdn := some "987654321" } },
                                  { functionalNumber := { team := "Maintenance", number := "456", msisdn := some "876543210" } },
                                  { functionalNumber := { team := "Train", number := "789", msisdn := none } }] } := by
  unfold Spec; decide
