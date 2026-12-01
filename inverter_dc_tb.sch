v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -300 -30 -300 10 {lab=Vin}
N -360 -30 -360 10 {lab=Vdd}
N -180 -20 -150 -20 {lab=Vin}
N 0 -80 0 -50 {lab=Vdd}
N 130 0 170 0 {lab=Vout}
C {vsource.sym} -360 40 0 0 {name=Vdd value=1.8 savecurrent=false}
C {vsource.sym} -300 40 0 0 {name=Vin value=0 savecurrent=false}
C {gnd.sym} 0 40 0 0 {name=l1 lab=0}
C {gnd.sym} -300 70 0 0 {name=l2 lab=0}
C {gnd.sym} -360 70 0 0 {name=l3 lab=0}
C {lab_pin.sym} -360 -30 0 0 {name=p1 sig_type=std_logic lab=Vdd}
C {lab_pin.sym} -300 -30 0 0 {name=p2 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -180 -20 0 0 {name=p3 sig_type=std_logic lab=Vin}
C {lab_pin.sym} 0 -80 0 0 {name=p4 sig_type=std_logic lab=Vdd}
C {lab_pin.sym} 170 0 0 1 {name=p5 sig_type=std_logic lab=Vout}
C {devices/code.sym} -400 -190 0 0 {name=TT_MODELS only_toplevel=true format="tcleval( @value )" value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
" spice_ignore=false}
C {devices/code_shown.sym} 260 -120 0 0 {name=NGSPICE only_toplevel=true value="
.include /foss/designs/sky130-cmos-inverter/inverter.pex.spice
.option savecurrents
.control
save all
dc Vin 0 1.8 0.1
plot v(Vin) v(Vout)
.endc
" }
C {inverter.sym} 0 0 0 0 {name=x1}
