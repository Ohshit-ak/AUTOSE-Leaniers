import ContractForge
open ContractForge

-- 4.4.7.1: It shall be possible to drive the train backwards in a supervised way (speed and distance) according to information received from trackside

-- L0 spec

structure Input where
  speedLimit : Nat
  distance   : Nat
  deriving DecidableEq, Repr

structure Output where
  speed     : Nat
  distanceTraveled : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.speedLimit ∧ 0 < i.distance
  post := fun i o => (o.speed ≤ i.speedLimit) ∧
                     (o.distanceTraveled ≤ i.distance) ∧
                     (o.distanceTraveled = i.distance → o.speed = i.speedLimit) ∧
                     (o.distanceTraveled < i.distance → o.speed < i.speedLimit)

example : Spec.pre { speedLimit := 10, distance := 50 } ∧
          Spec.post { speedLimit := 10, distance := 50 }
                    { speed := 10, distanceTraveled := 50 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  speed     : Nat
  distanceTraveled : Nat
  distance : Nat
  speedLimit : Nat
  deriving DecidableEq, Repr

def ComputeSpeedContract : Contract Input Mid where
  pre  := fun i => 0 < i.speedLimit ∧ 0 < i.distance
  post := fun i m => (m.speed ≤ i.speedLimit ∧
                     (m.speed = i.speedLimit → m.distanceTraveled = i.distance) ∧
                     (m.speed < i.speedLimit → m.distanceTraveled < i.distance)) ∧ m.distance = i.distance ∧ m.speedLimit = i.speedLimit

def TravelDistanceContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.distanceTraveled = m.distanceTraveled ∧
                     o.speed = m.speed ∧
                     (m.distanceTraveled = m.distance → o.speed = m.speedLimit)



theorem po1 : Contract.Compatible ComputeSpeedContract TravelDistanceContract := by
  discharge_po1 [ComputeSpeedContract, TravelDistanceContract, Spec]

theorem po2 : Contract.Refines (ComputeSpeedContract.seq TravelDistanceContract) Spec := by
  discharge_po2 [ComputeSpeedContract, TravelDistanceContract, Spec]

-- L2 ComputeSpeedContract (success=False)

def ComputeSpeedContractImpl (x : Input) : Mid :=
  { speed := min x.speedLimit x.distance,
    distanceTraveled := min x.distance x.speedLimit,
    distance := x.distance,
    speedLimit := x.speedLimit }

-- L2 TravelDistanceContract (success=False)

def TravelDistanceContractImpl (x : Mid) : Output :=
  { speed := x.speed,
    distanceTraveled := x.distanceTraveled }
