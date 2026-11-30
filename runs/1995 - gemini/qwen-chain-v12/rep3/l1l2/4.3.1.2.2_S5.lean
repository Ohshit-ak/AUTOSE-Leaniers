import ContractForge
open ContractForge

-- 4.3.1.2.2/S5: A client can communicate with an arbitrary number of servers.

-- L0 spec

structure Input where
  servers : List String
  deriving DecidableEq, Repr

structure Output where
  responses : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.servers.Nodup
  post := fun i o => o.responses.length = i.servers.length ∧
                     (∀ j ∈ i.servers, o.responses.contains j)

example : Spec.pre { servers := ["server1", "server2"] } ∧
          Spec.post { servers := ["server1", "server2"] }
                    { responses := ["server1", "server2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { responses := x.servers }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
