import ContractForge
open ContractForge

-- 3.3.1.6/S2: The TCS shall have an interface to a source of current navigation information. [SSS321] As a minimum this information will include the location of all data terminals, launch and recovery sites, and the controlling TCS.
-- compiles: False · rejects_bad_example: None · checked: False

structure Location where
  name   : String
  lat    : Nat
  lon    : Nat
  deriving DecidableEq, Repr

structure Input where
  dataTerminals : List Location
  launchSites   : List Location
  recoverySites : List Location
  controllingTCS : Location
  deriving DecidableEq, Repr

structure Output where
  currentNavigationInfo : List Location
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dataTerminals.Nodup ∧ i.launchSites.Nodup ∧ i.recoverySites.Nodup ∧ i.controllingTCS ∈ i.dataTerminals ∪ i.launchSites ∪ i.recoverySites
  post := fun i o => o.currentNavigationInfo.length = i.dataTerminals.length + i.launchSites.length + i.recoverySites.length + 1 ∧
                     (∀ l ∈ o.currentNavigationInfo, l ∈ i.dataTerminals ∪ i.launchSites ∪ i.recoverySites) ∧
                     (i.controllingTCS ∈ o.currentNavigationInfo)

example : Spec.pre { dataTerminals := [{ name := "DT1", lat := 1, lon := 1 },
                                        { name := "DT2", lat := 2, lon := 2 }],
                     launchSites := [{ name := "LS1", lat := 3, lon := 3 }],
                     recoverySites := [{ name := "RS1", lat := 4, lon := 4 }],
                     controllingTCS := { name := "CTCS", lat := 5, lon := 5 } } ∧
          Spec.post { dataTerminals := [{ name := "DT1", lat := 1, lon := 1 },
                                         { name := "DT2", lat := 2, lon := 2 }],
                      launchSites := [{ name := "LS1", lat := 3, lon := 3 }],
                      recoverySites := [{ name := "RS1", lat := 4, lon := 4 }],
                      controllingTCS := { name := "CTCS", lat := 5, lon := 5 } }
                    { currentNavigationInfo := [{ name := "DT1", lat := 1, lon := 1 },
                                                { name := "DT2", lat := 2, lon := 2 },
                                                { name := "LS1", lat := 3, lon := 3 },
                                                { name := "RS1", lat := 4, lon := 4 },
                                                { name := "CTCS", lat := 5, lon := 5 }] } := by
  unfold Spec; decide
