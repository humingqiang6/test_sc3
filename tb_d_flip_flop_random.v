module tb_d_flip_flop;
    reg clk;
    reg d;
    wire q;
    
    d_flip_flop uut (
        .clk(clk),
        .d(d),
        .q(q)
    );
    
    initial begin
        $monitor("Time=%0t, D=%b, Q=%b", $time, d, q);
        
        // Инициализация
        clk = 0;
        d = 0;
        #10;
        
        // Тестирование
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 0; #10;
        
        $finish;
    end
    
    always #5 clk = ~clk;  // Тактовый сигнал с периодом 10
endmodule