load bootcamp_opamp

# ---- Fix: Connect M4 source to VDD via metal2 ----
# M4 source (x=3070..3450) is not connected to VDD.
# The drain_L metal1 column blocks any metal1 horizontal route,
# so we bridge M3 source (VDD) to M4 source using via1 + metal2.

# Via1 on M3 source (over existing metal1)
box 150 7150 350 7350
paint via
paint m2

# Via1 on M4 source (over existing metal1)
box 3150 7150 3350 7350
paint via
paint m2

# Metal2 horizontal bus connecting both PMOS sources
box 100 7100 3400 7400
paint m2
puts "VDD metal2 bus painted"

# ---- Fix: Remove ALL labels (bigger box) ----
box -5000 -15000 10000 30000
erase labels
puts "All labels erased"

# ---- Place correct labels with ports ----
# Using just "port make" (no args) since one label per box

box 150 7150 350 7350
label VDD n m1
port make
puts "port VDD ok"

box 1350 -5850 1550 -5650
label GND n m1
port make
puts "port GND ok"

box 450 2500 700 2750
label Vin+ n m1
port make
puts "port Vin+ ok"

box 3450 2500 3700 2750
label Vin- n m1
port make
puts "port Vin- ok"

box 4000 3500 4200 3700
label Vout n m1
port make
puts "port Vout ok"

box 1700 -3500 1950 -3300
label Vbias n m1
port make
puts "port Vbias ok"

# ---- Save, DRC, Extract ----
save bootcamp_opamp
drc check
drc count
extract all
ext2spice lvs
ext2spice
puts "=== fix_layout2 complete ==="
quit -noprompt
