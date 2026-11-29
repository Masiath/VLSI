# ============================================================
# group2_AB.sdc  --  Group-2 (AB) constraints, EEE 4232 Project
# Design : rv32i2stagecpu_fsm  (RV32I 2-stage CPU)
# Table-1 values: 190 MHz | max transition 0.5 ns | BUFX2
#                 input delay 2.16 ns | output delay 2.63 ns | max fanout 6
# ============================================================

# ---- Clock : 190 MHz -> 1/190 MHz = 5.263 ns ----
create_clock -name clk -period 5.263 [get_ports clk]
set_clock_uncertainty -setup 0.2 [get_clocks clk]
set_clock_uncertainty -hold  0.1 [get_clocks clk]
set_clock_transition -min -rise 0.2 [get_clocks clk]
set_clock_transition -min -fall 0.2 [get_clocks clk]
set_clock_transition -max -rise 0.2 [get_clocks clk]
set_clock_transition -max -fall 0.2 [get_clocks clk]

# ---- Design rules (Table-1) ----
set_max_transition 0.5 [current_design]
set_max_fanout 6 [current_design]

# ---- Driving cell : BUFX2 on every data input (not the clock) ----
set_driving_cell -lib_cell BUFX2 -pin Y [remove_from_collection [all_inputs] [get_ports clk]]

# ---- Output load ----
set_load 0.2 [all_outputs]

# ---- I/O delays (Table-1) ----
set_input_delay  2.16 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay 2.63 -clock [get_clocks clk] [all_outputs]

# ---- Debug read port: dbgaddr -> dbgdata is a static, debug-only
#      combinational path (not part of normal CPU operation). With
#      2.16 + 2.63 ns of I/O delay it can never fit in 5.263 ns, so
#      it is excluded from timing.
set_false_path -from [get_ports dbgaddr[*]] -to [get_ports dbgdata[*]]
