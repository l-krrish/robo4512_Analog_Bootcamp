v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 60 -60 60 -20 {lab=VDD}
N -120 -10 -60 -10 {lab=#net1}
N -60 -10 -60 30 {lab=#net1}
N -60 30 100 30 {lab=#net1}
N -120 50 100 50 {lab=#net2}
N -120 160 -60 160 {lab=#net3}
N -60 70 -60 160 {lab=#net3}
N -60 70 100 70 {lab=#net3}
C {bootcamp_opamp.sym} 250 50 0 0 {name=x1}
C {devices/vsource.sym} 60 10 0 0 {name=VDD value=1.8 savecurrent=false}
C {devices/vdd.sym} 60 -60 0 0 {name=l4 lab=VDD}
C {devices/gnd.sym} 60 40 0 0 {name=l1 lab=GND}
C {devices/vsource.sym} -120 20 0 0 {name=VDIFF value=0 savecurrent=false}
C {devices/vsource.sym} -120 80 0 0 {name=VCM value=0.9 savecurrent=false}
C {devices/gnd.sym} -120 110 0 0 {name=l2 lab=GND}
C {devices/vsource.sym} -120 190 0 0 {name=Vbias value=0.6 savecurrent=false}
C {devices/gnd.sym} -120 220 0 0 {name=l3 lab=GND}
C {devices/code_shown.sym} 450 150 0 0 {name=s1 only_toplevel=false value=".control
save all
dc VDIFF -50m 50m 0.1m
plot v(net4) vs v(net1)-v(net2) title 'VTC'
meas dc vout_at_zero find v(net4) at=0
let gain = deriv(v(net4))
plot gain title 'Gain'
print maximum(gain)
.endc"}
C {sky130_fd_pr/corner.sym} 450 270 0 0 {name=CORNER only_toplevel=false corner=tt}
