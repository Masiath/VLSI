# RV32I two-stage pipelined CPU: RTL to GDSII

This was a group project for the EEE 4232 VLSI-II lab at the Department of EEE, Ahsanullah University of Science and Technology. We took a 32-bit RV32I processor with a control FSM from RTL to a GDSII layout, using the 45 nm gsclib045 standard cell library. The tools were ModelSim, Cadence Genus, Cadence Innovus and Cadence Virtuoso.

Setup timing closed and the physical checks listed below passed. Hold timing did not close.

[Slides (PDF)](docs/RV32I_two_stage_CPU_slides.pdf) | [Timing constraints](constraints/group2_AB.sdc) | [All figures](figures/)

## My part

I rearranged the Verilog and added it to Cadence, ran synthesis, did the DRC and LVS part, and helped with power planning and pin planning.

## Design

Stage 1 has the program counter and a 64 x 32-bit instruction ROM. Stage 2 has the decoder, immediate generator, control unit, 32-bit ALU, 32 x 32 register file, 16 x 32 data memory, memory access logic and write-back path.

![Two-stage pipeline architecture](figures/diagram_architecture.png)

The control FSM has three states. RUN is normal execution. FLUSH adds a one-cycle bubble after a taken branch, JAL or JALR. HALT is entered on the terminal `jal x0, 0` instruction.

![Control FSM](figures/diagram_control_fsm.png)

## Design flow

![RTL to GDSII flow](figures/diagram_design_flow.png)

A ModelSim waveform is not included.

## Results

| Item | Result |
|---|---|
| Synthesized cells | 9,462 (1,597 sequential, 7,865 combinational) |
| Cell area | 25,302.186 µm² |
| Total synthesized area (cell and net) | 36,905.597 µm² |
| Estimated synthesis power | 4.11087 mW |
| Clock period | 5.263 ns (190 MHz) |
| Core size | 198.000 x 196.790 µm |
| Die size | 218.000 x 216.790 µm |
| Final density | 82.479% |
| Final placed instances | 18,042 |
| Total wire length | 6,512.25 µm |
| Average clock insertion delay | 0.077 ns |
| Clock skew | about 0.008 to 0.009 ns |

### Final post-route timing

| Metric | Setup | Hold |
|---|---|---|
| WNS | 0.130 ns | -0.067 ns |
| TNS | 0.000 ns | -8.360 ns |
| Violating paths | 0 | 341 |

The final design also has 4 maximum transition violations, 523 maximum fanout violations and no maximum capacitance violations.

### Physical verification

The first DRC run showed 116 violations. After cleanup it showed 0. The connectivity, antenna, power/ground short, power via and stacked power via checks also reported 0 violations.

## Layout

Synthesized netlist in Genus:

![Synthesized netlist](figures/fig02_synthesized_netlist_view.png)

Floorplan:

![Floorplan](figures/fig04_floorplan.png)

Power rings and stripes:

![Power rings and stripes](figures/fig06_power_rings_and_stripes.png)

Pin assignment:

![Pin assignment](figures/fig07_pin_assignment.png)

Clock tree:

![Clock tree](figures/fig09_clock_tree_to_sinks.png)

Routing:

![Routing](figures/fig10_routing.png)

Final routed design:

![Final routed design](figures/fig11_final_routed_design.png)

GDSII layout in Virtuoso:

![Layout in Virtuoso](figures/fig12_virtuoso_layout.png)

DRC result:

![DRC check with 0 violations](figures/fig13_drc_check.png)

## Open work

Hold timing and the remaining design rule violations still need to be fixed. The logs don't point to a single cause. A next step is to find the worst hold paths, compare their launch and capture clock branches, apply targeted hold and fanout fixes, and then check setup slack, density and routing again.

## About the files

The figures come from our project slides and report. The three diagrams are exported from the slides. I typed `group2_AB.sdc` from a screenshot of the file in our report, so it is not the original file from the lab machine. Student ID numbers have been removed from this copy of the slides.

The report, RTL, testbench, library files and GDSII file are not included.

## Team

Group group2_AB: Masiath Ibna Jamil, Sheikh Sakib Hossain, Mahi Muhtasim, Tasnia Nayla Jisia and Arefin Mahin.
