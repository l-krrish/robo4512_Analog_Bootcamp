v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 60 -20 60 -60 {lab=VDD}
N -120 20 -60 20 {lab=#net1}
N -60 20 -60 50 {lab=#net1}
N -60 30 100 30 {lab=#net1}
N -60 50 100 50 {lab=#net1}
N -120 120 -40 120 {lab=#net2}
N -40 70 -40 120 {lab=#net2}
N -40 70 100 70 {lab=#net2}
C {bootcamp_opamp.sym} 250 50 0 0 {name=x1}
C {devices/vsource.sym} 60 10 0 0 {name=VDD value=1.8 savecurrent=false}
C {devices/vdd.sym} 60 -60 0 0 {name=l4 lab=VDD}
C {devices/gnd.sym} 60 40 0 0 {name=l1 lab=GND}
C {devices/vsource.sym} -120 50 0 0 {name=VCM_AC value="dc 0.9 ac 1" savecurrent=false}
C {devices/gnd.sym} -120 80 0 0 {name=l2 lab=GND}
C {devices/vsource.sym} -120 150 0 0 {name=Vbias value=0.6 savecurrent=false}
C {devices/gnd.sym} -120 180 0 0 {name=l3 lab=GND}
C {devices/code_shown.sym} 450 150 0 0 {name=s1 only_toplevel=false value=".control
save all
op
ac dec 100 1 10G
let acm_db = db(v(net3))
plot acm_db title 'Common-Mode Gain (dB)' ylabel 'dB'
meas ac cm_gain max acm_db
print cm_gain
.endc"}
C {sky130_fd_pr/corner.sym} 450 270 0 0 {name=CORNER only_toplevel=false corner=tt}
