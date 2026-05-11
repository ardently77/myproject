`include "Define.v"

module Regfile(
    
    input wire clk,

    input wire [`RegAddr-1:0] raddr1,
    input wire [`RegAddr-1:0] raddr2,
    output wire [`DataBus-1:0] rdata1,
    output wire [`DataBus-1:0] rdata2,

    input wire [`RegAddr-1:0] waddr,
    input wire [`DataBus-1:0] wdata,
    input wire Reg_Wr

);
    import "DPI-C" function void judge_rf_rs1(input judge_rs1_0);
    import "DPI-C" function void Get_Rd(input int waddr, input int wdata, input we);
    always @(*) begin
        if(Reg_Wr && waddr != 0) Get_Rd({27'b0, waddr}, wdata, Reg_Wr);
        else Get_Rd(0, 0, 0);
    end
    always @(*) begin
        if(raddr1 == 0) judge_rf_rs1(0);
        else judge_rf_rs1(1);
    end

    RegisterFile #(`RegAddr,`DataBus) rf (clk,raddr1,rdata1,raddr2,rdata2,wdata,waddr,Reg_Wr);
    

endmodule