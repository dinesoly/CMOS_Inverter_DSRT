v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N -260 -210 -260 -130 {lab=#net1}
N -50 -210 -50 -180 {lab=#net1}
N -260 -210 -50 -210 {lab=#net1}
N -260 -70 -260 -0 {lab=GND}
N -50 -10 -50 0 {lab=GND}
N -260 -0 -50 0 {lab=GND}
N -120 -150 -90 -150 {lab=in}
N -120 -40 -90 -40 {lab=in}
N -120 -150 -120 -40 {lab=in}
N -180 -100 -120 -100 {lab=in}
N -180 -40 -180 -0 {lab=GND}
N -50 -120 -50 -70 {lab=out}
N -50 -100 20 -100 {lab=out}
N -50 -150 -10 -150 {lab=#net1}
N -10 -210 -10 -150 {lab=#net1}
N -50 -210 -10 -210 {lab=#net1}
N -50 -40 -10 -40 {lab=GND}
N -10 -40 -10 -0 {lab=GND}
N -50 0 -10 0 {lab=GND}
N -140 0 -140 20 {lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} -70 -40 0 0 {name=M1
W=7
L=0.15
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
C {sky130_fd_pr/pfet_01v8.sym} -70 -150 0 0 {name=M2
W=21
L=0.15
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
C {vsource.sym} -260 -100 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} -180 -70 0 0 {name=V2 value="pulse(0 1.8 0 1n 1n 5n 10n)" savecurrent=false}
C {lab_pin.sym} -180 -100 0 0 {name=p1 sig_type=std_logic lab=in}
C {lab_pin.sym} 20 -100 2 0 {name=p2 sig_type=std_logic lab=out}
C {gnd.sym} -140 20 0 0 {name=l1 lab=GND}
C {code_shown.sym} -120 100 0 0 {name=COMMANDS 
only_toplevel=false 
value="
.lib /foss/pdks/sky130A/libs.tech/combined/sky130.lib.spice tt
.option wnflag=0
.option savecurrents
.control
save all
tran 0.1 20n
plot v(in) v(out)
.endc
"
}
