import ContractForge
open ContractForge

-- 10.4.4: 10.4.4 In order to provide interoperability, Cab radios will be members of a number of standard groups: Railway emergency call; (M) all train drivers; (M) shunting team; (M) trackside worker. (O)

-- L0 spec

structure Input where
  cabId : Nat
  groups : List String
  deriving DecidableEq, Repr

structure Output where
  cabId : Nat
  groups : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groups.length ≤ 4
  post := fun i o => o.cabId = i.cabId ∧
                     (o.groups = ["Railway emergency call"] ∨
                      o.groups.contains "all train drivers" ∨
                      o.groups.contains "shunting team" ∨
                      o.groups.contains "trackside worker")

example : Spec.pre { cabId := 123, groups := ["Railway emergency call", "all train drivers"] } ∧
          Spec.post { cabId := 123, groups := ["Railway emergency call", "all train drivers"] }
                    { cabId := 123, groups := ["Railway emergency call", "all train drivers"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { cabId := x.cabId,
    groups := if x.groups.contains "all train drivers" then
               x.groups ++ ["Railway emergency call"]
             else if x.groups.contains "shunting team" then
               x.groups ++ ["Railway emergency call"]
             else if x.groups.contains "trackside worker" then
               x.groups ++ ["Railway emergency call"]
             else
               x.groups }
