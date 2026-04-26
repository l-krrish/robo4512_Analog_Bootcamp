load bootcamp_opamp

# Fix A: Reconnect M1 source to tail bus (bridge the gap)
box 600 -300 1160 -200
paint metal1
puts "Fix A done: Bus bridge painted"

# Fix B: Paint poly contacts at all 5 gate via positions
# Layer name is "pc" (not "polycontact") per sky130A tech
# pc = pcontact = polyc = polycont = polycut

# M1 gate
box 400 2460 740 2800
paint pc
paint locali
puts "Fix B: M1 gate pc+li"

# M2 gate
box 3400 2460 3740 2800
paint pc
paint locali
puts "Fix B: M2 gate pc+li"

# M3 gate (PMOS, contact below active)
box 400 6200 740 6540
paint pc
paint locali
puts "Fix B: M3 gate pc+li"

# M4 gate
box 3400 6200 3740 6540
paint pc
paint locali
puts "Fix B: M4 gate pc+li"

# M5 gate
box 1650 -3540 1990 -3200
paint pc
paint locali
puts "Fix B: M5 gate pc+li"

# Fix C: Remove ALL old labels
box -2000 -12000 8000 26000
erase labels
puts "Fix C: All labels erased"

# Place 6 correct labels on metal1 with port declarations
box 150 7150 350 7350
label VDD n m1
port make VDD
puts "Port VDD"

box 1350 -5850 1550 -5650
label GND n m1
port make GND
puts "Port GND"

box 450 2500 700 2750
label Vin+ n m1
port make Vin+
puts "Port Vin+"

box 3450 2500 3700 2750
label Vin- n m1
port make Vin-
puts "Port Vin-"

box 4000 3500 4200 3700
label Vout n m1
port make Vout
puts "Port Vout"

box 1700 -3500 1950 -3300
label Vbias n m1
port make Vbias
puts "Port Vbias"

# Save
save bootcamp_opamp
puts "=== Saved ==="

# DRC
drc check
drc count

# Extract
extract all
ext2spice lvs
ext2spice
puts "=== Done ==="

quit -noprompt
