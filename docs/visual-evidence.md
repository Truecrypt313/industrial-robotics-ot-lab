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

## Phase 3 — Planned robot cell
The following diagram is a design concept, not a completed simulation.

![Planned robot cell](images/robot-cell.svg)

## Phase 3 — UR5e simulator setup

URSim e-Series 5.26.3 started in Docker on Linux Mint. Firefox connected to
PolyScope through noVNC. The simulated robot is powered off and the initial
safety configuration awaits operator review. No motion has been tested.

![PolyScope showing the initial safety limits and Power off status](images/ursim-start.png)

To resume after stopping the simulator, run `docker start ursim` and open
[PolyScope locally](http://127.0.0.1:6080/vnc.html?autoconnect=true&resize=scale).
Only the browser port is published on loopback. Programs and installations
are stored in `~/.ursim/programs` on the host.

[Universal Robots Docker setup guide](https://docs.universal-robots.com/Universal_Robots_ROS_Documentation/jazzy/doc/ur_client_library/doc/setup/ursim_docker.html)
