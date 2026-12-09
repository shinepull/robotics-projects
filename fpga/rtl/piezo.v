module piezo (
    input  clk, // 50MHz
    input  rst,
    input  valid,
    input  [11:0] melody,
    output out_to_piezo
);

    integer cnt, cnt_limit;
    reg buff;

    always @(melody) begin
        // TO-DO
        case (melody) // base frequency: 50MHz
            12'b000000000001: cnt_limit =   23889; // C = 50,000,000 / 1046.50 / 2
            12'b000000000010: cnt_limit =   21283; // D = 50,000,000 / 1174.66 / 2
            12'b000000000100: cnt_limit =   18961; // E = 50,000,000 / 1318.51 / 2
            12'b000000001000: cnt_limit =   17897; // F = 50,000,000 / 1396.91 / 2
            12'b000000010000: cnt_limit =   15944; // G = 50,000,000 / 1567.98 / 2
            12'b000000100000: cnt_limit =   14205; // A = 50,000,000 / 1760.00 / 2
            12'b000001000000: cnt_limit =   12655; // B = 50,000,000 / 1975.53 / 2
            12'b000010000000: cnt_limit =   11945; // C = 50,000,000 / 2093.01 / 2
            12'b000100000000: cnt_limit =   10641; // D = 50,000,000 / 2349.32 / 2
            12'b001000000000: cnt_limit =    9480; // E = 50,000,000 / 2637.02 / 2
            12'b010000000000: cnt_limit =    8948; // F = 50,000,000 / 2793.83 / 2
            12'b100000000000: cnt_limit =    7972; // G = 50,000,000 / 3135.96 / 2
                     default: cnt_limit = 1000000; // no sound
        endcase
    end

    always @(posedge clk or negedge rst) begin
        if (~rst) begin // reset=0
            buff = 0;
            cnt  = 0;
        end else if (valid == 1) begin
            if (cnt >= cnt_limit) begin
                cnt  = 0;      // initial cnt
                buff = ~buff;  // change buff -> generate waveform
            end else
                cnt = cnt + 1; // increase cnt
        end else begin // maintain data
            cnt  = cnt;
            buff = buff;
        end
    end

    assign out_to_piezo = buff;

endmodule
