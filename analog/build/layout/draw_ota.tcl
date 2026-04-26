# ============================================================
# 5T OTA Layout for SKY130A - Direct paint approach
# No gencell (requires GUI) - draw devices with paint commands
# Coordinates in lambda (1 lambda = 0.005um with magscale 1 2)
# ============================================================

load bootcamp_opamp -force
select top cell
erase *

# ============================================================
# Helper: Draw an NMOS transistor at (ox, oy) with W and L
# W, L in microns -> internal = um * 200
# ============================================================
proc draw_nfet {ox oy w_um l_um name} {
    # 1 internal magic unit = 0.01 um with this magscale, so multiply microns by 100
    set w [expr {int($w_um * 100)}]
    set l [expr {int($l_um * 100)}]
    set sd_len 520
    set poly_ext 260
    set cont_size 340
    set cont_space 100

    # Active area (ndiffusion): source + gate + drain
    set x0 $ox
    set y0 $oy
    set x1 [expr {$ox + $sd_len + $l + $sd_len}]
    set y1 [expr {$oy + $w}]
    box $x0 $y0 $x1 $y1
    paint ndiffusion

    # Gate poly crossing active area
    set gx0 [expr {$ox + $sd_len}]
    set gy0 [expr {$oy - $poly_ext}]
    set gx1 [expr {$gx0 + $l}]
    set gy1 [expr {$y1 + $poly_ext}]
    box $gx0 $gy0 $gx1 $gy1
    paint polysilicon

    # Source contact (ndiff contact -> LI)
    set scx0 [expr {$ox + 90}]
    set scy0 [expr {$oy + 90}]
    set scx1 [expr {$scx0 + $cont_size}]
    set scy1 [expr {$scy0 + $cont_size}]
    box $scx0 $scy0 $scx1 $scy1
    paint ndcontact

    # Drain contact
    set dcx0 [expr {$ox + $sd_len + $l + 90}]
    set dcy0 [expr {$oy + 90}]
    set dcx1 [expr {$dcx0 + $cont_size}]
    set dcy1 [expr {$dcy0 + $cont_size}]
    box $dcx0 $dcy0 $dcx1 $dcy1
    paint ndcontact

    # Local interconnect over source
    box $scx0 $scy0 $scx1 $scy1
    paint locali

    # Local interconnect over drain
    box $dcx0 $dcy0 $dcx1 $dcy1
    paint locali

    # M1 via on source
    box $scx0 $scy0 $scx1 $scy1
    paint viali

    # M1 via on drain
    box $dcx0 $dcy0 $dcx1 $dcy1
    paint viali

    # Metal1 on source
    set mx0 [expr {$scx0 - 20}]
    set my0 [expr {$scy0 - 20}]
    set mx1 [expr {$scx1 + 20}]
    set my1 [expr {$scy1 + 20}]
    box $mx0 $my0 $mx1 $my1
    paint metal1

    # Metal1 on drain
    set mx0 [expr {$dcx0 - 20}]
    set my0 [expr {$dcy0 - 20}]
    set mx1 [expr {$dcx1 + 20}]
    set my1 [expr {$dcy1 + 20}]
    box $mx0 $my0 $mx1 $my1
    paint metal1

    # Poly contact for gate (above the active)
    set pcx0 [expr {$gx0 + ($l - $cont_size) / 2}]
    set pcy0 [expr {$gy1 + 200}]
    set pcx1 [expr {$pcx0 + $cont_size}]
    set pcy1 [expr {$pcy0 + $cont_size}]
    box $pcx0 $pcy0 $pcx1 $pcy1
    paint polycontact

    # Poly extension to gate contact
    box $gx0 $gy1 $gx1 $pcy1
    paint polysilicon

    # LI on gate contact
    box $pcx0 $pcy0 $pcx1 $pcy1
    paint locali

    # M1 via on gate contact
    box $pcx0 $pcy0 $pcx1 $pcy1
    paint viali

    # M1 on gate contact
    box [expr {$pcx0 - 20}] [expr {$pcy0 - 20}] [expr {$pcx1 + 20}] [expr {$pcy1 + 20}]
    paint metal1
}

