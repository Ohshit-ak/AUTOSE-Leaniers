import ContractForge
open ContractForge

-- 9.2.8/S1: The functional numbers of the Shunting Team Members, Maintenance Team Members and Train Controller (and any associated MSISDN numbers) shall be stored as entries in the routing database of the home GSM-R network.

-- L0 spec

structure FunctionalNumber where
  team : String
  number : String
  msisdn : Option String
  deriving DecidableEq, Repr

structure Input where
  shuntingTeam : List FunctionalNumber
  maintenanceTeam : List FunctionalNumber
  trainController : List FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  routingDatabase : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.shuntingTeam.Nodup ∧ i.maintenanceTeam.Nodup ∧ i.trainController.Nodup
  post := fun i o => o.routingDatabase.length = i.shuntingTeam.length + i.maintenanceTeam.length + i.trainController.length ∧
                     (∀ fn ∈ o.routingDatabase, fn.team ∈ ["shunting", "maintenance", "train"] ∧
                      (∃ sft ∈ i.shuntingTeam, fn.team = "shunting" ∧ fn.number = sft.number ∧ fn.msisdn = sft.msisdn) ∨
                      (∃ mft ∈ i.maintenanceTeam, fn.team = "maintenance" ∧ fn.number = mft.number ∧ fn.msisdn = mft.msisdn) ∨
                      (∃ tc ∈ i.trainController, fn.team = "train" ∧ fn.number = tc.number ∧ fn.msisdn = tc.msisdn))

example : Spec.pre { shuntingTeam := [{ team := "shunting", number := "12345", msisdn := some "9876543210" }],
                     maintenanceTeam := [{ team := "maintenance", number := "67890", msisdn := some "0987654321" }],
                     trainController := [{ team := "train", number := "54321", msisdn := some "1234567890" }] } ∧
          Spec.post { shuntingTeam := [{ team := "shunting", number := "12345", msisdn := some "9876543210" }],
                      maintenanceTeam := [{ team := "maintenance", number := "67890", msisdn := some "0987654321" }],
                      trainController := [{ team := "train", number := "54321", msisdn := some "1234567890" }] }
                    { routingDatabase := [{ team := "shunting", number := "12345", msisdn := some "9876543210" },
                                          { team := "maintenance", number := "67890", msisdn := some "0987654321" },
                                          { team := "train", number := "54321", msisdn := some "1234567890" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { routingDatabase := x.shuntingTeam.filter (fun fn => decide (fn.team ∈ ["shunting", "maintenance", "train"] ∧
                      (∃ sft ∈ x.shuntingTeam, fn.team = "shunting" ∧ fn.number = sft.number ∧ fn.msisdn = sft.msisdn) ∨
                      (∃ mft ∈ x.maintenanceTeam, fn.team = "maintenance" ∧ fn.number = mft.number ∧ fn.msisdn = mft.msisdn) ∨
                      (∃ tc ∈ x.trainController, fn.team = "train" ∧ fn.number = tc.number ∧ fn.msisdn = tc.msisdn))) ++ 
                     x.maintenanceTeam.filter (fun fn => decide (fn.team ∈ ["shunting", "maintenance", "train"] ∧
                      (∃ sft ∈ x.shuntingTeam, fn.team = "shunting" ∧ fn.number = sft.number ∧ fn.msisdn = sft.msisdn) ∨
                      (∃ mft ∈ x.maintenanceTeam, fn.team = "maintenance" ∧ fn.number = mft.number ∧ fn.msisdn = mft.msisdn) ∨
                      (∃ tc ∈ x.trainController, fn.team = "train" ∧ fn.number = tc.number ∧ fn.msisdn = tc.msisdn))) ++ 
                     x.trainController.filter (fun fn => decide (fn.team ∈ ["shunting", "maintenance", "train"] ∧
                      (∃ sft ∈ x.shuntingTeam, fn.team = "shunting" ∧ fn.number = sft.number ∧ fn.msisdn = sft.msisdn) ∨
                      (∃ mft ∈ x.maintenanceTeam, fn.team = "maintenance" ∧ fn.number = mft.number ∧ fn.msisdn = mft.msisdn) ∨
                      (∃ tc ∈ x.trainController, fn.team = "train" ∧ fn.number = tc.number ∧ fn.msisdn = tc.msisdn))) }
