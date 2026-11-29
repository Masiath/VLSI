# Sub-threshold voltage level shifters

This was our open ended group project for the VLSI I Lab (EEE 4134) at Ahsanullah University of Science and Technology. We were a group of four. We studied three level shifter circuits that take a 0.4 V logic signal up to 1.8 V. Each one was built in Cadence Virtuoso, simulated, laid out and checked with DRC and LVS.

The layouts use Cadence's gpdk045 (45 nm) library.

## My part

I did Circuit 1: its schematic, simulation, layout, DRC and LVS.

## The three circuits

| Circuit | Design | Transistors |
|---|---|---|
| 1 | Energy-efficient wide-range level shifter by Lotfi et al. [1] | 12 |
| 2 | Simplified reflected-output Wilson current mirror level shifter [2] | 9 |
| 3 | Complete reflected-output Wilson current mirror level shifter [2] | 8 |

Circuit 1 uses feedback from the output. Once a transition is over, the feedback switches off the path that would carry static current.

Circuit 2 is based on a Wilson current mirror. The output inverter is driven from an internal node, Q1.

Circuit 3 adds three things to this idea. A diode-connected PMOS limits the current, a pass transistor replaces the input inverter, and the output inverter has split inputs to reduce short-circuit current.

## Results

These values are from our lab report, with VDDL = 0.4 V, VDDH = 1.8 V and a 1 MHz input.

| Parameter | Circuit 1 | Circuit 2 | Circuit 3 |
|---|---|---|---|
| Delay (ns) | 5.89 | 9.18 | 6.62 |
| Total power (nW) | 648.1 | 430.02 | 83.18 |
| PDP (nW·ns) | 3817.3 | 3947.58 | 550.65 |
| EDP (nW·ns²) | 22483.9 | 36238.82 | 3645.3 |
| Layout area (µm²) | 22.77 | 17.434 | 8.12 |

Circuit 1 had the shortest delay. Circuit 3 had the lowest power, PDP and EDP, and the smallest layout.

The paper for Circuit 3 [2] used a 0.18 µm process and reports 6.1 ns, 76.34 nW and a 7.5 µm × 4.7 µm layout. Our design uses a 45 nm library, so this isn't a like-for-like comparison. The smaller area in particular can't be credited to the circuit alone.

For all three layouts, DRC shows 0 results from 562 checks, and LVS is clean with a match.

## Circuit 1

![Circuit 1 schematic](figures/c1_schematic.png)

![Circuit 1 input, output and power waveforms](figures/c1_waveform.png)

![Circuit 1 layout and DRC result](figures/c1_drc.png)

![Circuit 1 layout and LVS result](figures/c1_lvs.png)

## Circuit 2

![Circuit 2 schematic](figures/c2_schematic.png)

![Circuit 2 input, output and power waveforms](figures/c2_waveform.png)

![Circuit 2 layout](figures/c2_layout.png)

![Circuit 2 layout and DRC result](figures/c2_drc.png)

![Circuit 2 layout and LVS result](figures/c2_lvs.png)

## Circuit 3

![Circuit 3 schematic](figures/c3_schematic.png)

![Circuit 3 input, output and power waveforms](figures/c3_waveform.png)

![Circuit 3 layout and DRC result](figures/c3_drc.png)

![Circuit 3 layout and LVS result](figures/c3_lvs.png)

### Process corners

Each plot shows a VDDL sweep with output waveforms, delay and average power. The delay is measured between falling edges. The labels Typical, Worst and Best were added to the screenshots.

Typical (TT):

![Circuit 3 at the TT corner](figures/c3_corner_tt.png)

SF, labelled worst:

![Circuit 3 at the SF corner](figures/c3_corner_sf.png)

FS, labelled best:

![Circuit 3 at the FS corner](figures/c3_corner_fs.png)

### DC response

![Circuit 3 DC transfer curve](figures/c3_dc_response.png)

The input is swept from 50 mV to 300 mV. In this plot the output stays low up to 150 mV and is at 1.8 V from 200 mV. It does not show the output switching high for a 50 mV input.

## Limits

The Circuit 3 schematic uses the gpdk045 `pmos1v` and `nmos1v` devices with VDDH at 1.8 V. Our report doesn't discuss whether these devices are suitable for that voltage.

## About the figures

The figures are cropped from our screenshots and enlarged. Each DRC and LVS image puts the layout and the result panel from the same screenshot side by side. The Circuit 1 LVS image comes from a photo of the screen.

The lab report isn't included. The circuit drawings taken from the published papers are also left out.

## References

[1] R. Lotfi et al., "Energy-efficient wide-range voltage level shifters reaching 4.2 fJ/transition," IEEE Solid-State Circuits Letters, vol. 1, no. 2, pp. 34-37, 2018.

[2] S. Kabirpour and M. Jalali, "A power-delay and area efficient voltage level shifter based on a reflected-output Wilson current mirror level shifter," IEEE Transactions on Circuits and Systems II: Express Briefs. DOI: [10.1109/TCSII.2019.2914036](https://doi.org/10.1109/TCSII.2019.2914036)
