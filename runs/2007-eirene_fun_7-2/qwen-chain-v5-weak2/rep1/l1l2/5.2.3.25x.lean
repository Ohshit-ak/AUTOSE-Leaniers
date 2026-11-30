import ContractForge
open ContractForge

-- 5.2.3.25x: 5.2.3.25x If directed network selection and/or automatic network selection are implemented, the driver shall be informed by means of an audible and visual indication of the new network identity whenever a network change takes place without user intervention. (M) Register and deregister train number

-- L0 spec

structure Input where
  trainNumber : String
  networkIdentity : String
  deriving DecidableEq, Repr

structure Output where
  trainNumber : String
  networkIdentity : String
  indication : Bool
  deriving DecidableEq, Repr

-- IMPL: Network change indication

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.networkIdentity ≠ ""
  post := fun i o => (o.indication = true ↔
    (i.networkIdentity ≠ o.networkIdentity ∧
     (i.networkIdentity = "newNetwork" ∨ i.networkIdentity = "anotherNetwork"))) ∧
    (o.indication = false ↔
      (i.networkIdentity = o.networkIdentity ∧
       (i.networkIdentity = "newNetwork" ∨ i.networkIdentity = "anotherNetwork")))

example : Spec.pre { trainNumber := "12345", networkIdentity := "oldNetwork" } ∧ ¬ Spec.post { trainNumber := "12345", networkIdentity := "oldNetwork" } { trainNumber := "12345", networkIdentity := "newNetwork", indication := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { trainNumber := x.trainNumber,
    networkIdentity := if x.networkIdentity = "newNetwork" ∨ x.networkIdentity = "anotherNetwork" then x.networkIdentity else "oldNetwork",
    indication := decide (x.networkIdentity ≠ (if x.networkIdentity = "newNetwork" ∨ x.networkIdentity = "anotherNetwork" then x.networkIdentity else "oldNetwork") ∧ (x.networkIdentity = "newNetwork" ∨ x.networkIdentity = "anotherNetwork")) }
