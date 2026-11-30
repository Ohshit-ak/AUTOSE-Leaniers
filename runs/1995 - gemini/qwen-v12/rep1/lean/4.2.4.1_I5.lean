import ContractForge
open ContractForge

-- 4.2.4.1/I5: Start-up and shut-down. There are start-up and shut-down procedures that must exist at many different levels: Cold start-up, starting the system from scratch (including time to download all software) should take about 5 minutes. This does not include time to start-up the telescope or instruments. Warm start-up, starting from scratch but also excluding software download time should take about 1 minute. Telescope start-up, measured from end of cold or warm start-up should be about 4 minutes. Instrument start-up, measured from end of telescope start-up, should take 2 minutes or less.There must be a way to shut down all subsystems (hardware and software). All start-ups and shut-downs are to be automatically logged with time stamps, to allow for statistics on system availability.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  deriving DecidableEq, Repr

structure Output where
  coldStartUpMicros : Nat
  warmStartUpMicros : Nat
  telescopeStartUpMicros : Nat
  instrumentStartUpMicros : Nat
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.coldStartUpMicros ≤ 300000000 ∧
                     o.warmStartUpMicros ≤ 60000000 ∧
                     o.telescopeStartUpMicros ≤ 240000000 ∧
                     o.instrumentStartUpMicros ≤ 120000000 ∧
                     o.elapsedMicros ≤ 300000000

example : Spec.pre { coldStartUpMicros := 250000000, warmStartUpMicros := 5000000,
                     telescopeStartUpMicros := 150000000, instrumentStartUpMicros := 10000000,
                     elapsedMicros := 280000000 } ∧
          Spec.post { coldStartUpMicros := 250000000, warmStartUpMicros := 5000000,
                      telescopeStartUpMicros := 150000000, instrumentStartUpMicros := 10000000,
                      elapsedMicros := 280000000 } := by
  unfold Spec; decide
