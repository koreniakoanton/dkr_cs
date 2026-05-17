`timescale 1ns/1ps

module tb_Mega_Korenyako_ALB;
    reg [3:0] R, S;
    reg CI;
    reg [2:0] H;
    reg [1:0] I;
    wire [3:0] Y, Y_norm;
    wire CO, VO, NO, ZO;

    Mega_Korenyako_ALB uut (
        .R(R), .S(S), .CI(CI), .H(H), .I(I),
        .Y(Y), .Y_norm(Y_norm),
        .CO(CO), .VO(VO), .NO(NO), .ZO(ZO)
    );

    initial begin
        $display("=== ALB Test Start (Korenyako Anton) ===");
        H = 3'b000;
        CI = 1;

        // ???? 1: SUB (I=00)
        R = 4'b1000; S = 4'b0010; I = 2'b00; #10;
        $display("[00] SUB R=%b S=%b => Y=%b, Y_norm=%b", R, S, Y, Y_norm);

        // ???? 2: XOR (I=01)
        R = 4'b1101; S = 4'b0111; I = 2'b01; #10;
        $display("[01] XOR R=%b S=%b => Y=%b, Y_norm=%b", R, S, Y, Y_norm);

        // ???? 3: OR (I=10)
        R = 4'b0101; S = 4'b0011; I = 2'b10; #10;
        $display("[10] OR  R=%b S=%b => Y=%b, Y_norm=%b", R, S, Y, Y_norm);

        // ???? 4: ADD (I=11)
        R = 4'b0110; S = 4'b0011; I = 2'b11; #10;
        $display("[11] ADD R=%b S=%b => Y=%b, Y_norm=%b", R, S, Y, Y_norm);

        $stop;
    end
endmodule