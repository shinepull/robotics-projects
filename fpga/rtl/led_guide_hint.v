module led_guide_hint (
    input      [7:0] score_addr,
    input      [11:0] bgm_melody,
    output reg [7:0] led_out,
    output reg [11:0] target_note // [추가] 정답 음계 출력
);
    // 음계 정의 (music_mem과 동일)
    localparam DO4=12'h001, RE4=12'h002, MI4=12'h004, FA4=12'h008, SOL4=12'h010, LA4=12'h020, SI4=12'h040;
    localparam DO5=12'h080, RE5=12'h100, MI5=12'h200, FA5=12'h400, SOL5=12'h800;
    // (필요시 LA5/SI5 등 추가 정의 가능)

    // LED 매핑:
    // bit0: LED1 -> SOL5
    // bit1: LED2 -> LA5
    // bit2: LED3 -> SI5
    // bit3: LED4 -> DO6
    // bit4: LED5 -> RE6
    // bit5: LED6 -> MI6
    // bit6: LED7 -> FA6
    // bit7: LED8 -> SOL6
    // (정답 노트가 5옥타브면 해당 LED, 6옥타브면 고음 LED로 매핑)

    always @(*) begin
        led_out = 8'h00;
        target_note = 12'd0; // 기본 정답 없음

        if (bgm_melody == 12'd0) begin
            // Blank 구간일 때만 테이블 참조
            case (score_addr)
                // [TARGET 1] Addr 8: 정답 RE5
                8'd8: begin
                    led_out = 8'b0001_0000; // LED5 (RE6)
                    target_note = RE5;      // 정답: RE5
                end

                // [TARGET 2] Addr 14: 정답 MI5
                8'd14: begin
                    led_out = 8'b0010_0000; // LED6 (MI6)
                    target_note = MI5;
                end

                // [TARGET 3] Addr 26: 정답 DO5
                8'd26: begin
                    led_out = 8'b0000_1000; // LED4 (DO6)
                    target_note = DO5;
                end

                // [TARGET 4] Addr 44: 정답 DO5
                8'd44: begin
                    led_out = 8'b0000_1000; // LED4 (DO6)
                    target_note = DO5;
                end

                // [TARGET 5] Addr 56: 정답 MI5
                8'd56: begin
                    led_out = 8'b0010_0000; // LED6 (MI6)
                    target_note = MI5;
                end

                // [TARGET 6] Addr 68: 정답 DO5
                8'd68: begin
                    led_out = 8'b0000_1000; // LED4 (DO6)
                    target_note = DO5;
                end

                // [TARGET 7] Addr 92: 정답 SOL5
                8'd92: begin
                    led_out = 8'b0000_0001; // LED1 (SOL5)
                    target_note = SOL5;
                end

                // [TARGET 8] Addr 98: 정답 DO5
                8'd98: begin
                    led_out = 8'b0000_1000; // LED4 (DO6)
                    target_note = DO5;
                end

                // [TARGET 9] Addr 118: 정답 SOL5
                8'd118: begin
                    led_out = 8'b0000_0001; // LED1 (SOL5)
                    target_note = SOL5;
                end

                // [TARGET 10] Addr 136: 정답 MI5
                8'd136: begin
                    led_out = 8'b0010_0000; // LED6 (MI6)
                    target_note = MI5;
                end

                // [TARGET 11] Addr 148: 정답 DO5
                8'd148: begin
                    led_out = 8'b0000_1000; // LED4 (DO6)
                    target_note = DO5;
                end

                // [TARGET 12] Addr 166: 정답 SOL4
                8'd166: begin
                    led_out = 8'b0000_0001; // LED1 (SOL5)
                    target_note = SOL4;
                end

                // [TARGET 13] Addr 170: 정답 SOL4
                8'd170: begin
                    led_out = 8'b0000_0001; // LED1 (SOL5)
                    target_note = SOL4;
                end

                // [TARGET 14] Addr 200: 정답 MI5
                8'd200: begin
                    led_out = 8'b0010_0000; // LED6 (MI6)
                    target_note = MI5;
                end

                // [TARGET 15] Addr 212: 정답 DO5
                8'd212: begin
                    led_out = 8'b0000_1000; // LED4 (DO6)
                    target_note = DO5;
                end

                // [기타] Addr 0~255 외의 값이 들어오면 모두 0
                default: begin
                    led_out = 8'h00;
                    target_note = 12'd0;
                end
            endcase
        end
    end
endmodule
