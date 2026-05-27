`timescale 1ns / 1ps

module numbers_tb;

    logic [3:0] A;
    logic D, P;
    
    numbers numbers1(.A(A), .P(P), .D(D));
    
    initial begin
    
        A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (P === 0 & D === 0) else $error("(A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0;), P = %b, D = %b, Pexpected = 0, Dexpected = 0", P, D);
        
        A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (P === 0 & D === 0) else $error("(A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1;), P = %b, D = %b, Pexpected = 0, Dexpected = 0", P, D);
        
        A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (P === 1 & D === 0) else $error("(A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0;), P = %b, D = %b, Pexpected = 1, Dexpected = 0", P, D);
        
        A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 1; #10;
        assert (P === 1 & D === 1) else $error("(A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 1;), P = %b, D = %b, Pexpected = 1, Dexpected = 1", P, D);
        
        A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 0; #10;
        assert (P === 0 & D === 0) else $error("(A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 0;), P = %b, D = %b, Pexpected = 0, Dexpected = 0", P, D);
        
        A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 1; #10;
        assert (P === 1 & D === 0) else $error("(A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 1;), P = %b, D = %b, Pexpected = 1, Dexpected = 0", P, D);
        
        A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (P === 0 & D === 1) else $error("(A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0;), P = %b, D = %b, Pexpected = 0, Dexpected = 1", P, D);
        
        A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 1; #10;
        assert (P === 1 & D === 0) else $error("(A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 1;), P = %b, D = %b, Pexpected = 1, Dexpected = 0", P, D);
        
        A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (P === 0 & D === 0) else $error("(A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 0;), P = %b, D = %b, Pexpected = 0, Dexpected = 0", P, D);
        
        A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (P === 0 & D === 1) else $error("(A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 1;), P = %b, D = %b, Pexpected = 0, Dexpected = 1", P, D);
        
        A[3] = 1; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (P === 0 & D === 0) else $error("(A[3] = 1; A[2] = 0; A[1] = 1; A[0] = 0;), P = %b, D = %b, Pexpected = 0, Dexpected = 0", P, D);
        
        A[3] = 1; A[2] = 0; A[1] = 1; A[0] = 1; #10;
        assert (P === 1 & D === 0) else $error("(A[3] = 1; A[2] = 0; A[1] = 1; A[0] = 1;), P = %b, D = %b, Pexpected = 1, Dexpected = 0", P, D);
        
        A[3] = 1; A[2] = 1; A[1] = 0; A[0] = 0; #10;
        assert (P === 0 & D === 1) else $error("(A[3] = 1; A[2] = 1; A[1] = 0; A[0] = 0;), P = %b, D = %b, Pexpected = 0, Dexpected = 1", P, D);
        
        A[3] = 1; A[2] = 1; A[1] = 0; A[0] = 1; #10;
        assert (P === 1 & D === 0) else $error("(A[3] = 1; A[2] = 1; A[1] = 0; A[0] = 1;), P = %b, D = %b, Pexpected = 1, Dexpected = 0", P, D);
        
        A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (P === 0 & D === 0) else $error("(A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), P = %b, D = %b, Pexpected = 0, Dexpected = 0", P, D);
        
        A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 1; #10;
        assert (P === 0 & D === 1) else $error("(A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 1;), P = %b, D = %b, Pexpected = 0, Dexpected = 1", P, D);
    end

endmodule
