import ContractForge
open ContractForge

-- 5.2.3.36: 5.2.3.36 Where an on-train bus is connected to the Cab radio, deregistration of functional numbers can be performed on an individual basis and also by the train driver, by one action for all users (including the driver), at the end of the journey when the train number is no longer associated with the train. (O) Register and deregister stock number (engine/coach number)

-- L0 spec

structure Train where
  trainNumber : String
  deriving DecidableEq, Repr

structure FunctionalNumber where
  number : String
  registered : Bool
  deriving DecidableEq, Repr

structure Input where
  trainNumber : String
  functionalNumbers : List FunctionalNumber
  deregisterAll : Bool
  deriving DecidableEq, Repr

structure Output where
  trainNumber : String
  functionalNumbers : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.functionalNumbers.Nodup
  post := fun i o =>
    (o.trainNumber = i.trainNumber) ∧
    (o.functionalNumbers.length = i.functionalNumbers.length) ∧
    (∀ fn ∈ i.functionalNumbers, o.functionalNumbers.contains fn ∧
      (fn.registered = true ↔ fn.registered = true) ∨
      (fn.registered = false ↔ fn.registered = false)) ∧
    (i.trainNumber = o.trainNumber ∧
     (∃ fn ∈ i.functionalNumbers, fn.registered = false) →
      (∀ fn ∈ o.functionalNumbers, fn.registered = false) ↔ i.deregisterAll) ∧
    (i.deregisterAll = false →
      (∀ fn ∈ o.functionalNumbers, fn.registered = fn.registered))

example : Spec.pre { trainNumber := "12345", functionalNumbers := [ { number := "A", registered := true }, { number := "B", registered := true } ], deregisterAll := true } ∧ Spec.post { trainNumber := "12345", functionalNumbers := [ { number := "A", registered := true }, { number := "B", registered := true } ], deregisterAll := true } { trainNumber := "12345", functionalNumbers := [ { number := "A", registered := true }, { number := "B", registered := true } ] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  trainNumber : String
  functionalNumbers : List FunctionalNumber
  deregisterAll : Bool
  deriving DecidableEq, Repr

def ComputeMidContract : Contract Input Mid where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.functionalNumbers.Nodup
  post := fun i m => (m.trainNumber = i.trainNumber) ∧
                     (m.functionalNumbers.length = i.functionalNumbers.length) ∧
                     (∀ fn ∈ i.functionalNumbers, m.functionalNumbers.contains fn ∧
                       (fn.registered = true ↔ fn.registered = true) ∨
                       (fn.registered = false ↔ fn.registered = false))

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.trainNumber = m.trainNumber) ∧
                     (o.functionalNumbers.length = m.functionalNumbers.length) ∧
                     (∀ fn ∈ m.functionalNumbers, o.functionalNumbers.contains fn ∧
                       (fn.registered = true ↔ fn.registered = true) ∨
                       (fn.registered = false ↔ fn.registered = false)) ∧
                     (m.trainNumber = o.trainNumber ∧
                      (∃ fn ∈ m.functionalNumbers, fn.registered = false) →
                      (∀ fn ∈ o.functionalNumbers, fn.registered = false) ↔ m.deregisterAll) ∧
                     (m.deregisterAll = false →
                      (∀ fn ∈ o.functionalNumbers, fn.registered = fn.registered))
