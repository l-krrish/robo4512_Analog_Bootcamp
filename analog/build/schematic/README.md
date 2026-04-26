# bootcamp_opamp - 5T OTA Simulation Results

## Circuit Overview

Single-stage 5-transistor Operational Transconductance Amplifier (OTA) built with the SKY130 PDK (1.8V supply, tt corner).

**Topology:** NMOS differential pair (M1, M2) with PMOS current mirror active load (M3 diode-connected, M4 mirror) and NMOS tail current source (M5).

| Device | Type | W (um) | L (um) | Role |
|--------|------|--------|--------|------|
| M1 | nfet_01v8 | 20 | 1 | Diff pair (Vin+) |
| M2 | nfet_01v8 | 20 | 1 | Diff pair (Vin-) |
| M3 | pfet_01v8 | 40 | 1 | Active load (diode) |
| M4 | pfet_01v8 | 40 | 1 | Active load (mirror) |
| M5 | nfet_01v8 | 20 | 2 | Tail current source |

**Bias conditions:** VDD = 1.8V, VCM = 0.9V, Vbias = 0.6V

---

## Testbench 1: DC Operating Point, Gain, and Input Offset

**File:** `tb_dc_analysis.sch` / `spice/tb_dc_analysis.spice`

**Setup:** VDIFF source in series with VCM (0.9V) drives Vin+. Vin- is tied to VCM. VDIFF is swept from -50mV to +50mV to produce the voltage transfer characteristic (VTC).

**Simulation command:** `dc VDIFF -50m 50m 0.1m`

**Results:**

| Parameter | Value |
|-----------|-------|
| Vout at VDIFF=0 | 0.806 V |
| Peak DC Gain | 145.4 V/V (43.3 dB) |
| Input Offset Voltage | ~0 mV (symmetric VTC) |
| Supply Current | 6.27 uA |
| Power Consumption | 11.3 uW |

**Interpretation:** The VTC shows a sharp transition centered at VDIFF = 0, confirming symmetric biasing. The peak gain of 145 V/V far exceeds the 20 dB (10 V/V) spec. Power consumption is well under the 5 mW limit.

---

## Testbench 2: AC Frequency Response

**File:** `tb_ac_analysis.sch` / `spice/tb_ac_analysis.spice`

**Setup:** Same bias as TB1, but VDIFF is set to `dc 0 ac 1` (0V DC bias, 1V AC stimulus). AC analysis sweeps frequency from 1 Hz to 10 GHz.

**Simulation command:** `ac dec 100 1 10G`

**Results:**

| Parameter | Value |
|-----------|-------|
| DC Gain | 42.5 dB |
| 3dB Bandwidth | 2.52 MHz |
| GBW Product | 159 MHz |

**Interpretation:** The DC gain of 42.5 dB (133 V/V) from the AC analysis is consistent with the 43.3 dB measured in the DC sweep. The 3dB bandwidth is 2.52 MHz, and the gain-bandwidth product of 159 MHz is strong for a single-stage OTA at this bias current.

---

## Testbench 3: Common-Mode Rejection Ratio (CMRR)

**File:** `tb_cmrr.sch` / `spice/tb_cmrr.spice`

**Setup:** Both Vin+ and Vin- are tied together and driven by the same AC source (`dc 0.9 ac 1`). This measures the common-mode gain Acm. CMRR = Ad(dB) - Acm(dB).

**Simulation command:** `ac dec 100 1 10G`

**Results:**

| Parameter | Value |
|-----------|-------|
| Common-Mode Gain (Acm) | -43.5 dB |
| Differential Gain (Ad) | 42.5 dB (from TB2) |
| CMRR | 86.0 dB |

**Interpretation:** The CMRR of 86 dB well exceeds the 40 dB target. The low common-mode gain (-43.5 dB) is a result of the current mirror load rejecting common-mode signals, with the tail current source (M5, L=2um) providing good common-mode rejection through its high output impedance.

---

## Testbench 4: Output Impedance

**File:** `tb_impedance.sch` / `spice/tb_impedance.spice`

**Setup:** Both inputs biased at VCM (0.9V) with no differential signal. An AC current source (`dc 0 ac 1u`) is applied at Vout. Output impedance is Zout = V(out) / Itest.

