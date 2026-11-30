import ContractForge
open ContractForge

-- 4.1.1.4a: The trackside shall be able to send information for the calculation of speed profiles.
-- compiles: True · rejects_bad_example: True · checked: True

structure TracksideInfo where
  speedProfileData : List Nat
  deriving DecidableEq, Repr

structure SpeedProfileCalculation where
  receivedData : List Nat
  isValid : Bool
  deriving DecidableEq, Repr

def Spec : Contract TracksideInfo SpeedProfileCalculation where
  pre  := fun i => i.speedProfileData.Nodup
  post := fun i o => o.receivedData = i.speedProfileData ∧ o.isValid = true

example : Spec.pre { speedProfileData := [30, 60, 90] } ∧
          Spec.post { speedProfileData := [30, 60, 90] }
                    { receivedData := [30, 60, 90], isValid := true } := by
  unfold Spec; decide
