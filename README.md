# Sky130 CMOS Inverter

Design, simulation, physical layout, and verification (DRC, LVS, PEX) of a CMOS inverter using the **SkyWater 130nm (sky130A) PDK and open-source EDA tools (Xschem, Ngspice, Magic, KLayout, and Netgen**).

---

## Reference Tutorials (YouTube)
* EDA Tools & Environment Setup: [Watch Tool Installation Guide]https://youtu.be/AiFTwKdS2V4?si=xF9d12plUEU44hru
* Project Walkthrough & Design Flow: [Watch CMOS Inverter Tutorial]https://youtube.com/playlist?list=PLtzXUac_Lg4htlryCzLIrDcrKopoCz_dT&si=chGuWcElbX00JaTt

---

## 1. Circuit Specifications & Sizing
* Process Technology: SkyWater 130nm (sky130A)
* Supply Voltage ($V_{DD}$): 1.8 V
* **PMOS (M2, pfet_01v8):** $W = 1\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$ (nf = 1)
* **NMOS (M1, nfet_01v8):** $W = 1\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$ (nf = 1)

---

## 2. Schematic, Symbol & Testbench

### CMOS Inverter Schematic (inv_sch)
![CMOS Inverter Schematic](images/inv_sch.png)[span_1](start_span)[span_1](end_span)

### Inverter Symbol (inv_sym)
![CMOS Inverter Symbol](images/inv_sym.png)[span_2](start_span)[span_2](end_span)

### DC Analysis Testbench (inverter_dc_tb_sch)
![DC Testbench](images/inverter_dc_tb_sch.png)[span_3](start_span)[span_3](end_span)

---

## 3. Simulation Results (Ngspice)

### Voltage Transfer Characteristic ($V_{in}$ vs. $V_{out}$)
![DC VTC Curve](images/vi_vs_vout.png)

* Switching Threshold ($V_M$): $\approx 0.85\text{ V}$ (from DC sweep crossover)
* Noise Margins ($NM_H$, $NM_L$): Estimated visually from the transition region ($\approx 0.90\text{ V}$ / $\approx 0.65\text{ V}$); exact $-1$ slope points can be measured in Ngspice.
---

## 4. Physical Layout (Magic & KLayout)

### Magic Layout (magic_layout)
![Magic Layout](images/magic_layout.png)[span_5](start_span)[span_5](end_span)

### KLayout GDS View (klayout)
![KLayout View](images/Klayout.png)[span_6](start_span)[span_6](end_span)

### Verification Summary
* DRC (Magic): 0 errors (inverter.magic.drc)
* LVS (Netgen): Netlists match (inverter.magic.lvs)
* PEX: Parasitic extraction script included (pex_inverter.tcl)

---

## 5. Repository Structure
`text
sky130-cmos-inverter/
├── README.md
├── .gitignore
├── inverter.sch          # Xschem schematic
├── inverter.sym          # Inverter symbol
├── inverter_dc_tb.sch    # DC simulation testbench
├── inverter.mag          # Magic physical layout
├── inverter.gds          # Exported GDSII layout
├── pex_inverter.tcl      # Parasitic extraction script
├── inverter.magic.drc    # DRC verification report
├── inverter.magic.lvs    # LVS verification report
├── xschemrc              # Xschem project configuration
└── images/               # Schematic, simulation, and layout screenshots