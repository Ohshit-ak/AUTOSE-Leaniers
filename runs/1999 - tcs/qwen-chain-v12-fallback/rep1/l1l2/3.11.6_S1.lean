import ContractForge
open ContractForge

-- 3.11.6/S1: Hardware and software shall be selected for use in the TCS with the goal of providing ease of future changes to the TCS elements. [SSS418] The object of portability for the TCS is to select or develop hardware which will readily host emerging software packages and software which will be as independent of host hardware as possible.

-- L0 spec

structure Input where
  hardware : String
  software : String
  deriving DecidableEq, Repr

structure Output where
  hardware : String
  software : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.hardware = i.hardware ∧ o.software = i.software) ∨
                     (o.hardware ≠ i.hardware ∧ o.software = i.software ∧
                      -- The hardware can support the software
                      (o.hardware.contains "emerging" ∨ o.hardware.contains "flexible" ∨
                       o.hardware.contains "modular" ∨ o.hardware.contains "adaptable")) ∧
                     (o.software ≠ i.software ∧ o.hardware = i.hardware ∧
                      -- The software is independent of the host hardware
                      o.software.contains "independent" ∨
                      o.software.contains "portable" ∨
                      o.software.contains "cross-platform")

example : Spec.pre { hardware := "emerging", software := "independent" } ∧
          Spec.post { hardware := "emerging", software := "independent" } { hardware := "emerging", software := "independent" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { hardware := x.hardware,
    software := if x.hardware.contains "emerging" ∨ x.hardware.contains "flexible" ∨ x.hardware.contains "modular" ∨ x.hardware.contains "adaptable" then
                  if x.software.contains "independent" ∨ x.software.contains "portable" ∨ x.software.contains "cross-platform" then
                    "independent"
                  else
                    "independent"
                else
                  if x.software.contains "independent" ∨ x.software.contains "portable" ∨ x.software.contains "cross-platform" then
                    "dependent"
                  else
                    "dependent" }
