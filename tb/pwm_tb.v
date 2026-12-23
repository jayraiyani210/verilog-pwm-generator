module tb;
  reg        clk = 0, rst_n = 0;
  reg  [7:0] duty;
  wire       pwm_out;

  pwm dut(.clk(clk), .rst_n(rst_n), .duty(duty), .pwm_out(pwm_out));

  always #5 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
    duty = 8'd64;
    #20 rst_n = 1;
    #8000 duty = 8'd128;
    #8000 duty = 8'd192;
    #8000 $finish;
  end
endmodule