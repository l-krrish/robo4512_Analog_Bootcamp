v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 60 -20 60 -60 {lab=VDD}
N -120 -60 -60 -60 {lab=vin_p}
N -60 -60 -60 -20 {lab=vin_p}
N -60 -20 200 -20 {lab=vin_p}
N -120 0 200 0 {lab=vin_m}
N -120 90 -60 90 {lab=vbias}
N -60 90 -60 20 {lab=vbias}
N -60 20 200 20 {lab=vbias}
C {bootcamp_opamp.sym} 350 0 0 0 {name=x1}
C {devices/vsource.sym} 60 10 0 0 {name=VDD value=1.8 savecurrent=false}
C {devices/vdd.sym} 60 -60 0 0 {name=l4 lab=VDD}
C {devices/gnd.sym} 60 40 0 0 {name=l1 lab=GND}
C {devices/vsource.sym} -120 -30 0 0 {name=VDIFF value=0 savecurrent=false}
C {devices/vsource.sym} -120 30 0 0 {name=VCM value=0.9 savecurrent=false}
C {devices/gnd.sym} -120 60 0 0 {name=l2 lab=GND}
C {devices/vsource.sym} -120 120 0 0 {name=Vbias value=0.6 savecurrent=false}
C {devices/gnd.sym} -120 150 0 0 {name=l3 lab=GND}
C {devices/code_shown.sym} 520 80 0 0 {name=s1 only_toplevel=false value=".control
save all
op
print all
.endc"}
C {sky130_fd_pr/corner.sym} 520 200 0 0 {name=CORNER only_toplevel=false corner=tt}