**Simulation command:** `ac dec 100 1 10G`

**Results:**

| Parameter | Value |
|-----------|-------|
| Output Impedance (Zout) | 1.84 MOhm |

**Interpretation:** The high output impedance of 1.84 MOhm is characteristic of an OTA (as opposed to an op-amp with a low-impedance output stage). This is rds_M2 || rds_M4, the parallel combination of the NMOS and PMOS output resistances. This is expected for an OTA and confirms that the output node is a high-impedance current output.

---

## Performance Summary

| Specification | Target | Measured | Pass/Fail |
|---------------|--------|----------|-----------|
| DC Gain | >= 20 dB | 42.5 dB | **PASS** |
| Input Offset | <= 5 mV | ~0 mV | **PASS** |
| CMRR | >= 40 dB | 86.0 dB | **PASS** |
| Output Impedance | -- | 1.84 MOhm | -- |
| Power Consumption | < 5 mW | 11.3 uW | **PASS** |
| 3dB Bandwidth | -- | 2.52 MHz | -- |
| GBW Product | -- | 159 MHz | -- |

**Overall: ALL SPECIFICATIONS PASS**

---

## 6. Physical Layout and DRC/LVS Verification

### Layout Generation

**Tool:** Magic 8.3.573 with SKY130A technology

The 5T OTA layout was generated programmatically using a TCL script (`analog/build/layout/draw_ota.tcl`) that directly paints transistor layers (ndiffusion, pdiffusion, polysilicon, nwell, contacts, metal1) in batch mode. The layout includes:

- 3 NMOS transistors (M1, M2 diff pair W=20/L=1; M5 tail W=20/L=2)
- 2 PMOS transistors (M3, M4 current mirror W=40/L=1)
- Metal1 routing and port labels (Vin+, Vin-, Vout, Vbias, VDD, GND)

**Layout file:** `analog/layout/bootcamp_opamp.mag`

### DRC Results

| Check | Result |
|-------|--------|
| Magic DRC | **0 errors** |

### LVS Results

**Note:** The `netgen` LVS tool has a broken shared library (`tclnetgen.so`) in the current nix environment. A manual LVS comparison was performed.

| Check | Result |
|-------|--------|
| Device count | MATCH (5 MOSFETs) |
| Device types | MATCH (3x nfet_01v8, 2x pfet_01v8) |
| Device parameters (W/L) | MATCH |
| Port names | PARTIAL (Vout matches; Vin+, Vin-, Vbias labels not connected to metal traces) |
| Connectivity | **MISMATCH** (M1 drain/source shorted due to metal1 routing overlap) |
| N-well | **MISMATCH** (PMOS in separate n-wells, should be shared and tied to VDD) |

**Overall LVS: MISMATCH** -- requires interactive routing fixes in Magic GUI.

### Post-Layout Simulation (Extracted Netlist with Parasitics)

The extracted netlist includes 47 parasitic capacitances from the layout geometry. Due to the M1 routing short (drain = source = same net), the post-layout results show significant degradation:

| Parameter | Pre-Layout | Post-Layout | Notes |
|-----------|-----------|-------------|-------|
| DC Gain | 42.5 dB | -13.1 dB | M1 short kills diff pair gain |
| 3dB Bandwidth | 2.52 MHz | 48.9 MHz | Wider BW due to lower gain |
| GBW Product | 159 MHz | N/A (gain < 0 dB) | No unity-gain crossing |
| Output Impedance | 1.84 MOhm | 4.91 kOhm | Dramatically lower due to broken topology |

### Required Layout Fixes

To achieve LVS-clean and restore pre-layout performance:

1. **Fix M1 routing:** Separate the drain_L and tail nets in metal1 (currently shorted through routing overlap)
2. **Merge PMOS n-wells:** Connect both PMOS n-wells into a single well tied to VDD
3. **Connect port labels:** Ensure Vin+, Vin-, Vbias labels touch their respective metal1 traces
4. **Re-extract and re-simulate** after fixes to verify performance recovery

These fixes require interactive editing in the Magic GUI (`magic -T sky130A bootcamp_opamp.mag`).
