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
N 400 40 440 40 {lab=#net3}
C {bootcamp_opamp.sym} 250 50 0 0 {name=x1}
C {devices/vsource.sym} 60 10 0 0 {name=VDD value=1.8 savecurrent=false}
C {devices/vdd.sym} 60 -60 0 0 {name=l4 lab=VDD}
C {devices/gnd.sym} 60 40 0 0 {name=l1 lab=GND}
C {devices/vsource.sym} -120 50 0 0 {name=VCM value=0.9 savecurrent=false}
C {devices/gnd.sym} -120 80 0 0 {name=l2 lab=GND}
C {devices/vsource.sym} -120 150 0 0 {name=Vbias value=0.6 savecurrent=false}
C {devices/gnd.sym} -120 180 0 0 {name=l3 lab=GND}
C {devices/isource.sym} 440 70 0 0 {name=Itest value="dc 0 ac 1u" savecurrent=true}
C {devices/gnd.sym} 440 100 0 0 {name=l5 lab=GND}
C {devices/code_shown.sym} 520 150 0 0 {name=s1 only_toplevel=false value=".control
save all
op
ac dec 100 1 10G
let zout = v(net3) / 1e-6
let zout_mag = mag(zout)
plot zout_mag title 'Output Impedance (Ohm)' ylog
meas ac zout_dc find zout_mag at=1
print zout_dc
.endc"}
C {sky130_fd_pr/corner.sym} 520 270 0 0 {name=CORNER only_toplevel=false corner=tt}
