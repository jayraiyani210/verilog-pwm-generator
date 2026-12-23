# Verilog PWM Generator

An 8-bit PWM generator written in Verilog, simulated with Icarus Verilog on EDA Playground.

## How it works

- An 8-bit counter runs freely from 0 to 255 and wraps around. One full count is one PWM period (256 clock cycles).
- The output is HIGH while the counter is below the duty value, so the duty cycle is duty / 256.
- The duty input is copied into an internal register (`duty_r`) only at the end of each period. A duty change therefore takes effect at the start of the next period, so no pulse comes out with a wrong width.

## Ports

| Port | Direction | Description |
|---|---|---|
| clk | input | clock |
| rst_n | input | active-low reset |
| duty[7:0] | input | duty value, 0 to 255 |
| pwm_out | output | PWM output |

WIDTH is a parameter (default 8).

## Simulation result

The testbench steps the duty from 64 to 128 to 192, which gives 25%, 50% and 75% duty.

![PWM waveform](docs/pwm_waveform.png)

`duty_r` follows `duty` only at period boundaries, and every pulse has a clean width.

## Files

- `src/pwm.v` : the design
- `tb/pwm_tb.v` : the testbench

## Run it

Paste `src/pwm.v` and `tb/pwm_tb.v` into EDA Playground (simulator: Icarus Verilog, tick "Open EPWave after run") and click Run.

## Known limitation

The comparison is `cnt < duty_r`, so a duty of 255 gives 255 of 256 cycles HIGH. It can never reach exactly 100%. A wider counter or a special case would fix this.

## Related

The same idea, PWM controlling motor speed, runs on a NodeMCU ESP8266 with an L298N driver in my esp8266-motor-control project.