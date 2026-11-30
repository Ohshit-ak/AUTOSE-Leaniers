import ContractForge
open ContractForge

-- 3.3.2/S7: Microprocessor software in particular tends to contain hardware specific software, though one should try to keep it as hardware independent as possible, isolating different software layers.
-- compiles: True · rejects_bad_example: True · checked: True

structure SensorData where
  value : Nat
  deriving DecidableEq, Repr

structure NetworkMessage where
  data : SensorData
  deriving DecidableEq, Repr

structure Input where
  sensorData : SensorData
  networkInterface : String
  deriving DecidableEq, Repr

structure Output where
  networkMessage : NetworkMessage
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.success = true ↔
    (i.networkInterface = "eth0" → o.networkMessage.data = i.sensorData) ∧
    (i.networkInterface = "wlan0" → o.networkMessage.data = i.sensorData))

example : Spec.pre { sensorData := { value := 42 }, networkInterface := "eth0" } ∧
          Spec.post { sensorData := { value := 42 }, networkInterface := "eth0" }
                    { networkMessage := { data := { value := 42 } }, success := true } := by
  unfold Spec; decide
