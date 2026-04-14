`timescale 1ns/1ps

// Testbench para Flip-Flop D
module tb_flipflop_d;

    // Declaração de sinais
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_n;

    // Instanciação do Flip-Flop D (DUT - Device Under Test)
    flipflop_d uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_n(q_n)
    );

    // Geração do clock (período de 20ns, frequência de 50MHz)
    always #10 clk = ~clk;

    // Sequência de teste
    initial begin
        // Inicialização dos sinais
        clk = 0;
        rst_n = 0;
        d = 0;

        // Exibe cabeçalho na saída
        $display("===========================================");
        $display("Testbench do Flip-Flop D");
        $display("===========================================");
        $display("Tempo | rst_n |  d  |  q  | q_n");
        $display("-------------------------------------------");

        // Monitora as mudanças nos sinais
        $monitor("%5t |   %b   |  %b  |  %b  |  %b", $time, rst_n, d, q, q_n);

        // Aplica reset
        #25 rst_n = 1;

        // Teste 1: d = 0
        #20 d = 0;

        // Teste 2: d = 1
        #40 d = 1;

        // Teste 3: d = 0
        #40 d = 0;

        // Teste 4: d = 1
        #40 d = 1;

        // Teste 5: Aplica reset enquanto d = 1
        #20 rst_n = 0;

        // Libera reset
        #20 rst_n = 1;

        // Aguarda mais alguns ciclos
        #60;

        // Finaliza simulação
        $display("===========================================");
        $display("Fim da simulação");
        $display("===========================================");
        $finish;
    end

endmodule

// Módulo do Flip-Flop D com reset assíncrono ativo em baixo
module flipflop_d (
    input wire clk,
    input wire rst_n,
    input wire d,
    output reg q,
    output wire q_n
);

    assign q_n = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q <= 1'b0;
        end else begin
            q <= d;
        end
    end

endmodule
