module pwm #(parameter WIDTH = 8)(
  input                  clk,
  input                  rst_n,
  input      [WIDTH-1:0] duty,
  output reg             pwm_out
);
  reg [WIDTH-1:0] cnt;
  reg [WIDTH-1:0] duty_r;      // the duty value actually used this period

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt     <= 0;
      duty_r  <= 0;
      pwm_out <= 0;
    end else begin
      cnt <= cnt + 1;
      if (cnt == {WIDTH{1'b1}})   // last count of the period
        duty_r <= duty;           // pick up the new duty only now
      pwm_out <= (cnt < duty_r);
    end
  end
endmodule