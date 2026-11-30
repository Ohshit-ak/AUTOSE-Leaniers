import ContractForge
open ContractForge

-- 3.2.2.3.2/S1: The TCS shall receive, process, and present status data to the operator so that the status of the data terminal and the supported AV data link can be monitored. [SSS177] The TCS shall be capable of monitoring and displaying the signal strength of the received and transmitted signals for the selected data terminal. [SSS178] The TCS shall be capable of monitoring and displaying the signal quality of the received and transmitted signals for the selected data terminal. [SSS179] The TCS shall be capable of presenting to the operator a visual depiction of the minimum and maximum data link operational ranges. [SSS180]
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  dataTerminalSignalStrengthReceived : Nat
  dataTerminalSignalStrengthTransmitted : Nat
  dataTerminalSignalQualityReceived : Nat
  dataTerminalSignalQualityTransmitted : Nat
  minDataLinkRange : Nat
  maxDataLinkRange : Nat
  deriving DecidableEq, Repr

structure Output where
  signalStrengthReceived : Nat
  signalStrengthTransmitted : Nat
  signalQualityReceived : Nat
  signalQualityTransmitted : Nat
  minDataLinkRange : Nat
  maxDataLinkRange : Nat
  visualDepiction : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 
    0 ≤ i.dataTerminalSignalStrengthReceived ∧ 
    0 ≤ i.dataTerminalSignalStrengthTransmitted ∧ 
    0 ≤ i.dataTerminalSignalQualityReceived ∧ 
    0 ≤ i.dataTerminalSignalQualityTransmitted ∧ 
    0 < i.minDataLinkRange ∧ 
    0 < i.maxDataLinkRange
  post := fun i o =>
    o.signalStrengthReceived = i.dataTerminalSignalStrengthReceived ∧
    o.signalStrengthTransmitted = i.dataTerminalSignalStrengthTransmitted ∧
    o.signalQualityReceived = i.dataTerminalSignalQualityReceived ∧
    o.signalQualityTransmitted = i.dataTerminalSignalQualityTransmitted ∧
    o.minDataLinkRange = i.minDataLinkRange ∧
    o.maxDataLinkRange = i.maxDataLinkRange ∧
    o.visualDepiction.length > 0

example : Spec.pre { 
  dataTerminalSignalStrengthReceived := 75, 
  dataTerminalSignalStrengthTransmitted := 80, 
  dataTerminalSignalQualityReceived := 85, 
  dataTerminalSignalQualityTransmitted := 90, 
  minDataLinkRange := 100, 
  maxDataLinkRange := 200 
} ∧ 
Spec.post { 
  dataTerminalSignalStrengthReceived := 75, 
  dataTerminalSignalStrengthTransmitted := 80, 
  dataTerminalSignalQualityReceived := 85, 
  dataTerminalSignalQualityTransmitted := 90, 
  minDataLinkRange := 100, 
  maxDataLinkRange := 200 
} 
{ 
  signalStrengthReceived := 75, 
  signalStrengthTransmitted := 80, 
  signalQualityReceived := 85, 
  signalQualityTransmitted := 90, 
  minDataLinkRange := 100, 
  maxDataLinkRange := 200, 
  visualDepiction := "Min range: 100, Max range: 200" 
} := by
  unfold Spec; decide
