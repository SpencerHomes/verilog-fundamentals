`timescale 1ns/1ps
module tb_moore_fsm;
//give input, set clock
reg tb_a;
reg tb_clk;
reg tb_rst_n;
wire tb_z;
integer error_count=0;
always #5 tb_clk=~tb_clk;
//instantiate module
moore_fsm dut(
    .a(tb_a),
    .clk(tb_clk),
    .rst_n(tb_rst_n),
    .z(tb_z)
);
// automate verification
task check_op_state;
input [1:0] expected_state;
input expected_z;
begin
    @(posedge tb_clk);  //changes happenes at positie edge of clock
    #1;
    if(dut.state!==expected_state || tb_z!==expected_z)begin
        $display("[FAIL] Time=%0t || Input=%b || State=%b (Expected=%b) || Output=%b(Expected z = %b)",$time , tb_a,dut.state,expected_state,tb_z,expected_z);
        error_count=error_count+1;
    end
    else begin
        $display("[Pass] Time=%0t || Input=%b || State=%b || Output=%b(Expected z = %b)",$time , tb_a,dut.state,tb_z,expected_z);
    end
end
endtask
initial begin
    $dumpfile("moore_fsm.vcd");
    $dumpvars(0,tb_moore_fsm);

    //initialise basic things
    tb_clk=0;
    tb_a=0;
    tb_rst_n=1;
//check if reset is working
#10 tb_rst_n=0;
#10 tb_rst_n=1;

    $display("FSM verification");
//go to st0
    check_op_state(2'd0,1'b1);

// transition of states
    @(negedge tb_clk)tb_a=1;
    check_op_state(2'd2,1'b0);
    @(negedge tb_clk)tb_a=0;
    check_op_state(2'd1,1'b0);
    @(negedge tb_clk)tb_a=1;
    check_op_state(2'd3,1'b1);
    @(negedge tb_clk)tb_a=1;
    check_op_state(2'd0,1'b1);

    if(error_count==0)begin
        $display("Passed with 0 error" );
    end
        else begin
            $display("Failed with %d error" , error_count);
        end
    #20 $finish;

end
endmodule