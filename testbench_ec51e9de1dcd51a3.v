`timescale 1ns / 1ps

// Testbench para um Flip-Flop D simples
module tb_flip_flop_d;

    // Declaração de sinais
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_n;

    // Instanciação do Device Under Test (DUT)
    // Supondo que o módulo do flip-flop se chama 'flip_flop_d'
    // Se o seu módulo tiver outro nome, altere aqui.
    flip_flop_d uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_n(q_n)
    );

    // Geração do clock (período de 20ns -> 50MHz)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Sequência de testes
    initial begin
        // Inicialização dos sinais
        rst_n = 0;
        d = 0;

        // Aplica reset por 30ns
        #30;
        rst_n = 1;

        // Teste 1: Escreve 1 no flip-flop
        #20;
        d = 1;
        
        // Teste 2: Mantém o valor por alguns ciclos
        #40;
        
        // Teste 3: Escreve 0 no flip-flop
        d = 0;
        
        // Teste 4: Mantém o valor por alguns ciclos
        #40;
        
        // Teste 5: Alterna valores rapidamente
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 1;
        #20;
        d = 0;
        
        // Aguarda mais alguns ciclos e finaliza a simulação
        #60;
        $finish;
    end

    // Monitoramento da saída
    initial begin
        $monitor("Tempo=%0t | rst_n=%b | clk=%b | d=%b | q=%b | q_n=%b", 
                 $time, rst_n, clk, d, q, q_n);
    end

    // Dump de waveform para visualização (opcional, gera arquivo .vcd)
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_flip_flop_d);
    end

endmodule

// Módulo do Flip-Flop D (caso não exista separadamente)
module flip_flop_d (
    input wire clk,
    input wire rst_n,
    input wire d,
    output reg q,
    output wire q_n
);

    assign q_n = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule
