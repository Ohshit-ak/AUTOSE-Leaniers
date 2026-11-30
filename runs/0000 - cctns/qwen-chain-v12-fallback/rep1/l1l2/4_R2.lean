import ContractForge
open ContractForge

-- 4/R2: The solution should send alerts (e.g., email, SMS) to the user if the user chooses to whenever any action has been taken on the alert.

-- L0 spec

structure Alert where
  user   : String
  message: String
  sent   : Nat
  deriving DecidableEq, Repr

structure Input where
  user   : String
  message: String
  sent   : Nat
  action : String
  deriving DecidableEq, Repr

structure Output where
  user   : String
  message: String
  sent   : Nat
  alertSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.user ≠ "" ∧ i.message ≠ "" ∧ 0 < i.sent
  post := fun i o => o.alertSent = true ↔
    (i.action = "send" → o.sent = i.sent + 1) ∧
    (i.action = "send" → o.user = i.user) ∧
    (i.action = "send" → o.message = i.message)

example : Spec.pre { user := "user1", message := "Alert message", sent := 1, action := "send" } ∧
          Spec.post { user := "user1", message := "Alert message", sent := 1, action := "send" }
                    { user := "user1", message := "Alert message", sent := 2, alertSent := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { user := x.user, message := x.message, sent := if x.action = "send" then x.sent + 1 else x.sent, alertSent := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
