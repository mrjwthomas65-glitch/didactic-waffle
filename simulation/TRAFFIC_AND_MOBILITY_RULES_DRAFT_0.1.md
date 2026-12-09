# FIVE-MILE GHOST — Traffic and Mobility Simulation Rules
**Status:** Draft 0.1 — proposed written-code specification, not implemented or tested.  
**Authority:** Project owner retains final authority.

## 1. Purpose
Traffic is part of the living world, not background decoration. Vehicle movement, merging traffic, pedestrians, road conditions, signals, weather, emergency access, and congestion must follow explicit, testable simulation rules.

## 2. Core traffic entities
- RoadSegment and RoadNetwork
- Lane and LaneConnection
- Intersection and Junction
- TrafficSignal and Sign
- Vehicle and VehicleType
- DriverAgent and DrivingPolicy
- Pedestrian and Crossing
- Cyclist and MicromobilityUser
- SpeedLimit and RightOfWayRule
- TrafficIncident and RoadClosure
- Queue and TrafficFlowObservation
- EmergencyVehicle and PriorityRequest
- WeatherRoadCondition and VisibilityCondition

Each entity has a stable ID, location, jurisdiction, state, version, and provenance where relevant.

## 3. Written traffic behavior
Traffic behavior must be implemented as explicit rules and state transitions, not improvised visual animation. Rules must account for:
- Lane direction, permitted movements, speed limits, and road markings.
- Safe following distance and collision avoidance.
- Intersections, stop controls, signals, and right-of-way.
- Lane changes, turn lanes, on-ramps, off-ramps, and merging.
- Pedestrian crossings, cyclists, school zones, and accessibility.
- Visibility, wind, rain, snow, ice, debris, and road damage.
- Construction, blocked lanes, incidents, and detours.
- Emergency vehicle passage and safe yielding behavior.
- Jurisdiction-specific traffic rules and effective dates.

## 4. Merging traffic
A merge is a coordinated interaction between vehicles and road geometry. The simulation should:
1. Detect the merge area, lane ending, and permitted merge direction.
2. Estimate vehicle positions, speeds, gaps, and safe following distances.
3. Select a safe gap using a documented driving policy.
4. Account for vehicles already established in the continuing lane and applicable local rules.
5. Signal or represent intent where the vehicle type supports it.
6. Adjust speed smoothly without creating an unsafe abrupt stop.
7. Recalculate when another vehicle changes speed or occupies the intended gap.
8. Record a collision, near miss, blocked merge, or traffic queue as a world event when appropriate.

Do not hard-code one universal zipper-merge or right-of-way rule for every country and road design. Make the behavior configurable by road geometry and jurisdiction. Keep emergency access and vulnerable road users in the safety model.

## 5. Simulation architecture
Separate:
- Road geometry and legal constraints.
- Vehicle movement and physics approximation.
- Driver-agent decision policy.
- Traffic signal and intersection control.
- Pedestrian and cyclist behavior.
- Weather and road-surface effects.
- Incident and emergency-response integration.
- Visual rendering and audio.

The visual layer must reflect authoritative simulation state. It must not independently invent vehicle positions or traffic outcomes.

## 6. Determinism, scale, and performance
Use fixed or controlled simulation steps where practical. Define conflict resolution for vehicles requesting the same space. Use spatial partitioning and level-of-detail simulation for distant traffic. Record simulation version and relevant inputs so important events can be replayed and investigated.

Do not claim realistic traffic at global scale without measured validation. Define target vehicle density, frame time, collision rates, and behavior quality for each test environment.

## 7. Verification scenarios
Test at minimum:
- Two lanes merging with light, medium, and heavy traffic.
- Short on-ramp and long acceleration lane.
- Stop-and-go congestion near a merge.
- Vehicle yielding to another vehicle under the selected jurisdiction's rule.
- Lane closure and roadwork.
- Rain, wind, reduced visibility, and slippery roads.
- Pedestrian crossing near a junction.
- Emergency vehicle approaching queued traffic.
- Network delay or simulation pause without duplicate movement.
- Replay of the same initial conditions to check deterministic behavior.

Measure collisions, unsafe gaps, abrupt braking, deadlocks, throughput, and rule compliance. Have human reviewers assess whether behavior is understandable and believable.

## 8. Status
This is a written-code design provision only. No traffic engine, vehicle AI, road network, or merge behavior is claimed to be implemented or tested. Implementation requires a selected engine, defined first playable location, jurisdictional rules, and measurable acceptance tests.
