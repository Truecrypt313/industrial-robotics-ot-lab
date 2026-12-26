# Visual evidence and architecture

## Phase 1 — PLC live debugging
![PLC debugger](images/plc-debug.png)

## Phase 2 — Modbus TCP
![Server configuration](images/modbus-server.png)

![Captured traffic](images/wireshark-overview.png)

![Communication sequence](images/modbus-sequence.svg)

Frame 498: Write Single Coil, address 1, value OFF.

![Write request](images/write-coil.png)

Frame 562: Read Coils response, bits 0–2: 1, 0, 1.

![Read response](images/read-coils.png)

## Robot cell concept (not implemented)
The following diagram is a design concept, not a completed simulation.

![Planned robot cell](images/robot-cell.svg)

## Phase 3 — ROS 2 and Gazebo

A UR5e joint trajectory completed successfully; MoveIt interactive motion planning was subsequently tested in RViz2 and Gazebo.

| Robot model | Interactive motion planning |
|---|---|
| ![Robot model in RViz2](images/moveit-model.webp) | ![Gazebo alongside MoveIt in RViz2](images/gazebo-moveit.webp) |

## Phase 3 — URSim and PolyScope

URSim e-Series 5.26.3 ran in Docker on Linux Mint. The simulated robot was initialized, moved manually and programmed through the official PolyScope interface.

![Initial safety configuration](images/ursim-start.png)

### Initialization

| Power off | Idle | Operational |
|---|---|---|
| ![Robot powered off](images/ursim-power-off.webp) | ![Robot booted and idle](images/ursim-idle.webp) | ![Robot in normal mode](images/ursim-operational.webp) |

### Manual motion

| Joint jogging | TCP jogging |
|---|---|
| ![Manual joint movement](images/ursim-joint-jog.webp) | ![TCP position and orientation controls](images/ursim-tcp-jog.webp) |

### Waypoint programming

| Create waypoint | Teach start position |
|---|---|
| ![Create a fixed waypoint](images/ursim-waypoint-create.webp) | ![Teach the start waypoint](images/ursim-waypoint-teach.webp) |

| Motion test | Three-waypoint sequence |
|---|---|
| ![Running a motion test](images/ursim-motion-test.webp) | ![PickAndPlace_01 running](images/ursim-pick-place.webp) |

### Digital I/O

The operator configured a digital-input wait condition and confirmed a response when manually toggling the simulated input. The screenshots show the wait configuration dialog and the simulation I/O panel. The saved program snapshot predates that change.

| Wait configuration | Simulation I/O |
|---|---|
| ![Wait configuration dialog](images/ursim-wait-dialog.webp) | ![Standard digital inputs and outputs](images/ursim-digital-io.webp) |

For the existing local installation, resume with `docker start ursim` and open [PolyScope locally](http://127.0.0.1:6080/vnc.html?autoconnect=true&resize=scale). Programs are stored in `~/.ursim/programs` on the host.

[Universal Robots Docker setup guide](https://docs.universal-robots.com/Universal_Robots_ROS_Documentation/jazzy/doc/ur_client_library/doc/setup/ursim_docker.html)
