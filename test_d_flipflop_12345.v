// Тестовая плата для D-триггера
module test_d_flipflop;
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Подключение тестируемого модуля (предполагается, что модуль d_flipflop существует)
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовый сигнал с периодом 10
    end

    // Тестирование
    initial begin
        // Инициализация
        reset = 1;
        d = 0;
        #10;
        reset = 0; // Сброс released

        // Тестовые векторы
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 1; #10; // Повтор
        d = 0; #10;

        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t, Reset: %b, D: %b, Q: %b", $time, reset, d, q);
    end
endmodule