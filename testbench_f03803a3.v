// Bancada de testes para um flip-flop D
module flipflop_testbench;
  
  // Declaração de sinais
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instanciação do flip-flop D (supondo uma implementação básica)
  // Aqui estamos simulando um flip-flop D com reset assíncrono
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Clock com período de 10 unidades
  end
  
  // Gerar sinais de teste
  initial begin
    // Inicializar sinais
    reset = 1;
    d = 0;
    
    // Aguardar um ciclo de clock
    #10;
    
    // Desativar reset e testar
    reset = 0;
    #10;
    
    // Testar diferentes valores de entrada
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    // Testar reset novamente
    reset = 1;
    #10;
    
    reset = 0;
    #10;
    
    // Finalizar simulação
    $finish;
  end
  
  // Monitoramento dos sinais
  initial begin
    $monitor("Tempo: %0t | Clock: %b | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
  // Implementação do flip-flop D para teste
  reg q_reg;
  assign q = q_reg;
  assign q_bar = ~q_reg;
  
  always @(posedge clk or posedge reset) begin
    if (reset)
      q_reg <= 0;
    else
      q_reg <= d;
  end

endmodule