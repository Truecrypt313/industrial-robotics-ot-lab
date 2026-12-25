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
