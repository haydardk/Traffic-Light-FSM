`timescale 1ns/1ps

module traffic_light_tb();
    // Test edilecek modülün giri? ve ç?k??lar?
    logic clk;
    logic reset;
    logic TAORB;
    logic [2:0] LA, LB;

    // Tasar?m? (DUT - Device Under Test) ba?la
    ELE432AdvDigDsgn_HW1 dut (
        .clk(clk),
        .reset(reset),
        .TAORB(TAORB),
        .LA(LA),
        .LB(LB)
    );

    // Clock Üretimi (Her 5ns'de bir yön de?i?tirir, periyot 10ns)
    always #5 clk = ~clk;

    initial begin
        // Ba?lang?ç de?erleri
        clk = 0;
        reset = 1;
        TAORB = 1; // Ba?ta Street A dolu varsayal?m

        // 1. Reset Uygula [cite: 15, 21]
        #20 reset = 0;
        $display("Sistem Baslatildi: S0 (Green A, Red B) bekleniyor.");

        // 2. S0 Durumunda Bekle (TAORB = 1 iken geçi? olmamal?) [cite: 21]
        #50;
        
        // 3. TAORB'u 0 Yap (Street B'ye geçi?i tetikle) [cite: 22]
        $display("Trafik B'ye kaydi (TAORB=0). S1 (Yellow A) bekleniyor.");
        TAORB = 0;

        // 4. S1'de 5 Birim Bekle [cite: 23, 24]
        // Burada dalga formunda (waveform) timer'?n sayd???n? göreceksin.
        #100; 

        // 5. S2 Durumunda Bekle (TAORB = 0 iken Green B kalmal?) [cite: 25]
        $display("S2 (Green B) durumu aktif.");
        #50;

        // 6. TAORB'u 1 Yap (Tekrar Street A'ya geçi?i tetikle) [cite: 26]
        $display("Trafik A'ya kaydi (TAORB=1). S3 (Yellow B) bekleniyor.");
        TAORB = 1;

        // 7. S3'te 5 Birim Bekle ve S0'a Dönü?ü Gözle [cite: 28, 29]
        #100;

        $display("Test Tamamlandi.");
        $stop;
    end

endmodule
