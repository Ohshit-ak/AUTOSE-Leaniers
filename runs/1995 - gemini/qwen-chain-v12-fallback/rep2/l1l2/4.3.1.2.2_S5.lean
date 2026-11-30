import ContractForge
open ContractForge

-- 4.3.1.2.2/S5: A client can communicate with an arbitrary number of servers.

-- L0 spec

structure Input where
  clientID : Nat
  servers  : List Nat
  deriving DecidableEq, Repr

structure Output where
  clientID : Nat
  servers  : List Nat
  messages : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.clientID = i.clientID ∧
                     o.servers = i.servers ∧
                     o.messages.length = i.servers.length

example : Spec.pre { clientID := 1, servers := [2, 3, 4] } ∧
          Spec.post { clientID := 1, servers := [2, 3, 4] }
                    { clientID := 1, servers := [2, 3, 4], messages := ["Server 2 responded", "Server 3 responded", "Server 4 responded"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { clientID := x.clientID,
    servers := x.servers,
    messages := List.replicate x.servers.length "Server responded" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
