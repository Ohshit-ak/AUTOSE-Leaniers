import ContractForge
open ContractForge

-- 5.2.3.25: 5.2.3.25 A visual confirmation of the new network identity shall be given to the driver when a manually initiated network change has been completed successfully. (M) 5.2.3.25v Directed network selection is suitable for crossing international borders. (I) Automatic network selection 5.2.3.25vi The Cab radio should be capable of selecting the mobile radio network automatically from a list of suitable networks (see section 10.5). (O) 5.2.3.25vii If automatic network selection is implemented, it shall be possible for the driver to activate and deactivate automatic network selection. (M) 5.2.3.25viii Automatic network selection shall not be used for international border crossing. (M) 5.2.3.25x If directed network selection and/or automatic network selection are implemented, the driver shall be informed by means of an audible and visual indication of the new network identity whenever a network change takes place without user intervention. (M) Register and deregister train number

-- L0 spec

structure Input where
  networkIdentity : String
  automaticallySelected : Bool
  deriving DecidableEq, Repr

structure Output where
  networkIdentity : String
  visuallyConfirmed : Bool
  deriving DecidableEq, Repr

-- IMPL: Directed and automatic network selection are used to change the network identity.

def Spec : Contract Input Output where
  pre  := fun i => i.networkIdentity ≠ ""
  post := fun i o => (o.visuallyConfirmed = true ↔
    (i.automaticallySelected = true →
      o.networkIdentity ≠ i.networkIdentity ∧
      o.networkIdentity ≠ "international_border" ∧
      (i.networkIdentity = "international_border" →
        o.networkIdentity = i.networkIdentity)) ∧
    (i.automaticallySelected = false →
      o.networkIdentity = i.networkIdentity))

example : Spec.pre { networkIdentity := "new_network", automaticallySelected := false } ∧
          Spec.post { networkIdentity := "new_network", automaticallySelected := false }
                    { networkIdentity := "new_network", visuallyConfirmed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { networkIdentity := x.networkIdentity, visuallyConfirmed := 
    (x.automaticallySelected = true →
      x.networkIdentity ≠ x.networkIdentity ∧
      x.networkIdentity ≠ "international_border" ∧
      (x.networkIdentity = "international_border" →
        x.networkIdentity = x.networkIdentity)) ∧
    (x.automaticallySelected = false →
      x.networkIdentity = x.networkIdentity) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