# ============================================================
# Helper: Draw a PFET at (ox, oy) with W and L
# Same as NFET but with pdiffusion + nwell
# ============================================================
proc draw_pfet {ox oy w_um l_um name} {
    # 1 internal magic unit = 0.01 um with this magscale, so multiply microns by 100
    set w [expr {int($w_um * 100)}]
    set l [expr {int($l_um * 100)}]
    set sd_len 520
    set poly_ext 260
    set cont_size 340
    set cont_space 100
    set nwell_ext 740

    # N-well enclosing entire device
    set nx0 [expr {$ox - $nwell_ext}]
    set ny0 [expr {$oy - $nwell_ext - $poly_ext}]
    set nx1 [expr {$ox + $sd_len + $l + $sd_len + $nwell_ext}]
    set ny1 [expr {$oy + $w + $nwell_ext + $poly_ext + 700}]
    box $nx0 $ny0 $nx1 $ny1
    paint nwell

    # Active area (pdiffusion)
    set x0 $ox
    set y0 $oy
    set x1 [expr {$ox + $sd_len + $l + $sd_len}]
    set y1 [expr {$oy + $w}]
    box $x0 $y0 $x1 $y1
    paint pdiffusion

    # Gate poly
    set gx0 [expr {$ox + $sd_len}]
    set gy0 [expr {$oy - $poly_ext}]
    set gx1 [expr {$gx0 + $l}]
    set gy1 [expr {$y1 + $poly_ext}]
    box $gx0 $gy0 $gx1 $gy1
    paint polysilicon

    # Source contact (pdiff contact)
    set scx0 [expr {$ox + 90}]
    set scy0 [expr {$oy + 90}]
    set scx1 [expr {$scx0 + $cont_size}]
    set scy1 [expr {$scy0 + $cont_size}]
    box $scx0 $scy0 $scx1 $scy1
    paint pdcontact

    # Drain contact
    set dcx0 [expr {$ox + $sd_len + $l + 90}]
    set dcy0 [expr {$oy + 90}]
    set dcx1 [expr {$dcx0 + $cont_size}]
    set dcy1 [expr {$dcy0 + $cont_size}]
    box $dcx0 $dcy0 $dcx1 $dcy1
    paint pdcontact

    # Local interconnect
    box $scx0 $scy0 $scx1 $scy1
    paint locali
    box $dcx0 $dcy0 $dcx1 $dcy1
    paint locali

    # M1 vias
    box $scx0 $scy0 $scx1 $scy1
    paint viali
    box $dcx0 $dcy0 $dcx1 $dcy1
    paint viali

    # M1 pads
    box [expr {$scx0 - 20}] [expr {$scy0 - 20}] [expr {$scx1 + 20}] [expr {$scy1 + 20}]
    paint metal1
    box [expr {$dcx0 - 20}] [expr {$dcy0 - 20}] [expr {$dcx1 + 20}] [expr {$dcy1 + 20}]
    paint metal1

    # Poly contact for gate (below active, inside nwell)
    set pcx0 [expr {$gx0 + ($l - $cont_size) / 2}]
    set pcy0 [expr {$gy0 - 200 - $cont_size}]
    set pcx1 [expr {$pcx0 + $cont_size}]
    set pcy1 [expr {$pcy0 + $cont_size}]
    box $pcx0 $pcy0 $pcx1 $pcy1
    paint polycontact

    box $gx0 $pcy0 $gx1 $gy0
    paint polysilicon

    box $pcx0 $pcy0 $pcx1 $pcy1
    paint locali
    box $pcx0 $pcy0 $pcx1 $pcy1
    paint viali
    box [expr {$pcx0 - 20}] [expr {$pcy0 - 20}] [expr {$pcx1 + 20}] [expr {$pcy1 + 20}]
    paint metal1
}

# ============================================================
# Place 5T OTA devices
# ============================================================

# Diff pair: M1 (left), M2 (right) at y=0
set dp_spacing 3000
draw_nfet 0     0 20 1 M1
draw_nfet $dp_spacing 0 20 1 M2

# Current mirror: M3 (left), M4 (right) above diff pair
set mirror_y 7000
draw_pfet 0     $mirror_y 40 1 M3
draw_pfet $dp_spacing $mirror_y 40 1 M4

