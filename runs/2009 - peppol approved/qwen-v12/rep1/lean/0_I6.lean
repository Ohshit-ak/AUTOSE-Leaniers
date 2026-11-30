import ContractForge
open ContractForge

-- 0/I6: The VCD services which will compile VCD packages in five pilot member states (after the PEPPOL enlargement procedure, three new pilots have been added to WP 2): These VCD services will implement a number of services to query and collect evidences from different issuing bodies and to pack the individual evidences into a full VCD package thereby also extracting certain metadata and context specific data which will facilitate machine-readability and quick evaluation of a VCD package.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  pilotStates : List String
  evidences   : List String
  metadata    : List String
  contextData : List String
  deriving DecidableEq, Repr

structure Output where
  vcdPackage : String
  metadata   : List String
  contextData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.pilotStates.Nodup ∧ i.evidences.Nodup ∧ i.metadata.Nodup ∧ i.contextData.Nodup
  post := fun i o => o.vcdPackage = i.pilotStates.joinWith "," ++ "VCD" ++ i.evidences.joinWith "," ++ "metadata:" ++ i.metadata.joinWith "," ++ "context:" ++ i.contextData.joinWith ","

example : Spec.pre { pilotStates := ["DE", "IT", "ES", "FR", "NL"], evidences := ["evid1", "evid2", "evid3"], metadata := ["meta1", "meta2"], contextData := ["ctx1", "ctx2"] } ∧
          Spec.post { pilotStates := ["DE", "IT", "ES", "FR", "NL"], evidences := ["evid1", "evid2", "evid3"], metadata := ["meta1", "meta2"], contextData := ["ctx1", "ctx2"] }
                    { vcdPackage := "DE,IT,ES,FR,NLVCDevid1,evid2,evid3metadata:meta1,meta2context:ctx1,ctx2", metadata := ["meta1", "meta2"], contextData := ["ctx1", "ctx2"] } := by
  unfold Spec; decide
