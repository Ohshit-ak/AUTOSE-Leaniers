import ContractForge
open ContractForge

-- 4/ease-of-use/R9: Where the System employs a graphical user interface, it must allow users to customise it. Customisation should include, but need not be limited to the following changes: menu contents; layout of screens; use of function keys; on-screen colours, fonts and font sizes;

-- L0 spec

structure Input where
  menuContents   : List String
  screenLayout   : List String
  functionKeys  : List String
  onScreenColors : List String
  fonts         : List String
  fontSizes     : List Nat
  deriving DecidableEq, Repr

structure Output where
  menuContents   : List String
  screenLayout   : List String
  functionKeys  : List String
  onScreenColors : List String
  fonts         : List String
  fontSizes     : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.menuContents = i.menuContents ∧
                     o.screenLayout = i.screenLayout ∧
                     o.functionKeys = i.functionKeys ∧
                     o.onScreenColors = i.onScreenColors ∧
                     o.fonts = i.fonts ∧
                     o.fontSizes = i.fontSizes

example : Spec.pre { menuContents := ["File", "Edit", "View"],
                     screenLayout := ["Home", "Settings"],
                     functionKeys := ["F1", "F2", "F3"],
                     onScreenColors := ["blue", "green", "red"],
                     fonts := ["Arial", "Times New Roman"],
                     fontSizes := [12, 14, 16] } ∧
          Spec.post { menuContents := ["File", "Edit", "View"],
                      screenLayout := ["Home", "Settings"],
                      functionKeys := ["F1", "F2", "F3"],
                      onScreenColors := ["blue", "green", "red"],
                      fonts := ["Arial", "Times New Roman"],
                      fontSizes := [12, 14, 16] }
                    { menuContents := ["File", "Edit", "View"],
                      screenLayout := ["Home", "Settings"],
                      functionKeys := ["F1", "F2", "F3"],
                      onScreenColors := ["blue", "green", "red"],
                      fonts := ["Arial", "Times New Roman"],
                      fontSizes := [12, 14, 16] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { menuContents := x.menuContents,
    screenLayout := x.screenLayout,
    functionKeys := x.functionKeys,
    onScreenColors := x.onScreenColors,
    fonts := x.fonts,
    fontSizes := x.fontSizes }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
