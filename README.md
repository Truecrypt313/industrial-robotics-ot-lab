# Industrial Robotics & OT Security Lab

A hands-on learning project focused on industrial automation,
robotics system integration and OT cybersecurity.

## Project Roadmap

- [x] Phase 1 - PLC Programming
- [ ] Phase 2 - Modbus TCP Communication
- [ ] Phase 3 - Robotics System Integration
- [ ] Phase 4 - OT Cybersecurity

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
