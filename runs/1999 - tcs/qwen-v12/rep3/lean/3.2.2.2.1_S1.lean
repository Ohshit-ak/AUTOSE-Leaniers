import ContractForge
open ContractForge

-- 3.2.2.2.1/S1: The TCS shall permit the operator to control the payload using all methods supported by the payload installed in the selected AV. [SSS152] The TCS shall provide a graphical user interface display for the purpose of controlling the payload. [SSS153] The TCS shall provide override of payload automated as well as preprogrammed inputs. [SSS154]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  payloadMethods : List String
  override       : Bool
  deriving DecidableEq, Repr

structure Output where
  controlDisplay : Bool
  overrideActive : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloadMethods.Nodup ∧ i.payloadMethods.length > 0
  post := fun i o => (o.controlDisplay = true ↔ i.payloadMethods.Nodup ∧ i.payloadMethods.length > 0) ∧
                     (o.overrideActive = true ↔ i.override)

example : Spec.pre { payloadMethods := ["method1", "method2"], override := true } ∧
          Spec.post { payloadMethods := ["method1", "method2"], override := true }
                    { controlDisplay := true, overrideActive := true } := by
  unfold Spec; decide
