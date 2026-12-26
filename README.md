# Industrial Robotics & OT Security Lab

A hands-on learning project focused on industrial automation,
robotics system integration and OT cybersecurity.

**Status: Closed — 26 December 2026 (simulation and learning portfolio).**

| Workstream | Result |
|---|---|
| PLC programming | Completed: conveyor logic and live debugging |
| Modbus TCP | Completed: coil read/write and Wireshark analysis |
| Industrial robotics | Completed at simulator level: ROS 2 motion and PolyScope programming |
| OT security | Basic protocol observations; dedicated security exercise not performed |

## Phase 1 - Conveyor Control

A virtual PLC controls a conveyor motor based on a start
signal and a package detection sensor.

### Technology Stack

- OpenPLC Editor v4
- OpenPLC Runtime v4
- Docker
- Structured Text (IEC 61131-3)
- Linux Mint

### PLC Logic

    ConveyMotor := StartButton AND NOT PackageSensor;

### Variables

| Variable | Type | Description |
|---|---|---|
| StartButton | BOOL | Start signal |
| PackageSensor | BOOL | Package detection |
| ConveyMotor | BOOL | Conveyor motor control |

### Expected Behavior

| StartButton | PackageSensor | ConveyMotor |
|---|---|---|
| FALSE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| TRUE | FALSE | TRUE |
| TRUE | TRUE | FALSE |

### Results

- PLC cycle time: 20 ms
- Successful compilation and deployment
- PLC runtime state: RUNNING
- Live debugging and variable forcing tested successfully

### Runtime Setup

    docker run -d \
      --name openplc-runtime \
      -p 127.0.0.1:8443:8443 \
      --cap-add=SYS_NICE \
      --cap-add=SYS_RESOURCE \
      -v openplc-runtime-data:/var/run/runtime \
      ghcr.io/autonomy-logic/openplc-runtime:latest

Open the ConveyorControl project in OpenPLC Editor,
connect to 127.0.0.1, build, upload and start the PLC.

## Disclaimer

This project is intended for educational purposes in an
isolated virtual laboratory, not for production machinery.

## Phase 2 - Modbus TCP Communication

### Configuration

- Modbus TCP Server: OpenPLC Runtime v4
- TCP Port: 502
- Unit ID: 1
- Modbus Client: mbpoll
- Network Analysis: Wireshark

### Address Mapping

| Variable | IEC Address | Coil Address |
|---|---|---|
| StartButton | %QX0.0 | 0 |
| PackageSensor | %QX0.1 | 1 |
| ConveyMotor | %QX0.2 | 2 |

### Validated Results

- Successful TCP connection
- Remote reading and writing of coils
- Automatic conveyor motor activation and deactivation
- Packet analysis using Wireshark
- Function Code 0x01: Read Coils
- Function Code 0x05: Write Single Coil
- Observed read response time: approximately 0.327 ms

### Security Findings

Classic Modbus TCP exposes process data and control
commands without protocol-level encryption or authentication.

The laboratory uses simulated inputs mapped to writable
output coils for educational purposes.

## Phase 3 - Industrial Robot Programming

![UR5e running a taught waypoint sequence in PolyScope](docs/images/ursim-pick-place.webp)

- **ROS 2 Jazzy / Gazebo Harmonic / RViz2 / MoveIt 2:** inspected joint states, sent a successful joint trajectory and tested interactive motion planning.
- **Universal Robots URSim / PolyScope 5.26.3:** commissioned a simulated UR5e, jogged joints and TCP, and taught a three-waypoint MoveJ sequence (start, pickup and placement).
- **Digital I/O:** tested a wait condition on simulated digital input 0; the operator manually changed the input and confirmed the robot responded.

[Saved URSim waypoint program](robotics/ursim/) · [ROS 2 launch configuration](robotics/launch/)

## Project Conclusion

The PLC, network communication and robot motion were tested individually. The robot's digital input test was manual; direct PLC-to-robot communication, physical gripping, camera inspection and a complete automated sorting cell were not implemented. Classic Modbus security limitations were identified, but no dedicated OT security assessment was performed. The project is intentionally closed at this scope.

## System Architecture (Concept Only)

![Robot Cell](docs/images/robot-cell.svg)

## Visual Documentation

[View screenshots and technical analysis](docs/visual-evidence.md)
