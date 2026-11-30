import ContractForge
open ContractForge

-- 4.2/S4: Messages can then be sent bi-directionally between the server and network elements.

-- L0 spec

structure Message where
  content : String
  deriving DecidableEq, Repr

structure Input where
  serverMessages : List Message
  networkElements : List String
  deriving DecidableEq, Repr

structure Output where
  serverMessages : List Message
  networkElementMessages : List Message
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.serverMessages.Nodup ∧ i.networkElements.Nodup
  post := fun i o => o.serverMessages = i.serverMessages ∧
                     (o.networkElementMessages.length = i.serverMessages.length) ∧
                     (∀ m ∈ o.networkElementMessages, ∃ n ∈ i.networkElements, m.content = n)

example : Spec.pre { serverMessages := [{ content := "msg1" }], networkElements := ["ne1"] } ∧
          Spec.post { serverMessages := [{ content := "msg1" }], networkElements := ["ne1"] }
                     { serverMessages := [{ content := "msg1" }], networkElementMessages := [{ content := "ne1" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { serverMessages := x.serverMessages,
    networkElementMessages := x.serverMessages.filter (fun m => ∃ n ∈ x.networkElements, m.content = n) }
