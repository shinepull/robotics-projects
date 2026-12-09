module music_mem(
    input [7:0] addr,
    output reg [19:0] data_out
);

    // Piezo 모듈용 12비트 One-Hot 코드
    localparam DO4  = 12'b000000000001;
    localparam RE4  = 12'b000000000010;
    localparam MI4  = 12'b000000000100;
    localparam FA4  = 12'b000000001000;
    localparam SOL4 = 12'b000000010000;
    localparam LA4  = 12'b000000100000;
    localparam SI4  = 12'b000001000000;

    localparam DO5  = 12'b000010000000;
    localparam RE5  = 12'b000100000000;
    localparam MI5  = 12'b001000000000;
    localparam FA5  = 12'b010000000000;
    localparam SOL5 = 12'b100000000000;

    localparam BLANK = 12'b000000000000;

    // 박자
    localparam sixteen = 8'b00000001; //16분음표(1틱)
    localparam Pal = 8'b00000010; // 8분음표 (2틱)
    localparam Sa = 8'b00000100;  // 4분음표 (4틱)
    localparam Ee = 8'b00001000;  // 2분음표 (8틱)
    localparam jum_Ee = 8'b00001100; // 점 2분음표 (12틱)

    // [1] ROM 선언 (크기 늘림)
    reg [19:0] rom [0:255];
    integer i;

    // [2] ROM 초기화
    initial begin
        // 1. 전체 초기화
        for (i = 0; i <= 255; i = i + 1) begin
             rom[i] = {BLANK, 8'd0};
        end

        // 2. 악보 데이터 입력 (총 15개 BLANK 배치)

        rom[0]  = {SOL4, Sa};
        rom[1]  = {BLANK, sixteen}; // 무음 추가
        rom[2]  = {DO5, Sa};
        rom[3]  = {BLANK, sixteen}; // 무음 추가
        rom[4]  = {SI4, Pal};
        rom[5]  = {BLANK, sixteen}; // 무음 추가
        rom[6]  = {DO5, Pal};
        rom[7]  = {BLANK, sixteen}; // 무음 추가

        // [TARGET 1]
        rom[8]  = {BLANK, Sa}; // 원래 RE5
        rom[9]  = {BLANK, sixteen}; // 무음 추가

        rom[10] = {DO5, Pal};
        rom[11] = {BLANK, sixteen}; // 무음 추가
        rom[12] = {RE5, Pal};
        rom[13] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 2]
        rom[14] = {BLANK, Sa}; // 원래 MI5
        rom[15] = {BLANK, sixteen}; // 무음 추가

        rom[16] = {FA5, Pal};
        rom[17] = {BLANK, sixteen}; // 무음 추가
        rom[18] = {MI5, Pal};
        rom[19] = {BLANK, sixteen}; // 무음 추가
        rom[20] = {LA4, Sa};
        rom[21] = {BLANK, sixteen}; // 무음 추가
        rom[22] = {RE5, Pal};
        rom[23] = {BLANK, sixteen}; // 무음 추가
        rom[24] = {RE5, Pal};
        rom[25] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 3]
        rom[26] = {BLANK, Sa}; // 원래 DO5
        rom[27] = {BLANK, sixteen}; // 무음 추가

        rom[28] = {DO5, Pal};
        rom[29] = {BLANK, sixteen}; // 무음 추가
        rom[30] = {DO5, Pal};
        rom[31] = {BLANK, sixteen}; // 무음 추가
        rom[32] = {SI4, Sa};
        rom[33] = {BLANK, sixteen}; // 무음 추가
        rom[34] = {LA4, Pal};
        rom[35] = {BLANK, sixteen}; // 무음 추가
        rom[36] = {SI4, Pal};
        rom[37] = {BLANK, sixteen}; // 무음 추가
        rom[38] = {DO5, jum_Ee};
        rom[39] = {BLANK, sixteen}; // 무음 추가
        rom[40] = {SOL4, Pal};
        rom[41] = {BLANK, sixteen}; // 무음 추가
        rom[42] = {SOL4, Pal};
        rom[43] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 4]
        rom[44] = {BLANK, Sa}; // 원래 DO5
        rom[45] = {BLANK, sixteen}; // 무음 추가

        rom[46] = {SI4, Pal};
        rom[47] = {BLANK, sixteen}; // 무음 추가
        rom[48] = {DO5, Pal};
        rom[49] = {BLANK, sixteen}; // 무음 추가
        rom[50] = {RE5, Sa};
        rom[51] = {BLANK, sixteen}; // 무음 추가
        rom[52] = {DO5, Pal};
        rom[53] = {BLANK, sixteen}; // 무음 추가
        rom[54] = {RE5, Pal};
        rom[55] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 5]
        rom[56] = {BLANK, Sa}; // 원래 MI5
        rom[57] = {BLANK, sixteen}; // 무음 추가

        rom[58] = {FA5, Pal};
        rom[59] = {BLANK, sixteen}; // 무음 추가
        rom[60] = {MI5, Pal};
        rom[61] = {BLANK, sixteen}; // 무음 추가
        rom[62] = {LA4, Sa};
        rom[63] = {BLANK, sixteen}; // 무음 추가
        rom[64] = {RE5, Pal};
        rom[65] = {BLANK, sixteen}; // 무음 추가
        rom[66] = {RE5, Pal};
        rom[67] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 6]
        rom[68] = {BLANK, Sa}; // 원래 DO5
        rom[69] = {BLANK, sixteen}; // 무음 추가

        rom[70] = {DO5, Pal};
        rom[71] = {BLANK, sixteen}; // 무음 추가
        rom[72] = {DO5, Pal};
        rom[73] = {BLANK, sixteen}; // 무음 추가
        rom[74] = {SI4, Sa};
        rom[75] = {BLANK, sixteen}; // 무음 추가
        rom[76] = {LA4, Pal};
        rom[77] = {BLANK, sixteen}; // 무음 추가
        rom[78] = {SI4, Pal};
        rom[79] = {BLANK, sixteen}; // 무음 추가
        rom[80] = {DO5, jum_Ee};
        rom[81] = {BLANK, sixteen}; // 무음 추가
        rom[82] = {SOL4, Pal};
        rom[83] = {BLANK, sixteen}; // 무음 추가
        rom[84] = {SOL4, Pal};
        rom[85] = {BLANK, sixteen}; // 무음 추가

        rom[86] = {DO5, jum_Ee};
        rom[87] = {BLANK, sixteen}; // 무음 추가
        rom[88] = {DO5, Pal};
        rom[89] = {BLANK, sixteen}; // 무음 추가
        rom[90] = {MI5, Pal};
        rom[91] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 7]
        rom[92] = {BLANK, Sa}; // 원래 SOL5
        rom[93] = {BLANK, sixteen}; // 무음 추가

        rom[94] = {MI5, Pal};
        rom[95] = {BLANK, sixteen}; // 무음 추가
        rom[96] = {RE5, Pal};
        rom[97] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 8]
        rom[98] = {BLANK, Sa}; // 원래 DO5
        rom[99] = {BLANK, sixteen}; // 무음 추가

        rom[100] = {SI4, Pal};
        rom[101] = {BLANK, sixteen}; // 무음 추가
        rom[102] = {DO5, Pal};
        rom[103] = {BLANK, sixteen}; // 무음 추가
        rom[104] = {RE5, Pal};
        rom[105] = {BLANK, sixteen}; // 무음 추가
        rom[106] = {DO5, Pal};
        rom[107] = {BLANK, sixteen}; // 무음 추가
        rom[108] = {SI4, Pal};
        rom[109] = {BLANK, sixteen}; // 무음 추가
        rom[110] = {LA4, Pal};
        rom[111] = {BLANK, sixteen}; // 무음 추가
        rom[112] = {SOL4, Ee};
        rom[113] = {BLANK, sixteen}; // 무음 추가
        rom[114] = {DO5, Pal};
        rom[115] = {BLANK, sixteen}; // 무음 추가
        rom[116] = {MI5, Pal};
        rom[117] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 9]
        rom[118] = {BLANK, Sa}; // 원래 SOL5
        rom[119] = {BLANK, sixteen}; // 무음 추가

        rom[120] = {MI5, Pal};
        rom[121] = {BLANK, sixteen}; // 무음 추가
        rom[122] = {RE5, Pal};
        rom[123] = {BLANK, sixteen}; // 무음 추가
        rom[124] = {DO5, Sa};
        rom[125] = {BLANK, sixteen}; // 무음 추가
        rom[126] = {SI4, Pal};
        rom[127] = {BLANK, sixteen}; // 무음 추가
        rom[128] = {DO5, jum_Ee};
        rom[129] = {BLANK, sixteen}; // 무음 추가
        rom[130] = {SOL4, Pal};
        rom[131] = {BLANK, sixteen}; // 무음 추가
        rom[132] = {SOL4, Ee};
        rom[133] = {BLANK, sixteen}; // 무음 추가
        rom[134] = {DO5, Ee};
        rom[135] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 10]
        rom[136] = {BLANK, Sa}; // 원래 MI5
        rom[137] = {BLANK, sixteen}; // 무음 추가

        rom[138] = {FA5, Pal};
        rom[139] = {BLANK, sixteen}; // 무음 추가
        rom[140] = {MI5, Pal};
        rom[141] = {BLANK, sixteen}; // 무음 추가
        rom[142] = {LA4, Sa};
        rom[143] = {BLANK, sixteen}; // 무음 추가
        rom[144] = {RE5, Pal};
        rom[145] = {BLANK, sixteen}; // 무음 추가
        rom[146] = {RE5, Pal};
        rom[147] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 11]
        rom[148] = {BLANK, Sa}; // 원래 DO5
        rom[149] = {BLANK, sixteen}; // 무음 추가

        rom[150] = {DO5, Pal};
        rom[151] = {BLANK, sixteen}; // 무음 추가
        rom[152] = {DO5, Pal};
        rom[153] = {BLANK, sixteen}; // 무음 추가
        rom[154] = {SI4, Sa};
        rom[155] = {BLANK, sixteen}; // 무음 추가
        rom[156] = {LA4, Pal};
        rom[157] = {BLANK, sixteen}; // 무음 추가
        rom[158] = {SI4, Pal};
        rom[159] = {BLANK, sixteen}; // 무음 추가
        rom[160] = {DO5, jum_Ee};
        rom[161] = {BLANK, sixteen}; // 무음 추가
        rom[162] = {SOL4, Pal};
        rom[163] = {BLANK, sixteen}; // 무음 추가
        rom[164] = {SOL4, Pal};
        rom[165] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 12]
        rom[166] = {BLANK, Sa}; // 원래 SOL4
        rom[167] = {BLANK, sixteen}; // 무음 추가

        rom[168] = {MI4, Sa};
        rom[169] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 13]
        rom[170] = {BLANK, Sa}; // 원래 SOL4
        rom[171] = {BLANK, sixteen}; // 무음 추가

        rom[172] = {MI4, Sa};
        rom[173] = {BLANK, sixteen}; // 무음 추가
        rom[174] = {SOL4, Pal};
        rom[175] = {BLANK, sixteen}; // 무음 추가
        rom[176] = {SOL4, Pal};
        rom[177] = {BLANK, sixteen}; // 무음 추가
        rom[178] = {DO5, Sa};
        rom[179] = {BLANK, sixteen}; // 무음 추가
        rom[180] = {SOL4, Pal};
        rom[181] = {BLANK, sixteen}; // 무음 추가
        rom[182] = {SOL4, Pal};
        rom[183] = {BLANK, sixteen}; // 무음 추가
        rom[184] = {LA4, Pal};
        rom[185] = {BLANK, sixteen}; // 무음 추가
        rom[186] = {LA4, Pal};
        rom[187] = {BLANK, sixteen}; // 무음 추가
        rom[188] = {SOL4, Pal};
        rom[189] = {BLANK, sixteen}; // 무음 추가
        rom[190] = {MI4, Pal};
        rom[191] = {BLANK, sixteen}; // 무음 추가
        rom[192] = {SOL4, Pal};
        rom[193] = {BLANK, sixteen}; // 무음 추가
        rom[194] = {DO5, Ee};
        rom[195] = {BLANK, sixteen}; // 무음 추가
        rom[196] = {DO5, Ee};
        rom[197] = {BLANK, sixteen}; // 무음 추가
        rom[198] = {MI5, Sa};
        rom[199] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 14]
        rom[200] = {BLANK, Sa}; // 원래 MI5
        rom[201] = {BLANK, sixteen}; // 무음 추가

        rom[202] = {FA5, Pal};
        rom[203] = {BLANK, sixteen}; // 무음 추가
        rom[204] = {MI5, Pal};
        rom[205] = {BLANK, sixteen}; // 무음 추가
        rom[206] = {LA4, Sa};
        rom[207] = {BLANK, sixteen}; // 무음 추가
        rom[208] = {RE5, Pal};
        rom[209] = {BLANK, sixteen}; // 무음 추가
        rom[210] = {RE5, Pal};
        rom[211] = {BLANK, sixteen}; // 무음 추가

        // [TARGET 15]
        rom[212] = {BLANK, Sa}; // 원래 DO5
        rom[213] = {BLANK, sixteen}; // 무음 추가

        rom[214] = {SOL4, Sa};
        rom[215] = {BLANK, sixteen}; // 무음 추가
        rom[216] = {DO5, Pal};
        rom[217] = {BLANK, sixteen}; // 무음 추가
        rom[218] = {SI4, Pal};
        rom[219] = {BLANK, sixteen}; // 무음 추가
        rom[220] = {DO5, Pal};
        rom[221] = {BLANK, sixteen}; // 무음 추가
        rom[222] = {RE5, Sa};
        rom[223] = {BLANK, sixteen}; // 무음 추가
        rom[224] = {DO5, Pal};
        rom[225] = {BLANK, sixteen}; // 무음 추가
        rom[226] = {RE5, Pal};
        rom[227] = {BLANK, sixteen}; // 무음 추가
        rom[228] = {MI5, Sa};
        rom[229] = {BLANK, sixteen}; // 무음 추가
        rom[230] = {FA5, Pal};
        rom[231] = {BLANK, sixteen}; // 무음 추가
        rom[232] = {MI5, Pal};
        rom[233] = {BLANK, sixteen}; // 무음 추가
        rom[234] = {LA4, Sa};
        rom[235] = {BLANK, sixteen}; // 무음 추가
        rom[236] = {RE5, Pal};
        rom[237] = {BLANK, sixteen}; // 무음 추가
        rom[238] = {RE5, Pal};
        rom[239] = {BLANK, sixteen}; // 무음 추가
        rom[240] = {DO5, Sa};
        rom[241] = {BLANK, sixteen}; // 무음 추가
        rom[242] = {SOL4, Sa};
        rom[243] = {BLANK, sixteen}; // 무음 추가
        rom[244] = {DO5, Pal};
        rom[245] = {BLANK, sixteen}; // 무음 추가
        rom[246] = {SI4, Pal};
        rom[247] = {BLANK, sixteen}; // 무음 추가
    end

    // [3] 동기식 읽기
    always @(*) begin
        data_out = rom[addr];
    end

endmodule
