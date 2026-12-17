v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
B 2 900 -660 1700 -260 {flags=graph
y1=0.20833333
y2=2.2083337
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=2e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node="pin_out
out
in"
color="4 5 8"
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 900 -220 1700 180 {flags=graph
y1=-0.00071
y2=0.0015
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=2e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node=i(vmeas)
color=8
dataset=-1
unitx=1
logx=0
logy=0
}
N 630 -310 670 -310 {
lab=#net1}
N 630 -290 670 -290 {
lab=VSS}
N 630 -270 670 -270 {
lab=out}
N 730 -270 760 -270 {
lab=pin_out}
N 760 -270 760 -240 {
lab=pin_out}
N 760 -270 820 -270 {
lab=pin_out}
N 300 -310 330 -310 {
lab=in}
N 670 -380 670 -370 {
lab=VDD}
C {devices/launcher.sym} 180 -120 0 0 {name=h17 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran

"
}
C {devices/code.sym} 120 -270 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt

"
spice_ignore=false}
C {double_inverter.sym} 480 -290 0 0 {name=x1}
C {devices/vsource.sym} 150 -380 0 0 {name=V1 value=1.8 savecurrent=false}
C {devices/vsource.sym} 220 -380 0 0 {name=V2 value=0 savecurrent=false}
C {devices/lab_wire.sym} 150 -410 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {devices/lab_wire.sym} 220 -410 0 0 {name=p2 sig_type=std_logic lab=VSS}
C {devices/gnd.sym} 150 -350 0 0 {name=l1 lab=GND}
C {devices/gnd.sym} 220 -350 0 0 {name=l2 lab=GND}
C {devices/lab_wire.sym} 670 -380 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {devices/lab_wire.sym} 670 -290 0 0 {name=p4 sig_type=std_logic lab=VSS}
C {devices/lab_wire.sym} 670 -270 0 0 {name=p6 sig_type=std_logic lab=out}
C {devices/res.sym} 700 -270 1 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {devices/capa.sym} 760 -210 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {devices/gnd.sym} 760 -180 0 0 {name=l3 lab=GND}
C {devices/lab_wire.sym} 820 -270 0 0 {name=p7 sig_type=std_logic lab=pin_out}
C {devices/simulator_commands_shown.sym} 460 -180 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false 
value="
* ngspice commands
.options savecurrents
vin in 0 pulse 0 1.8 5n 1n 1n 50n 100n

.control
save all
tran 100p 200n

write testbench.raw

.endc
"}
C {devices/ipin.sym} 300 -310 0 0 {name=p5 lab=in}
C {devices/ammeter.sym} 670 -340 0 0 {name=Vmeas savecurrent=true}
