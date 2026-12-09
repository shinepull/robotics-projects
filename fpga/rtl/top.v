module top (
    input  clk,
    input  rst,
    input  [2:0] in_from_keypad,
    output [3:0] out_to_keypad,
    input  [7:0] in_sw,
    output out_to_piezo,
    output [7:0] out_to_led, // Guide LED
    output lcd_e, lcd_rw, lcd_rs,
    output [7:0] lcd_data
);

    wire rst_n = ~rst;

    // 1. 입력 컨트롤러
    wire [11:0] user_note;
    wire        key_valid_pulse;

    input_controller IN_CTRL (
        .clk(clk), .rst(rst_n),
        .in_from_keypad(in_from_keypad), .out_to_keypad(out_to_keypad),
        .sw(in_sw), .user_note(user_note), .key_valid_pulse(key_valid_pulse)
    );

    // 2. Music Player (종료 신호 is_finished는 필요시 LED 깜빡임 등에 활용 가능)
    wire [11:0] bgm_melody;
    wire [7:0]  bgm_addr;
    wire        is_game_over;

    music_player_simple PLAYER (
        .clk(clk), .rst(rst_n),
        .piezo_out(out_to_piezo),
        .current_melody_out(bgm_melody),
        .current_addr_out(bgm_addr),
        .is_finished(is_game_over)
    );

    wire is_blank = (bgm_melody == 12'd0) && (!is_game_over);
    // 게임 끝나면 blank 처리 안 함

    // 3. LED Guide & Hint (Target Note 생성)
    wire [11:0] target_note; // 정답 노트

    led_guide_hint LED_HINT (
        .score_addr(bgm_addr),
        .bgm_melody(bgm_melody),
        .led_out(out_to_led),
        .target_note(target_note) // 정답 출력
    );

    // 4. Reaction Game Logic (수정됨: 정답 확인 및 점수 스케일링)
    wire [31:0] total_score;
    wire [31:0] last_reaction;

    reaction_core REACT (
        .clk(clk), .rst(rst_n),
        .is_blank(is_blank),
        .key_valid(key_valid_pulse),
        .user_note(user_note),     // 사용자 입력 연결
        .target_note(target_note), // 정답 연결
        .last_reaction(last_reaction),
        .total_score(total_score),
        .score_valid()
    );

    // 5. Text LCD
    text_lcd TXL (
        .clk(clk), .rst(rst_n),
        .score_in(total_score), .reaction_in(last_reaction),
        .lcd_e(lcd_e), .lcd_rw(lcd_rw), .lcd_rs(lcd_rs), .lcd_data(lcd_data)
    );

endmodule
