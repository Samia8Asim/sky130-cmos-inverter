v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 80 -120 80 -90 {lab=Y}
N 80 -110 90 -110 {lab=Y}
N 90 -110 170 -110 {lab=Y}
N 80 -130 80 -120 {lab=Y}
N 80 -220 80 -190 {lab=VDD}
N 80 -30 80 -0 {lab=GND}
N 80 -60 130 -60 {lab=GND}
N 130 -60 130 -0 {lab=GND}
N 80 -0 130 0 {lab=GND}
N 80 -220 120 -220 {lab=VDD}
N 120 -220 120 -160 {lab=VDD}
N 80 -160 120 -160 {lab=VDD}
N 80 0 80 10 {lab=GND}
N 80 -230 80 -220 {lab=VDD}
N 40 -160 40 -60 {lab=A}
N -40 -110 40 -110 {lab=A}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 60 -60 0 0 {name=M1
W=1
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 60 -160 0 0 {name=M2
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {iopin.sym} 80 -230 3 0 {name=p1 lab=VDD
}
C {iopin.sym} 80 10 1 0 {name=p2 lab=GND
}
C {ipin.sym} -40 -110 0 0 {name=p3 lab=A}
C {opin.sym} 170 -110 0 0 {name=p4 lab=Y}
