# =============================================================================
# Clock & Reset & Special Route
# =============================================================================
set_property PACKAGE_PIN B6  [get_ports clk]
set_property PACKAGE_PIN AB3 [get_ports rst]

set_property IOSTANDARD LVCMOS33 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports rst]


# =============================================================================
# Keypad
# =============================================================================
# Input (Col)
set_property PACKAGE_PIN V8  [get_ports {in_from_keypad[2]}]
set_property PACKAGE_PIN AA8 [get_ports {in_from_keypad[1]}]
set_property PACKAGE_PIN Y8  [get_ports {in_from_keypad[0]}]

# Output (Row)
set_property PACKAGE_PIN AA9  [get_ports {out_to_keypad[3]}]
set_property PACKAGE_PIN AB9  [get_ports {out_to_keypad[2]}]
set_property PACKAGE_PIN AA10 [get_ports {out_to_keypad[1]}]
set_property PACKAGE_PIN AB10 [get_ports {out_to_keypad[0]}]

set_property IOSTANDARD LVCMOS33 [get_ports in_from_keypad*]
set_property IOSTANDARD LVCMOS33 [get_ports out_to_keypad*]


# =============================================================================
# Switch Input (in_sw)
# =============================================================================
set_property PACKAGE_PIN Y6  [get_ports {in_sw[0]}]
set_property PACKAGE_PIN V7  [get_ports {in_sw[1]}]
set_property PACKAGE_PIN AB6 [get_ports {in_sw[2]}]
set_property PACKAGE_PIN Y7  [get_ports {in_sw[3]}]
set_property PACKAGE_PIN W7  [get_ports {in_sw[4]}]
set_property PACKAGE_PIN AB7 [get_ports {in_sw[5]}]
set_property PACKAGE_PIN AA7 [get_ports {in_sw[6]}]
set_property PACKAGE_PIN W8  [get_ports {in_sw[7]}]

set_property IOSTANDARD LVCMOS33 [get_ports in_sw*]


# =============================================================================
# Piezo Output
# =============================================================================
set_property PACKAGE_PIN W4 [get_ports out_to_piezo]
set_property IOSTANDARD LVCMOS33 [get_ports out_to_piezo]
set_property DRIVE 12 [get_ports out_to_piezo]


# =============================================================================
# Text LCD
# =============================================================================
set_property PACKAGE_PIN L5 [get_ports lcd_e]
set_property PACKAGE_PIN M1 [get_ports lcd_rw]
set_property PACKAGE_PIN M2 [get_ports lcd_rs]

set_property PACKAGE_PIN J3 [get_ports {lcd_data[7]}]
set_property PACKAGE_PIN K1 [get_ports {lcd_data[6]}]
set_property PACKAGE_PIN K2 [get_ports {lcd_data[5]}]
set_property PACKAGE_PIN K3 [get_ports {lcd_data[4]}]
set_property PACKAGE_PIN K4 [get_ports {lcd_data[3]}]
set_property PACKAGE_PIN K5 [get_ports {lcd_data[2]}]
set_property PACKAGE_PIN L1 [get_ports {lcd_data[1]}]
set_property PACKAGE_PIN L4 [get_ports {lcd_data[0]}]

set_property IOSTANDARD LVCMOS33 [get_ports lcd_*]


# =============================================================================
# LED Output (LED1~LED8)
# =============================================================================
set_property PACKAGE_PIN U5 [get_ports {out_to_led[7]}]  ;# LED8
set_property PACKAGE_PIN V1 [get_ports {out_to_led[6]}]  ;# LED7
set_property PACKAGE_PIN V4 [get_ports {out_to_led[5]}]  ;# LED6
set_property PACKAGE_PIN V5 [get_ports {out_to_led[4]}]  ;# LED5
set_property PACKAGE_PIN W1 [get_ports {out_to_led[3]}]  ;# LED4
set_property PACKAGE_PIN W2 [get_ports {out_to_led[2]}]  ;# LED3
set_property PACKAGE_PIN W3 [get_ports {out_to_led[1]}]  ;# LED2
set_property PACKAGE_PIN Y1 [get_ports {out_to_led[0]}]  ;# LED1

set_property IOSTANDARD LVCMOS33 [get_ports out_to_led*]
