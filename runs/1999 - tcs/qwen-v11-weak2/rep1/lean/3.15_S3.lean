import ContractForge
open ContractForge

-- 3.15/S3: Support for the TCS shall be in accordance with the Integrated Logistical Support Plan (ILSP) and the maintenance concepts and policies of the individual Services. [SSS504] All TCS Operator Manuals and Technical Manuals shall be verified and validated prior to initial operational test. [SSS529] TCS transport and storage containers shall be reusable and enable the operators to set-up equipment within the established timelines in their ORDs. [SSS505] The TCS shall adhere to DoD regulations and policy governing military standards for logistics, Petroleum, Oil and Lubricants (POL), Test, Measurement, and Diagnostic Equipment (TMDE), tools, and other support items. [SSS506] Standard tools, TMDE, repair parts, and lubricants shall be used to maintain the TCS.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  operatorManuals : List String
  technicalManuals : List String
  transportContainers : List String
  storageContainers : List String
  deriving DecidableEq, Repr

structure Output where
  verified : Bool
  reusable : Bool
  setupTimelines : Bool
  adheresToDoD : Bool
  toolsUsed : Bool
  tmdeUsed : Bool
  repairPartsUsed : Bool
  lubricantsUsed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operatorManuals.Nodup ∧ i.technicalManuals.Nodup
  post := fun i o => o.verified = true ↔
    i.operatorManuals.all (fun m => m.all Char.isAlnum) ∧
    i.technicalManuals.all (fun m => m.all Char.isAlnum) ∧
    i.transportContainers.all (fun c => c.all Char.isAlnum) ∧
    i.storageContainers.all (fun c => c.all Char.isAlnum) ∧
    o.reusable = true ↔
    i.transportContainers.Nodup ∧
    i.storageContainers.Nodup ∧
    o.setupTimelines = true ↔
    i.transportContainers.length = i.storageContainers.length ∧
    o.adheresToDoD = true ↔
    i.transportContainers.all (fun c => c.all Char.isAlnum) ∧
    i.storageContainers.all (fun c => c.all Char.isAlnum) ∧
    o.toolsUsed = true ↔
    i.transportContainers.all (fun c => c.all Char.isAlnum) ∧
    i.storageContainers.all (fun c => c.all Char.isAlnum) ∧
    o.tmdeUsed = true ↔
    i.transportContainers.all (fun c => c.all Char.isAlnum) ∧
    i.storageContainers.all (fun c => c.all Char.isAlnum) ∧
    o.repairPartsUsed = true ↔
    i.transportContainers.all (fun c => c.all Char.isAlnum) ∧
    i.storageContainers.all (fun c => c.all Char.isAlnum) ∧
    o.lubricantsUsed = true ↔
    i.transportContainers.all (fun c => c.all Char.isAlnum) ∧
    i.storageContainers.all (fun c => c.all Char.isAlnum)

example : Spec.pre { operatorManuals := ["manual1", "manual2"], technicalManuals := ["tech1", "tech2"],
                     transportContainers := ["cont1", "cont2"], storageContainers := ["cont3", "cont4"] } ∧
          Spec.post { operatorManuals := ["manual1", "manual2"], technicalManuals := ["tech1", "tech2"],
                      transportContainers := ["cont1", "cont2"], storageContainers := ["cont3", "cont4"] }
                    { verified := true, reusable := true, setupTimelines := true, adheresToDoD := true,
                      toolsUsed := true, tmdeUsed := true, repairPartsUsed := true, lubricantsUsed := true } := by
  unfold Spec; decide
