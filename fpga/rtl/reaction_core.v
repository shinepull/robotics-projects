module reaction_core(
    input        clk,
    input        rst,
    input        is_blank,       // 현재 Blank 구간인가?
    input        key_valid,      // 키가 눌렸는가? (1클럭 펄스)
    input [11:0] user_note,     // 사용자가 누른 키
    input [11:0] target_note,   // 맞춰야 할 정답 키

    output reg [31:0] last_reaction, // 반응시간 (ms 단위)
    output reg [31:0] total_score,   // 합산 점수
    output reg        score_valid
);

    reg [31:0] ms_counter;       // 1ms를 세기 위한 프리스케일러
    reg [31:0] reaction_timer;   // 현재 Blank에서의 경과 시간(ms)
    reg        in_blank;         // Blank 구간 진입 플래그
    reg        scored_this_turn; // 이번 Blank에서 이미 점수를 얻었는지

    // 1ms = 50,000 clock cycles (50MHz 기준)
    localparam MS_LIMIT = 50000;
    // 한 문제당 제한시간 (예: 2초 = 2000ms)
    localparam TIMEOUT  = 2000;

    reg ms_tick; // 1ms 틱 신호

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            ms_counter       <= 0;
            ms_tick          <= 0;
            reaction_timer   <= 0;
            in_blank         <= 0;
            scored_this_turn <= 0;
            last_reaction    <= 0;
            total_score      <= 0;
            score_valid      <= 0;
        end else begin
            score_valid <= 0;
            ms_tick     <= 0;

            // 1. 1ms 틱 생성
            if (ms_counter >= MS_LIMIT) begin
                ms_counter <= 0;
                ms_tick    <= 1; // 1ms 틱 발생
            end else begin
                ms_counter <= ms_counter + 1;
            end

            // 2. Blank 구간 관리
            if (is_blank) begin
                if (!in_blank) begin
                    // Blank 시작! 초기화
                    in_blank         <= 1;
                    reaction_timer   <= 0;
                    scored_this_turn <= 0;
                    ms_counter       <= 0;
                end
                else begin
                    // Blank 진행 중
                    if (ms_tick && reaction_timer < TIMEOUT)
                        reaction_timer <= reaction_timer + 1;

                    // [핵심] 키 입력 처리
                    // 이미 점수 얻은 적 없고 && 키가 눌렸고 && 정답과 일치할 때
                    if (!scored_this_turn && key_valid && (user_note == target_note) && (target_note != 0)) begin
                        scored_this_turn <= 1; // 중복 채점 방지
                        last_reaction    <= reaction_timer; // 반응시간 기록 (ms)

                        // [점수 계산] 빨리 누를수록 고득점
                        // 예: 1000 - 반응시간(ms). 반응 300ms -> 700점.
                        // 음수 방지를 위해 조건문 사용
                        if (reaction_timer < 1000)
                            total_score <= total_score + (1000 - reaction_timer);
                        else
                            total_score <= total_score + 10; // 늦어도 맞추면 기본점수 10점

                        score_valid <= 1;
                    end
                end
            end
            else begin
                // Blank 아님 (음악 재생 중)
                in_blank <= 0;
            end
        end
    end

endmodule
