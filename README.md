# Parking Meter Finite State Machine (FSM) in VHDL

A sequential logic design and simulation project developed using **VHDL in Xilinx Vivado**. This repository demonstrates the implementation of a finite state machine (FSM) system designed to manage a parking meter system, controlling coin insertion, ticket issuance, and parking capacity tracking using synchronous sequential logic.

## Tech Stack

<p align="center">
  <img src="https://img.shields.io/badge/VHDL-00599C?style=for-the-badge&logoWidth=40" alt="VHDL">
  <img src="https://img.shields.io/badge/Xilinx_Vivado-E05A47?style=for-the-badge&logoWidth=40" alt="Vivado">
</p>

- **Language:** VHDL
- **EDA Tool / IDE:** Xilinx Vivado
- **Simulation:** Behavioral Simulation & Waveform Analysis

---

## Objective  
The goal of this project is to design, model, and simulate a **finite state machine (FSM)** system for a parking meter controller using **VHDL in Vivado**.  
By completing this project, the student will:  
- Model synchronous sequential machines using **Mealy** and **Moore** state machine paradigms.
- Design state transition tables, derive boolean logic equations via **Karnaugh maps**, and implement D and J-K Flip-Flop logic.
- Verify FSM behavior through waveform simulation covering full parking cycles, resets, and capacity overflow flags.

---

## Problem Statement  
The system controls a parking lot facility composed of two main interconnected sequential sub-systems[cite: 1]:
1. **Coin & Ticket Controller (Parking Meter Machine):** Manages coin detection (`X`) and ticket dispensing (`Z`) based on the current occupancy status (`Y = FULL`)[cite: 1].
2. **Capacity Counter Machine:** Tracks the number of parked vehicles across 5 capacity states ($S_0$ to $S_4$, representing 0 to 4 spaces).

- **System Inputs:** `X` (Coin inserted), `Y` (Full signal flag).
- **System Outputs:** `Z` (Ticket issuance signal), `FULL` (Capacity reached signal).

---

## FSM Operation & State Transitions

### 1. Parking Meter Control (Coin & Ticket)
The coin machine receives input `X` (coin inserted) and `Y` (`FULL` status) to transition states ($Q$) and output a ticket (`Z`):

| Input X (Coin) | Input Y (FULL) | Current State ($Q$) | Next State ($D$) | Output Z (Ticket) |
|:--------------:|:--------------:|:-------------------:|:----------------:|:-----------------:|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 1 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 0 | 1 |

---

### 2. Space Counter Machine
Tracks the available spaces ($S_0 \rightarrow 0$ spaces to $S_4 \rightarrow 4$ spaces). When 4 cars enter ($S_4$), the `Z` (`FULL`) signal asserts `1` to block further entry.

- **State Next-State Expressions (D Flip-Flops):**
  - $D_1 = X \cdot Q_1' \cdot Q_0 + X' \cdot Q_1 + Q_1 \cdot Q_0$
  - $D_0 = X \cdot Q_0' + X' \cdot Q_0$

- **Excitation Equations (J-K Flip-Flops):**
  - $J_1 = D_1$, $K_1 = D_1'$
  - $J_0 = D_0$, $K_0 = D_0'$

---

## Project Structure  

Each module is implemented in VHDL with corresponding structural diagrams and test benches.

- **`ParkingMeter_FSM.vhd`** – Top-level FSM architecture integrating coin validation and space capacity counter logic[cite: 1].
- **`FlipFlop_D.vhd`** – D Flip-Flop structural implementation for state storage.
- **`FlipFlop_JK.vhd`** – J-K Flip-Flop excitation implementation for state storage.
- **`TB_ParkingMeter.vhd`** – Testbench providing simulation stimulus vectors for entry cycles, resets, and capacity testing.

---

## Simulation Plan  

**Simulation Test Scenarios:**

| Sequence Step | Condition / Action | Expected System Reaction |
|:-------------:|:-------------------|:-------------------------|
| **1** | System Initialization & Reset | Parking empty, state reset to 0, `FULL = 0`. |
| **2** | First Vehicle Entry (Cycle 1 & 2) | Coin inserted, ticket generated, space count increments to 1. |
| **3** | Vehicle Entry up to Capacity | Spaces increment sequentially ($S_0 \rightarrow S_4$). |
| **4** | Capacity Reached (4 Cars) | System sets `FULL = 1`, blocking new tickets upon coin insertion. |
| **5** | Master Reset | Parking reset back to empty state ($S_0$). |

---

## Simulation Waveforms & Verification  

### 1. Initial State & Empty Parking
**Empty parking lot condition upon system reset (`RST = 1`):**  
![aparcamiento vacio,rst1,full1](img/aparcamiento%20vacio,rst1,full1.png)

---

### 2. Vehicle 1 Entry Sequence
**First vehicle inserts coin – Cycle 1 (Processing coin insertion):**  
![coche 1, ciclo1](img/coche%201,%20ciclo1.png)  

**First vehicle entry – Cycle 2 (Dispensing ticket and updating occupancy count):**  
![coche 1, ciclo2](img/coche%201,%20ciclo2.png)

---

### 3. Maximum Capacity Reached (4 Vehicles)
**Fourth vehicle arrives, parking lot reaches full capacity (`FULL = 1` asserted):**  
![coche4, ciclo1, full 1](img/coche4,%20ciclo1,%20full%201.png)

---

### 4. Parking Reset Cycle
**System reset cycle resetting occupancy state back to initial empty configuration:**  
![reseteo aparcamiento, ciclo 2](img/reseteo%20aparcamiento,%20ciclo%202.png)

---

## Discussion of Results  

### a. Flip-Flop Implementation Comparison
Both **D** and **J-K Flip-Flop** state machine implementations display identical behavioral output waveforms. Because both circuit designs adhere strictly to the same state transition table and excitation Boolean logic, their functional output matches regardless of the internal flip-flop switching architecture.

### b. Mealy vs. Moore FSM Architecture
- **Moore Machine:** The outputs depend solely on the current state $Q$. This simplifies output decoding logic but might delay output response until the next active clock edge.
- **Mealy Machine:** Outputs depend on both current state $Q$ and present inputs ($X, Y$). This results in faster, more reactive responses to asynchronous inputs (such as coin insertion), though at the cost of potential glitches and slightly more complex state diagrams.

### c. Vehicle Exit Control Mechanism
To support parking egress control (subtracting vehicles as they leave):
1. An additional input signal, `VEHICLE_OUT`, is introduced to detect exiting vehicles.
2. The counter FSM logic is modified to decrement the state index ($S_n \rightarrow S_{n-1}$) upon assertion of `VEHICLE_OUT`, with boundary checks preventing underflow below $S_0$.
3. As soon as the count drops below 4 ($S_4$), the `FULL` signal de-asserts (`FULL = 0`), automatically allowing the system to resume ticket issuance.
