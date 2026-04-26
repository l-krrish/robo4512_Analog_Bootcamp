v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 230 -80 270 -130 {lab=VDD}
N 270 -130 370 -70 {lab=VDD}
N 200 -80 230 -80 {lab=VDD}
N 340 -70 370 -70 {lab=VDD}
N 170 -80 190 30 {lab=drain_L}
N 170 -80 200 -120 {lab=drain_L}
N 200 -120 340 -110 {lab=drain_L}
N 310 -70 330 30 {lab=Vout}
N 190 90 280 140 {lab=tail}
N 280 140 330 90 {lab=tail}
N 270 260 280 200 {lab=GND}
N 150 30 150 60 {lab=Vin+}
N 290 60 300 40 {lab=Vin-}
N 330 30 360 -30 {lab=Vout}
N 240 170 260 170 {lab=Vbias}
C {sky130_fd_pr/nfet_01v8.sym} 170 60 0 0 {name=M1
L=1
W=20
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 310 60 0 0 {name=M2
L=1
W=20
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 200 -100 1 0 {name=M3
L=1
W=40
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 340 -90 1 0 {name=M4
L=1
W=40
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 260 170 0 0 {name=M5
L=2
W=20
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/vdd.sym} 270 -130 0 0 {name=l1 lab=VDD}
C {devices/gnd.sym} 270 260 0 0 {name=l2 lab=GND}
C {devices/ipin.sym} 150 30 0 0 {name=p0 lab="Vin+"}
C {devices/ipin.sym} 300 40 0 0 {name=p1 lab="Vin-"}
C {devices/opin.sym} 360 -30 0 0 {name=p2 lab=Vout}
C {devices/ipin.sym} 240 170 0 0 {name=p3 lab=Vbias}
C {devices/gnd.sym} 190 60 3 0 {name=l3 lab=GND}
C {devices/gnd.sym} 330 60 3 0 {name=l4 lab=GND}
C {devices/gnd.sym} 280 170 3 0 {name=l5 lab=GND}
