module text_lcd (
    input clk,
    input rst,
    input [31:0] score_in,
    input [31:0] reaction_in,
    input game_over, // 게임 종료 신호
    output lcd_e,
    output reg lcd_rw,
    output reg lcd_rs,
    output reg [7:0] lcd_data
);

    // 파라미터 및 상태 정의
    parameter DELAY      = 3'b000;
    parameter FUNC_SET   = 3'b001;
    parameter ENTRY_MODE = 3'b010;
    parameter DISP_ONOFF = 3'b011;
    parameter LINE_1     = 3'b100;
    parameter LINE_2     = 3'b101;
    parameter DELAY_T    = 3'b110;
    parameter DISP_CLEAR = 3'b111;

    reg [2:0] state;
    integer cnt;
    integer cnt_clk_100Hz;
    reg     clk_100Hz;

    // 100Hz Gen
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            cnt_clk_100Hz = 0;
            clk_100Hz = 0;
        end else if (cnt_clk_100Hz >= 250000) begin
            cnt_clk_100Hz = 0;
            clk_100Hz = ~clk_100Hz;
        end else cnt_clk_100Hz = cnt_clk_100Hz + 1;
    end

    // State Machine
    always @(posedge clk_100Hz or negedge rst) begin
        if (~rst) state = DELAY;
        else begin
            case (state)
                DELAY:       if(cnt==70)  state = FUNC_SET;
                FUNC_SET:    if(cnt==30)  state = DISP_ONOFF;
                DISP_ONOFF:  if(cnt==30)  state = ENTRY_MODE;
                ENTRY_MODE:  if(cnt==30)  state = LINE_1;
                LINE_1:      if(cnt==20)  state = LINE_2;
                LINE_2:      if(cnt==20)  state = DELAY_T;
                DELAY_T:     if(cnt==10)  state = LINE_1;
                DISP_CLEAR:  if(cnt==200) state = LINE_1;
                default:                  state = DELAY;
            endcase
        end
    end

    // Counter
    always @(posedge clk_100Hz or negedge rst) begin
        if(~rst) cnt=0;
        else begin
            case(state)
                DELAY:       if(cnt>=70)  cnt=0;  else cnt=cnt+1;
                FUNC_SET:    if(cnt>=30)  cnt=0;  else cnt=cnt+1;
                DISP_ONOFF:  if(cnt>=30)  cnt=0;  else cnt=cnt+1;
                ENTRY_MODE:  if(cnt>=30)  cnt=0;  else cnt=cnt+1;
                LINE_1:      if(cnt>=20)  cnt=0;  else cnt=cnt+1;
                LINE_2:      if(cnt>=20)  cnt=0;  else cnt=cnt+1;
                DELAY_T:     if(cnt>=10)  cnt=0;  else cnt=cnt+1;
                DISP_CLEAR:  if(cnt>=200) cnt=0;  else cnt=cnt+1;
                default:                  cnt=0;
            endcase
        end
    end

    // 10진수 변환용 자릿수 계산
    function [7:0] get_digit_char;
        input [31:0] val;
        input integer place;
        reg [3:0] d;
        begin
            d = (val / place) % 10;
            get_digit_char = {4'h3, d}; // ASCII '0' ~ '9'
        end
    endfunction

    // Output Logic
    always @(posedge clk_100Hz or negedge rst) begin
        if(~rst) begin
            lcd_rw = 1;
            lcd_rs = 1;
            lcd_data = 0;
        end else begin
            case(state)
                FUNC_SET:   begin lcd_rw=0; lcd_rs=0; lcd_data=8'h38; end
                DISP_ONOFF: begin lcd_rw=0; lcd_rs=0; lcd_data=8'h0c; end
                ENTRY_MODE: begin lcd_rw=0; lcd_rs=0; lcd_data=8'h06; end

                LINE_1: begin // "SCORE: 00001234" (게임 중) 또는 "GAME END" (게임 종료)
                    lcd_rw = 0;
                    case(cnt)
                        0: begin lcd_rs=0; lcd_data=8'h80; end
                        1: begin lcd_rs=1; lcd_data="S"; end
                        2: begin lcd_rs=1; lcd_data="C"; end
                        3: begin lcd_rs=1; lcd_data="O"; end
                        4: begin lcd_rs=1; lcd_data="R"; end
                        5: begin lcd_rs=1; lcd_data="E"; end
                        6: begin lcd_rs=1; lcd_data=":"; end
                        7: begin lcd_rs=1; lcd_data=" "; end
                        // 게임 중: 점수 출력, 게임 종료: "GAME END" 출력
                        8: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data="G";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 10000000);
                            end
                        end
                        9: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data="A";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 1000000);
                            end
                        end
                        10: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data="M";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 100000);
                            end
                        end
                        11: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data="E";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 10000);
                            end
                        end
                        12: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data=" ";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 1000);
                            end
                        end
                        13: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data="E";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 100);
                            end
                        end
                        14: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data="N";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 10);
                            end
                        end
                        15: begin
                            if (game_over) begin
                                lcd_rs=1; lcd_data="D";
                            end else begin
                                lcd_rs=1; lcd_data=get_digit_char(score_in, 1);
                            end
                        end
                        default: begin lcd_rs=1; lcd_data=" "; end
                    endcase
                end

                LINE_2: begin // "LAST : 00001234" (게임 중)
                    lcd_rw = 0;
                    case(cnt)
                        0: begin lcd_rs=0; lcd_data=8'hC0; end
                        1: begin lcd_rs=1; lcd_data="L"; end
                        2: begin lcd_rs=1; lcd_data="A"; end
                        3: begin lcd_rs=1; lcd_data="S"; end
                        4: begin lcd_rs=1; lcd_data="T"; end
                        5: begin lcd_rs=1; lcd_data=" "; end
                        6: begin lcd_rs=1; lcd_data=":"; end
                        7: begin lcd_rs=1; lcd_data=" "; end
                        8:  begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 10000000); end
                        9:  begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 1000000); end
                        10: begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 100000); end
                        11: begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 10000); end
                        12: begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 1000); end
                        13: begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 100); end
                        14: begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 10); end
                        15: begin lcd_rs=1; lcd_data=get_digit_char(reaction_in, 1); end
                        default: begin lcd_rs=1; lcd_data=" "; end
                    endcase
                end

                DELAY_T:    begin lcd_rw=1; lcd_rs=1; lcd_data=0; end
                DISP_CLEAR: begin lcd_rw=0; lcd_rs=0; lcd_data=1; end
                default:    begin lcd_rw=1; lcd_rs=1; lcd_data=0; end
            endcase
        end
    end

    assign lcd_e = clk_100Hz;

endmodule
