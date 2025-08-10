# Round Robin Arbiter in SystemVerilog

## 📌 Overview

This project implements a **4-requester Round Robin Arbiter** in SystemVerilog. The design ensures fair access to shared resources among multiple requesters using a rotating priority scheme.

The arbiter is composed of modular components:
- A **priority encoder**
- A **ring counter** for rotating tokens
- The **round-robin arbiter** itself
- Full-featured **testbenches** for each module

---

## 🧱 Module Descriptions

### 1. `priority_logic`

Implements a simple priority encoder that grants access to the first active input (lowest index) when `en` is high.

**Ports:**
- `clk`: Clock signal  
- `reset_n`: Asynchronous active-low reset  
- `en`: Enable signal  
- `In[3:0]`: Input requests  
- `out[3:0]`: Grant output based on priority

---

### 2. `ring_counter`

Implements a 4-bit ring counter that generates a circulating token. This token rotates on each clock cycle to alter the priority dynamically in the round-robin scheme.

**Ports:**
- `clk`: Clock signal  
- `reset_n`: Asynchronous active-low reset  
- `Count[3:0]`: Output rotating token

---

### 3. `Round_Robin_Arbiter`

The top-level module implementing the round-robin arbitration logic using one `ring_counter` and four instantiations of the `priority_logic` module, each with rotated request inputs.

**Ports:**
- `clk`: Clock  
- `reset_n`: Reset  
- `req[3:0]`: Request signals from requesters  
- `grant[3:0]`: One-hot encoded grant signal

---

## 🧪 Testbenches

### ✅ `tb_priority_logic`

Tests different combinations of requests and enable signals to verify priority encoding.

### ✅ `ring_counter_tb`

Validates ring counter rotation and reset behavior.

### ✅ `Round_Robin_Arbiter_tb`

Simulates a full round-robin arbitration scenario:
- Tests single and multiple active requesters
- Validates fairness and rotation
- Includes varied request patterns

---

## 📦 Applications

The round-robin arbiter is widely used in digital systems requiring fair and efficient resource allocation. Typical use cases include:

- **Bus Arbitration**: Managing multiple master devices (e.g., CPUs, DMA controllers) accessing a shared bus.
- **Memory Controllers**: Handling memory access requests from multiple sources.
- **Network-on-Chip (NoC)**: Ensuring fair packet routing in mesh or torus topologies.
- **I/O Scheduling**: Prioritizing device access to shared communication lines or buffers.
- **Multiprocessor Systems**: Granting shared cache, interconnect, or I/O access across cores.
- **FPGA Designs**: Managing access to shared IP cores or modules.

Round-robin arbitration guarantees **starvation-free** and **predictable** access, making it ideal for real-time and embedded systems.

---

## ▶️ How to Run

You can simulate the design using any standard SystemVerilog simulator like:

- **ModelSim / QuestaSim**
- **Vivado Simulator**
- **Icarus Verilog + GTKWave**
- **Synopsys VCS**

## 🧩 File Structure
├── priority_logic.sv
├── ring_counter.sv
├── Round_Robin_Arbiter.sv
├── tb_priority_logic.sv
├── ring_counter_tb.sv
├── Round_Robin_Arbiter_tb.sv
└── README.md




