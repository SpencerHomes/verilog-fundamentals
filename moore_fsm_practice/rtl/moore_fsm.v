module moore_fsm(
    input wire clk,
    input wire a,
    output reg z,
    input wire rst_n    
);
localparam[1:0] st0=0,st1=1,st2=2,st3=3;
reg[1:0] state,next_state;

always @(posedge clk or negedge rst_n) begin
    if(!rst_n)
    state<=st0;
    else
    state<=next_state;
end
always@(*) begin
    next_state=state;
    case (state)
        st0:begin
            if(a)next_state=st2;
        end
        st1:begin
            if(a)next_state=st3;
        end
        st2:begin
            if(a)next_state=st3;
            else next_state=st1;
        end
        st3:begin
            if(a)next_state=st0;
        end
    endcase
end

always @(*)begin
    z=1'b0;
    case(state)
    st0:z=1'b1;
    st1:z=1'b0;
    st2:z=1'b0;
    st3:z=1'b1;
    default:z=1'b0;
    endcase
end
endmodule
