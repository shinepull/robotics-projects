module music_player_simple(
    input  clk,
    input  rst,
    output piezo_out,
    output [11:0] current_melody_out,
    output reg [7:0] current_addr_out, // 현재 주소
    output reg is_finished             // 곡 끝남 신호
);

    parameter TICK_TIME = 12500000;
    parameter MAX_ADDR = 247; // music_mem의 실제 끝 주소로 변경

    wire [19:0] mem_data;
    wire [11:0] bgm_melody;
    wire [7:0]  bgm_duration;

    reg  [7:0]  score_addr;
    reg  [31:0] tick_cnt;
    reg  [7:0]  duration_cnt;

    music_mem u_mem ( .addr(score_addr), .data_out(mem_data) );

    assign bgm_melody   = mem_data[19:8];
    assign bgm_duration = mem_data[7:0];

    always @(*) current_addr_out = score_addr;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            score_addr   <= 0;
            tick_cnt     <= 0;
            duration_cnt <= 0;
            is_finished  <= 0;
        end
        else begin
            if (is_finished) begin
                // 아무것도 안 함 (또는 piezo 끄기 위해 melody=0 처리 등)
            end
            else begin
                if (duration_cnt == 0) begin
                    if (score_addr >= MAX_ADDR) begin
                        is_finished <= 1;
                    end
                    else begin
                        if (bgm_duration != 0) begin
                            duration_cnt <= bgm_duration;
                            tick_cnt     <= 0;
                        end
                        else begin
                            score_addr   <= score_addr + 1;
                        end
                    end
                end
                else begin
                    if (tick_cnt >= TICK_TIME - 1) begin
                        tick_cnt     <= 0;
                        duration_cnt <= duration_cnt - 1;

                        if (duration_cnt == 1) begin
                             score_addr <= score_addr + 1;
                        end
                    end
                    else tick_cnt <= tick_cnt + 1;
                end
            end
        end
    end

    // [수정] BLANK일 때 melody를 0으로 강제 설정
    wire [11:0] real_melody = (bgm_melody == 12'd0) ? 12'd0 : bgm_melody;
    wire        real_valid  = (duration_cnt != 0) && (!is_finished) && (bgm_melody != 12'd0);

    piezo u_piezo (
        .clk(clk),
        .rst(rst),
        .valid(real_valid),
        .melody(real_melody),
        .out_to_piezo(piezo_out)
    );

    assign current_melody_out = real_melody;

endmodule