# Tail: M5 centered below diff pair
set tail_y -6000
draw_nfet 1200 $tail_y 20 2 M5

# ============================================================
# Metal1 routing wires
# ============================================================

# M1 drain (drain_L) to M3 drain (drain_L) - left column
# M1 drain x ~ 520+200+90=810, M3 drain x ~ 520+200+90=810
set m1_drain_x 810
set m3_drain_x 810
box [expr {$m1_drain_x + 70}] 430 [expr {$m1_drain_x + 450}] [expr {$mirror_y + 90 + 380}]
paint metal1

# M2 drain (Vout) to M4 drain (Vout) - right column
set m2_drain_x [expr {$dp_spacing + 810}]
box [expr {$m2_drain_x + 70}] 430 [expr {$m2_drain_x + 450}] [expr {$mirror_y + 90 + 380}]
paint metal1

# M1 source to M5 drain - tail node
# M1 source x ~ 90, M2 source x ~ dp_spacing + 90
# M5 drain x ~ 1200 + 520 + 400 + 90 = 2210
# Connect M1.S and M2.S to M5.D via metal1
set m1_src_x 90
set m2_src_x [expr {$dp_spacing + 90}]
set m5_drain_x [expr {1200 + 520 + 400 + 90}]

# Horizontal bus for tail node
box [expr {$m1_src_x + 70}] -200 [expr {$m2_src_x + 450}] 70
paint metal1

# M1 source down to bus
box [expr {$m1_src_x + 70}] -200 [expr {$m1_src_x + 450}] 160
paint metal1

# M2 source down to bus
box [expr {$m2_src_x + 70}] -200 [expr {$m2_src_x + 450}] 160
paint metal1

# M5 drain up to bus
box [expr {$m5_drain_x + 70}] [expr {$tail_y + 430}] [expr {$m5_drain_x + 450}] 70
paint metal1

# M3 gate to M3 drain (diode connection) - short M1 wire
box [expr {$m3_drain_x + 70}] [expr {$mirror_y + 90}] [expr {$m3_drain_x + 450}] [expr {$mirror_y + 8000 + 260 + 200 + 380}]
paint metal1

# M3 gate to M4 gate - horizontal bus above PMOS
set gate_bus_y [expr {$mirror_y + 8000 + 260 + 200 + 50}]
set m4_gate_x [expr {$dp_spacing + 810}]
box [expr {$m3_drain_x + 70}] $gate_bus_y [expr {$m4_gate_x + 450}] [expr {$gate_bus_y + 380}]
paint metal1

# ============================================================
# Port labels
# ============================================================

# Vin+ on M1 gate
set m1_gate_x 520
box [expr {$m1_gate_x}] [expr {4000 + 260 + 200 + 50}] [expr {$m1_gate_x + 200}] [expr {4000 + 260 + 200 + 250}]
label Vin+ north m1

# Vin- on M2 gate
set m2_gate_x [expr {$dp_spacing + 520}]
box [expr {$m2_gate_x}] [expr {4000 + 260 + 200 + 50}] [expr {$m2_gate_x + 200}] [expr {4000 + 260 + 200 + 250}]
label Vin- north m1

# Vout on M2/M4 drain column
box [expr {$m2_drain_x + 200}] [expr {$mirror_y / 2}] [expr {$m2_drain_x + 400}] [expr {$mirror_y / 2 + 200}]
label Vout north m1

# Vbias on M5 gate
set m5_gate_x [expr {1200 + 520}]
box $m5_gate_x [expr {$tail_y + 4000 + 260 + 200 + 50}] [expr {$m5_gate_x + 400}] [expr {$tail_y + 4000 + 260 + 200 + 250}]
label Vbias north m1

# VDD on M3 source (top)
box [expr {$m1_src_x + 70}] [expr {$mirror_y + 90}] [expr {$m1_src_x + 200}] [expr {$mirror_y + 200}]
label VDD north m1

# GND on M5 source (bottom)
box [expr {1200 + 90 + 70}] [expr {$tail_y + 90}] [expr {1200 + 90 + 200}] [expr {$tail_y + 200}]
label GND north m1

save bootcamp_opamp
puts "=== 5T OTA layout complete (direct paint) ==="
quit -noprompt
