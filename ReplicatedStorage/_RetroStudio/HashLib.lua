-- Script Path: game:GetService("ReplicatedStorage")._RetroStudio.HashLib
-- Took 0.16s to decompile.
-- Executor: Codex (0.750.0.7502041)

local Base64 = require(script.Base64)
local Ipairs = ipairs
local Bit32Band = bit32.band
local Bit32Bor = bit32.bor
local Bit32Bxor = bit32.bxor
local Bit32Lshift = bit32.lshift
local Bit32Rshift = bit32.rshift
local Bit32Lrotate = bit32.lrotate
local Bit32Rrotate = bit32.rrotate
local Data = {}
local Data2 = {}
local Data3 = {}
local Data4 = {}
local function Sha256Feed64(Data, Arg2, Value, Value2)
    local Index = Data[1]
    local Index2 = Data[2]
    local Index3 = Data[3]
    local Index4 = Data[4]
    local Index5 = Data[5]
    local Index6 = Data[6]
    local Index7 = Data[7]
    local Index8 = Data[8]

    for Index9 = Value, Value + Value2 - 1, 64 do
        local Total = Index9

        for Index10 = 1, 16 do
            Total += 4

            local Total2 = Total - 3
            local Byte, Result2, Result3, Result4 = string.byte(Arg2, Total2, Total)
            Data3[Index10] = ((Byte * 256 + Result2) * 256 + Result3) * 256 + Result4
        end

        for Index11 = 17, 64 do
            local Index12 = Data3[Index11 - 15]
            local Index13 = Data3[Index11 - 2]
            Data3[Index11] = Bit32Bxor(Bit32Rrotate(Index12, 7), Bit32Lrotate(Index12, 14), (Bit32Rshift(Index12, 3))) + Bit32Bxor(
                Bit32Lrotate(Index13, 15), Bit32Lrotate(Index13, 13), (Bit32Rshift(Index13, 10))
            ) + Data3[Index11 - 7] + Data3[Index11 - 16]
        end

        local Index14 = Index
        local Index15 = Index2
        local Index16 = Index3
        local Index17 = Index4
        local Index18 = Index5
        local Index19 = Index6
        local Index20 = Index7
        local Index21 = Index8

        for Index22 = 1, 64 do
            local Number10 = Bit32Rrotate(Index18, 6)
            local Number11 = Bit32Rrotate(Index18, 11)
            local Number12 = Bit32Lrotate(Index18, 7)
            local Number13 = Bit32Bxor(Number10, Number11, Number12)
            Number11, Number12 = Index18, Index19

            local Number15 = Number13 + Bit32Band(Number11, Number12) + Bit32Band(-1 - Index18, Index20) + Index21 + Data4[Index22] + Data3[Index22]
            Index21 = Index20
            Index20 = Index19
            Index19 = Index18
            Index18 = Number15 + Index17
            Index17 = Index16
            Index16 = Index15
            Index15 = Index14
            Index14 = Number15 + Bit32Band(Index17, Index16) + Bit32Band(Index14, (Bit32Bxor(Index17, Index16))) + Bit32Bxor(
                Bit32Rrotate(Index14, 2), Bit32Rrotate(Index14, 13), (Bit32Lrotate(Index14, 10))
            )
        end

        Index = (Index14 + Index) % 4.294967296e+09
        Index2 = (Index15 + Index2) % 4.294967296e+09
        Index3 = (Index16 + Index3) % 4.294967296e+09
        Index4 = (Index17 + Index4) % 4.294967296e+09
        Index5 = (Index18 + Index5) % 4.294967296e+09
        Index6 = (Index19 + Index6) % 4.294967296e+09
        Index7 = (Index20 + Index7) % 4.294967296e+09
        Index8 = (Index21 + Index8) % 4.294967296e+09
    end

    Data[1] = Index
    Data[2] = Index2
    Data[3] = Index3
    Data[4] = Index4
    Data[5] = Index5
    Data[6] = Index6
    Data[7] = Index7
    Data[8] = Index8
end

local Data5 = {}
local function Sha512Feed128(Data, Data2, Arg3, Value, Value2)
    local Index = Data[1]
    local Index2 = Data[2]
    local Index3 = Data[3]
    local Index4 = Data[4]
    local Index5 = Data[5]
    local Index6 = Data[6]
    local Index7 = Data[7]
    local Index8 = Data[8]
    local Index9 = Data2[1]
    local Index10 = Data2[2]
    local Index11 = Data2[3]
    local Index12 = Data2[4]
    local Index13 = Data2[5]
    local Index14 = Data2[6]
    local Index15 = Data2[7]
    local Index16 = Data2[8]

    for Index17 = Value, Value + Value2 - 1, 128 do
        local Total = Index17

        for Index18 = 1, 32 do
            Total += 4

            local Total2 = Total - 3
            local Byte, Result2, Result3, Result4 = string.byte(Arg3, Total2, Total)
            Data3[Index18] = ((Byte * 256 + Result2) * 256 + Result3) * 256 + Result4
        end

        for Index19 = 34, 160, 2 do
            local Index20 = Data3[Index19 - 30]
            local Index21 = Data3[Index19 - 31]
            local Index22 = Data3[Index19 - 4]
            local Index23 = Data3[Index19 - 5]
            local Number16 = Bit32Bxor(
                Bit32Rshift(Index20, 1) + Bit32Lshift(Index21, 31), Bit32Rshift(Index20, 8) + Bit32Lshift(Index21, 24),
                Bit32Rshift(Index20, 7) + Bit32Lshift(Index21, 25)
            ) % 4.294967296e+09 + Bit32Bxor(
                Bit32Rshift(Index22, 19) + Bit32Lshift(Index23, 13), Bit32Lshift(Index22, 3) + Bit32Rshift(Index23, 29),
                Bit32Rshift(Index22, 6) + Bit32Lshift(Index23, 26)
            ) % 4.294967296e+09 + Data3[Index19 - 14] + Data3[Index19 - 32]
            local Number17 = Number16 % 4.294967296e+09
            Data3[Index19 - 1] = Bit32Bxor(
                Bit32Rshift(Index21, 1) + Bit32Lshift(Index20, 31), Bit32Rshift(Index21, 8) + Bit32Lshift(Index20, 24),
                (Bit32Rshift(Index21, 7))
            ) + Bit32Bxor(
                Bit32Rshift(Index23, 19) + Bit32Lshift(Index22, 13), Bit32Lshift(Index23, 3) + Bit32Rshift(Index22, 29),
                (Bit32Rshift(Index23, 6))
            ) + Data3[Index19 - 15] + Data3[Index19 - 33] + (Number16 - Number17) / 4.294967296e+09
            Data3[Index19] = Number17
        end

        local Index25 = Index
        local Index26 = Index2
        local Index27 = Index3
        local Index28 = Index4
        local Index29 = Index5
        local Index30 = Index6
        local Index31 = Index7
        local Index32 = Index8
        local Index33 = Index9
        local Index34 = Index10
        local Index35 = Index11
        local Index36 = Index12
        local Index37 = Index13
        local Index38 = Index14
        local Index39 = Index15
        local Index40 = Index16

        for Index41 = 1, 80 do
            local Index42 = Index41 * 2
            local Number33 = Bit32Rshift(Index29, 14) + Bit32Lshift(Index37, 18)
            local Number35 = Bit32Rshift(Index29, 18) + Bit32Lshift(Index37, 14)
            local Number36 = Bit32Lshift(Index29, 23)
            local Number37 = Number36 + Bit32Rshift(Index37, 9)
            local Number38 = Bit32Bxor(Number33, Number35, Number37) % 4.294967296e+09
            Number37, Number36 = Index29, Index30

            local Number40 = Number38 + (Bit32Band(Number37, Number36) + Bit32Band(-1 - Index29, Index31)) % 4.294967296e+09 + Index32 + Data5[Index41] + Data3[Index42]
            local Number41 = Number40 % 4.294967296e+09
            local Number43 = Bit32Rshift(Index37, 14) + Bit32Lshift(Index29, 18)
            local Number45 = Bit32Rshift(Index37, 18) + Bit32Lshift(Index29, 14)
            local Number47 = Bit32Lshift(Index37, 23) + Bit32Rshift(Index29, 9)
            local Number48 = Bit32Bxor(Number43, Number45, Number47)
            Number45, Number47 = Index37, Index38

            local Number52 = Number48 + Bit32Band(Number45, Number47) + Bit32Band(-1 - Index37, Index39) + Index40 + Data4[Index41] + Data3[Index42 - 1] + (Number40 - Number41) / 4.294967296e+09
            Index32 = Index31
            Index40 = Index39
            Index31 = Index30
            Index39 = Index38
            Index30 = Index29
            Index38 = Index37

            local Number53 = Number41 + Index28
            Index29 = Number53 % 4.294967296e+09
            Index37 = Number52 + Index36 + (Number53 - Index29) / 4.294967296e+09
            Index28 = Index27
            Index36 = Index35
            Index27 = Index26
            Index35 = Index34
            Index26 = Index25
            Index34 = Index33

            local Number57 = Number41 + (Bit32Band(Index28, Index27) + Bit32Band(Index26, (Bit32Bxor(Index28, Index27)))) % 4.294967296e+09
            local Number59 = Bit32Rshift(Index26, 28) + Bit32Lshift(Index34, 4)
            local Number61 = Bit32Lshift(Index26, 30) + Bit32Rshift(Index34, 2)
            local Number63 = Bit32Lshift(Index26, 25) + Bit32Rshift(Index34, 7)
            local Number64 = Number57 + Bit32Bxor(Number59, Number61, Number63) % 4.294967296e+09
            Index25 = Number64 % 4.294967296e+09
            Number61, Number63 = Index36, Index35
            Index33 = Number52 + (Bit32Band(Number61, Number63) + Bit32Band(Index34, (Bit32Bxor(Index36, Index35)))) + Bit32Bxor(
                Bit32Rshift(Index34, 28) + Bit32Lshift(Index26, 4), Bit32Lshift(Index34, 30) + Bit32Rshift(Index26, 2),
                Bit32Lshift(Index34, 25) + Bit32Rshift(Index26, 7)
            ) + (Number64 - Index25) / 4.294967296e+09
        end

        local Index43 = Index + Index25
        Index = Index43 % 4.294967296e+09
        Index9 = (Index9 + Index33 + (Index43 - Index) / 4.294967296e+09) % 4.294967296e+09

        local Index45 = Index2 + Index26
        Index2 = Index45 % 4.294967296e+09
        Index10 = (Index10 + Index34 + (Index45 - Index2) / 4.294967296e+09) % 4.294967296e+09

        local Index47 = Index3 + Index27
        Index3 = Index47 % 4.294967296e+09
        Index11 = (Index11 + Index35 + (Index47 - Index3) / 4.294967296e+09) % 4.294967296e+09

        local Index49 = Index4 + Index28
        Index4 = Index49 % 4.294967296e+09
        Index12 = (Index12 + Index36 + (Index49 - Index4) / 4.294967296e+09) % 4.294967296e+09

        local Index51 = Index5 + Index29
        Index5 = Index51 % 4.294967296e+09
        Index13 = (Index13 + Index37 + (Index51 - Index5) / 4.294967296e+09) % 4.294967296e+09

        local Index53 = Index6 + Index30
        Index6 = Index53 % 4.294967296e+09
        Index14 = (Index14 + Index38 + (Index53 - Index6) / 4.294967296e+09) % 4.294967296e+09

        local Index55 = Index7 + Index31
        Index7 = Index55 % 4.294967296e+09
        Index15 = (Index15 + Index39 + (Index55 - Index7) / 4.294967296e+09) % 4.294967296e+09

        local Index57 = Index8 + Index32
        Index8 = Index57 % 4.294967296e+09
        Index16 = (Index16 + Index40 + (Index57 - Index8) / 4.294967296e+09) % 4.294967296e+09
    end

    Data[1] = Index
    Data[2] = Index2
    Data[3] = Index3
    Data[4] = Index4
    Data[5] = Index5
    Data[6] = Index6
    Data[7] = Index7
    Data[8] = Index8
    Data2[1] = Index9
    Data2[2] = Index10
    Data2[3] = Index11
    Data2[4] = Index12
    Data2[5] = Index13
    Data2[6] = Index14
    Data2[7] = Index15
    Data2[8] = Index16
end

local Data6 = {}
local Data7 = {
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    28,
    25,
    26,
    27,
    0,
    0,
    10,
    9,
    11,
    12,
    0,
    15,
    16,
    17,
    18,
    0,
    20,
    22,
    23,
    21,
}
local function Md5Feed64(Data, Arg2, Value, Value2)
    local Index = Data[1]
    local Index2 = Data[2]
    local Index3 = Data[3]
    local Index4 = Data[4]

    for Index5 = Value, Value + Value2 - 1, 64 do
        local Total = Index5

        for Index6 = 1, 16 do
            Total += 4

            local Total2 = Total - 3
            local Byte, Result2, Result3, Result4 = string.byte(Arg2, Total2, Total)
            Data3[Index6] = ((Result4 * 256 + Result3) * 256 + Result2) * 256 + Byte
        end

        local Index7 = Index
        local Index8 = Index2
        local Index9 = Index3
        local Index10 = Index4
        local Total4 = 25

        for Index11 = 1, 16 do
            local Number3 = Bit32Rrotate(
                Bit32Band(Index8, Index9) + Bit32Band(-1 - Index8, Index10) + Index7 + Data6[Index11] + Data3[Index11], Total4
            ) + Index8
            Total4 = Data7[Total4]
            Index7 = Index10
            Index10 = Index9
            Index9 = Index8
            Index8 = Number3
        end

        local Total5 = 27

        for Index12 = 17, 32 do
            local Number7 = Bit32Rrotate(
                Bit32Band(Index10, Index8) + Bit32Band(-1 - Index10, Index9) + Index7 + Data6[Index12] + Data3[(Index12 * 5 - 4) % 16 + 1],
                Total5
            ) + Index8
            Total5 = Data7[Total5]
            Index7 = Index10
            Index10 = Index9
            Index9 = Index8
            Index8 = Number7
        end

        local Total6 = 28

        for Index13 = 33, 48 do
            local Number11 = Bit32Rrotate(
                Bit32Bxor(Bit32Bxor(Index8, Index9), Index10) + Index7 + Data6[Index13] + Data3[(Index13 * 3 + 2) % 16 + 1], Total6
            ) + Index8
            Total6 = Data7[Total6]
            Index7 = Index10
            Index10 = Index9
            Index9 = Index8
            Index8 = Number11
        end

        local Total7 = 26

        for Index14 = 49, 64 do
            local Number15 = Bit32Rrotate(
                Bit32Bxor(Index9, (Bit32Bor(Index8, -1 - Index10))) + Index7 + Data6[Index14] + Data3[(Index14 * 7 - 7) % 16 + 1], Total7
            ) + Index8
            Total7 = Data7[Total7]
            Index7 = Index10
            Index10 = Index9
            Index9 = Index8
            Index8 = Number15
        end

        Index = (Index7 + Index) % 4.294967296e+09
        Index2 = (Index8 + Index2) % 4.294967296e+09
        Index3 = (Index9 + Index3) % 4.294967296e+09
        Index4 = (Index10 + Index4) % 4.294967296e+09
    end

    Data[1] = Index
    Data[2] = Index2
    Data[3] = Index3
    Data[4] = Index4
end

local function Sha1Feed64(Data, Arg2, Value, Value2)
    local Index = Data[1]
    local Index2 = Data[2]
    local Index3 = Data[3]
    local Index4 = Data[4]
    local Index5 = Data[5]

    for Index6 = Value, Value + Value2 - 1, 64 do
        local Total = Index6

        for Index7 = 1, 16 do
            Total += 4

            local Total2 = Total - 3
            local Byte, Result2, Result3, Result4 = string.byte(Arg2, Total2, Total)
            Data3[Index7] = ((Byte * 256 + Result2) * 256 + Result3) * 256 + Result4
        end

        for Index8 = 17, 80 do
            Data3[Index8] = Bit32Lrotate(Bit32Bxor(Data3[Index8 - 3], Data3[Index8 - 8], Data3[Index8 - 14], Data3[Index8 - 16]), 1)
        end

        local Index13 = Index
        local Index14 = Index2
        local Index15 = Index3
        local Index16 = Index4
        local Index17 = Index5

        for Index18 = 1, 20 do
            local Number4 = Bit32Lrotate(Index13, 5) + Bit32Band(Index14, Index15) + Bit32Band(-1 - Index14, Index16) + 1.518500249e+09 + Data3[Index18] + Index17
            Index17 = Index16
            Index16 = Index15
            Index15 = Bit32Rrotate(Index14, 2)
            Index14 = Index13
            Index13 = Number4
        end

        for Index19 = 21, 40 do
            local Number6 = Bit32Lrotate(Index13, 5) + Bit32Bxor(Index14, Index15, Index16) + 1.859775393e+09 + Data3[Index19] + Index17
            Index17 = Index16
            Index16 = Index15
            Index15 = Bit32Rrotate(Index14, 2)
            Index14 = Index13
            Index13 = Number6
        end

        for Index20 = 41, 60 do
            local Number10 = Bit32Lrotate(Index13, 5) + Bit32Band(Index16, Index15) + Bit32Band(Index14, (Bit32Bxor(Index16, Index15))) + 2.400959708e+09 + Data3[Index20] + Index17
            Index17 = Index16
            Index16 = Index15
            Index15 = Bit32Rrotate(Index14, 2)
            Index14 = Index13
            Index13 = Number10
        end

        for Index21 = 61, 80 do
            local Number12 = Bit32Lrotate(Index13, 5) + Bit32Bxor(Index14, Index15, Index16) + 3.395469782e+09 + Data3[Index21] + Index17
            Index17 = Index16
            Index16 = Index15
            Index15 = Bit32Rrotate(Index14, 2)
            Index14 = Index13
            Index13 = Number12
        end

        Index = (Index13 + Index) % 4.294967296e+09
        Index2 = (Index14 + Index2) % 4.294967296e+09
        Index3 = (Index15 + Index3) % 4.294967296e+09
        Index4 = (Index16 + Index4) % 4.294967296e+09
        Index5 = (Index17 + Index5) % 4.294967296e+09
    end

    Data[1] = Index
    Data[2] = Index2
    Data[3] = Index3
    Data[4] = Index4
    Data[5] = Index5
end

local Data8 = {}
local Data9 = {}
local function KeccakFeed(Data, Data2, Arg3, Value, Value2, Value3)
    local Value4 = Value3 / 8

    for Index = Value, Value + Value2 - 1, Value3 do
        local Total = Index

        for Index2 = 1, Value4 do
            local Total2 = Total + 1
            local Total3 = Total + 4
            local Byte, Result2, Result3, Result4 = string.byte(Arg3, Total2, Total3)
            Data[Index2] = Bit32Bxor(Data[Index2], ((Result4 * 256 + Result3) * 256 + Result2) * 256 + Byte)
            Total += 8

            local Total4 = Total - 3
            Byte, Result2, Result3, Result4 = string.byte(Arg3, Total4, Total)
            Data2[Index2] = Bit32Bxor(Data2[Index2], ((Result4 * 256 + Result3) * 256 + Result2) * 256 + Byte)
        end

        local Index5 = Data[1]
        local Index6 = Data2[1]
        local Index7 = Data[2]
        local Index8 = Data2[2]
        local Index9 = Data[3]
        local Index10 = Data2[3]
        local Index11 = Data[4]
        local Index12 = Data2[4]
        local Index13 = Data[5]
        local Index14 = Data2[5]
        local Index15 = Data[6]
        local Index16 = Data2[6]
        local Index17 = Data[7]
        local Index18 = Data2[7]
        local Index19 = Data[8]
        local Index20 = Data2[8]
        local Index21 = Data[9]
        local Index22 = Data2[9]
        local Index23 = Data[10]
        local Index24 = Data2[10]
        local Index25 = Data[11]
        local Index26 = Data2[11]
        local Index27 = Data[12]
        local Index28 = Data2[12]
        local Index29 = Data[13]
        local Index30 = Data2[13]
        local Index31 = Data[14]
        local Index32 = Data2[14]
        local Index33 = Data[15]
        local Index34 = Data2[15]
        local Index35 = Data[16]
        local Index36 = Data2[16]
        local Index37 = Data[17]
        local Index38 = Data2[17]
        local Index39 = Data[18]
        local Index40 = Data2[18]
        local Index41 = Data[19]
        local Index42 = Data2[19]
        local Index43 = Data[20]
        local Index44 = Data2[20]
        local Index45 = Data[21]
        local Index46 = Data2[21]
        local Index47 = Data[22]
        local Index48 = Data2[22]
        local Index49 = Data[23]
        local Index50 = Data2[23]
        local Index51 = Data[24]
        local Index52 = Data2[24]
        local Index53 = Data[25]
        local Index54 = Data2[25]

        for Index55 = 1, 24 do
            do
                local Number = Bit32Bxor(Index5, Index15, Index25, Index35, Index45)
                local Number2 = Bit32Bxor(Index6, Index16, Index26, Index36, Index46)
                local Number3 = Bit32Bxor(Index7, Index17, Index27, Index37, Index47)
                local Number4 = Bit32Bxor(Index8, Index18, Index28, Index38, Index48)
                local Number5 = Bit32Bxor(Index9, Index19, Index29, Index39, Index49)
                local Number6 = Bit32Bxor(Index10, Index20, Index30, Index40, Index50)
                local Number7 = Bit32Bxor(Index11, Index21, Index31, Index41, Index51)
                local Number8 = Bit32Bxor(Index12, Index22, Index32, Index42, Index52)
                local Number9 = Bit32Bxor(Index13, Index23, Index33, Index43, Index53)
                local Number10 = Bit32Bxor(Index14, Index24, Index34, Index44, Index54)

                do
                    local Number13 = Bit32Bxor(
                        Number, Number5 * 2 + (Number6 % 4.294967296e+09 - Number6 % 2.147483648e+09) / 2.147483648e+09
                    )
                    local Number14 = Number6 * 2
                    local Number15 = Number14 + (Number5 % 4.294967296e+09 - Number5 % 2.147483648e+09) / 2.147483648e+09
                    local Number16 = Bit32Bxor(Number2, Number15)
                    Number15, Number14 = Number13, Index7

                    local Number17 = Bit32Bxor(Number15, Number14)
                    local Number18 = Bit32Bxor(Number16, Index8)
                    local Number19 = Bit32Bxor(Number13, Index17)
                    local Number20 = Bit32Bxor(Number16, Index18)
                    local Number21 = Bit32Bxor(Number13, Index27)
                    local Number22 = Bit32Bxor(Number16, Index28)
                    local Number23 = Bit32Bxor(Number13, Index37)
                    local Number24 = Bit32Bxor(Number16, Index38)
                    local Number25 = Bit32Bxor(Number13, Index47)
                    local Number26 = Bit32Bxor(Number16, Index48)
                    Index7 = (Number19 % 4.294967296e+09 - Number19 % 1.048576e+06) / 1.048576e+06 + Number20 * 4096
                    Index8 = (Number20 % 4.294967296e+09 - Number20 % 1.048576e+06) / 1.048576e+06 + Number19 * 4096
                    Index17 = (Number23 % 4.294967296e+09 - Number23 % 524288) / 524288 + Number24 * 8192
                    Index18 = (Number24 % 4.294967296e+09 - Number24 % 524288) / 524288 + Number23 * 8192
                    Index27 = Number17 * 2 + (Number18 % 4.294967296e+09 - Number18 % 2.147483648e+09) / 2.147483648e+09
                    Index28 = Number18 * 2 + (Number17 % 4.294967296e+09 - Number17 % 2.147483648e+09) / 2.147483648e+09
                    Index37 = Number21 * 1024 + (Number22 % 4.294967296e+09 - Number22 % 4.194304e+06) / 4.194304e+06
                    Index38 = Number22 * 1024 + (Number21 % 4.294967296e+09 - Number21 % 4.194304e+06) / 4.194304e+06
                    Index47 = Number25 * 4 + (Number26 % 4.294967296e+09 - Number26 % 1.073741824e+09) / 1.073741824e+09
                    Index48 = Number26 * 4 + (Number25 % 4.294967296e+09 - Number25 % 1.073741824e+09) / 1.073741824e+09
                end

                do
                    local Number35 = Bit32Bxor(
                        Number3, Number7 * 2 + (Number8 % 4.294967296e+09 - Number8 % 2.147483648e+09) / 2.147483648e+09
                    )
                    local Number38 = Bit32Bxor(
                        Number4, Number8 * 2 + (Number7 % 4.294967296e+09 - Number7 % 2.147483648e+09) / 2.147483648e+09
                    )
                    local Number39 = Bit32Bxor(Number35, Index9)
                    local Number40 = Bit32Bxor(Number38, Index10)
                    local Number41 = Bit32Bxor(Number35, Index19)
                    local Number42 = Bit32Bxor(Number38, Index20)
                    local Number43 = Bit32Bxor(Number35, Index29)
                    local Number44 = Bit32Bxor(Number38, Index30)
                    local Number45 = Bit32Bxor(Number35, Index39)
                    local Number46 = Bit32Bxor(Number38, Index40)
                    local Number47 = Bit32Bxor(Number35, Index49)
                    local Number48 = Bit32Bxor(Number38, Index50)
                    Index9 = (Number43 % 4.294967296e+09 - Number43 % 2.097152e+06) / 2.097152e+06 + Number44 * 2048
                    Index10 = (Number44 % 4.294967296e+09 - Number44 % 2.097152e+06) / 2.097152e+06 + Number43 * 2048
                    Index19 = (Number47 % 4.294967296e+09 - Number47 % 8) / 8 + Number48 * 5.36870912e+08 % 4.294967296e+09
                    Index20 = (Number48 % 4.294967296e+09 - Number48 % 8) / 8 + Number47 * 5.36870912e+08 % 4.294967296e+09
                    Index29 = Number41 * 64 + (Number42 % 4.294967296e+09 - Number42 % 6.7108864e+07) / 6.7108864e+07
                    Index30 = Number42 * 64 + (Number41 % 4.294967296e+09 - Number41 % 6.7108864e+07) / 6.7108864e+07
                    Index39 = Number45 * 32768 + (Number46 % 4.294967296e+09 - Number46 % 131072) / 131072
                    Index40 = Number46 * 32768 + (Number45 % 4.294967296e+09 - Number45 % 131072) / 131072
                    Index49 = (Number39 % 4.294967296e+09 - Number39 % 4) / 4 + Number40 * 1.073741824e+09 % 4.294967296e+09
                    Index50 = (Number40 % 4.294967296e+09 - Number40 % 4) / 4 + Number39 * 1.073741824e+09 % 4.294967296e+09
                end

                do
                    local Number59 = Bit32Bxor(
                        Number5, Number9 * 2 + (Number10 % 4.294967296e+09 - Number10 % 2.147483648e+09) / 2.147483648e+09
                    )
                    local Number62 = Bit32Bxor(
                        Number6, Number10 * 2 + (Number9 % 4.294967296e+09 - Number9 % 2.147483648e+09) / 2.147483648e+09
                    )
                    local Number63 = Bit32Bxor(Number59, Index11)
                    local Number64 = Bit32Bxor(Number62, Index12)
                    local Number65 = Bit32Bxor(Number59, Index21)
                    local Number66 = Bit32Bxor(Number62, Index22)
                    local Number67 = Bit32Bxor(Number59, Index31)
                    local Number68 = Bit32Bxor(Number62, Index32)
                    local Number69 = Bit32Bxor(Number59, Index41)
                    local Number70 = Bit32Bxor(Number62, Index42)
                    local Number71 = Bit32Bxor(Number59, Index51)
                    local Number72 = Bit32Bxor(Number62, Index52)
                    Index11 = Number69 * 2.097152e+06 % 4.294967296e+09 + (Number70 % 4.294967296e+09 - Number70 % 2048) / 2048
                    Index12 = Number70 * 2.097152e+06 % 4.294967296e+09 + (Number69 % 4.294967296e+09 - Number69 % 2048) / 2048
                    Index21 = Number63 * 2.68435456e+08 % 4.294967296e+09 + (Number64 % 4.294967296e+09 - Number64 % 16) / 16
                    Index22 = Number64 * 2.68435456e+08 % 4.294967296e+09 + (Number63 % 4.294967296e+09 - Number63 % 16) / 16
                    Index31 = Number67 * 3.3554432e+07 % 4.294967296e+09 + (Number68 % 4.294967296e+09 - Number68 % 128) / 128
                    Index32 = Number68 * 3.3554432e+07 % 4.294967296e+09 + (Number67 % 4.294967296e+09 - Number67 % 128) / 128
                    Index41 = (Number71 % 4.294967296e+09 - Number71 % 256) / 256 + Number72 * 1.6777216e+07 % 4.294967296e+09
                    Index42 = (Number72 % 4.294967296e+09 - Number72 % 256) / 256 + Number71 * 1.6777216e+07 % 4.294967296e+09
                    Index51 = (Number65 % 4.294967296e+09 - Number65 % 512) / 512 + Number66 * 8.388608e+06 % 4.294967296e+09
                    Index52 = (Number66 % 4.294967296e+09 - Number66 % 512) / 512 + Number65 * 8.388608e+06 % 4.294967296e+09
                end

                do
                    local Number85 = Bit32Bxor(
                        Number7, Number * 2 + (Number2 % 4.294967296e+09 - Number2 % 2.147483648e+09) / 2.147483648e+09
                    )
                    local Number88 = Bit32Bxor(
                        Number8, Number2 * 2 + (Number % 4.294967296e+09 - Number % 2.147483648e+09) / 2.147483648e+09
                    )
                    local Number89 = Bit32Bxor(Number85, Index13)
                    local Number90 = Bit32Bxor(Number88, Index14)
                    local Number91 = Bit32Bxor(Number85, Index23)
                    local Number92 = Bit32Bxor(Number88, Index24)
                    local Number93 = Bit32Bxor(Number85, Index33)
                    local Number94 = Bit32Bxor(Number88, Index34)
                    local Number95 = Bit32Bxor(Number85, Index43)
                    local Number96 = Bit32Bxor(Number88, Index44)
                    local Number97 = Bit32Bxor(Number85, Index53)
                    local Number98 = Bit32Bxor(Number88, Index54)
                    Index13 = Number97 * 16384 + (Number98 % 4.294967296e+09 - Number98 % 262144) / 262144
                    Index14 = Number98 * 16384 + (Number97 % 4.294967296e+09 - Number97 % 262144) / 262144
                    Index23 = Number91 * 1.048576e+06 % 4.294967296e+09 + (Number92 % 4.294967296e+09 - Number92 % 4096) / 4096
                    Index24 = Number92 * 1.048576e+06 % 4.294967296e+09 + (Number91 % 4.294967296e+09 - Number91 % 4096) / 4096
                    Index33 = Number95 * 256 + (Number96 % 4.294967296e+09 - Number96 % 1.6777216e+07) / 1.6777216e+07
                    Index34 = Number96 * 256 + (Number95 % 4.294967296e+09 - Number95 % 1.6777216e+07) / 1.6777216e+07
                    Index43 = Number89 * 1.34217728e+08 % 4.294967296e+09 + (Number90 % 4.294967296e+09 - Number90 % 32) / 32
                    Index44 = Number90 * 1.34217728e+08 % 4.294967296e+09 + (Number89 % 4.294967296e+09 - Number89 % 32) / 32
                    Index53 = (Number93 % 4.294967296e+09 - Number93 % 3.3554432e+07) / 3.3554432e+07 + Number94 * 128
                    Index54 = (Number94 % 4.294967296e+09 - Number94 % 3.3554432e+07) / 3.3554432e+07 + Number93 * 128
                end

                local Number109 = Bit32Bxor(
                    Number9, Number3 * 2 + (Number4 % 4.294967296e+09 - Number4 % 2.147483648e+09) / 2.147483648e+09
                )
                local Number112 = Bit32Bxor(
                    Number10, Number4 * 2 + (Number3 % 4.294967296e+09 - Number3 % 2.147483648e+09) / 2.147483648e+09
                )

                do
                    local Number113 = Bit32Bxor(Number109, Index15)
                    local Number114 = Bit32Bxor(Number112, Index16)
                    local Number115 = Bit32Bxor(Number109, Index25)
                    local Number116 = Bit32Bxor(Number112, Index26)
                    local Number117 = Bit32Bxor(Number109, Index35)
                    local Number118 = Bit32Bxor(Number112, Index36)
                    local Number119 = Bit32Bxor(Number109, Index45)
                    local Number120 = Bit32Bxor(Number112, Index46)
                    Index15 = Number115 * 8 + (Number116 % 4.294967296e+09 - Number116 % 5.36870912e+08) / 5.36870912e+08
                    Index16 = Number116 * 8 + (Number115 % 4.294967296e+09 - Number115 % 5.36870912e+08) / 5.36870912e+08
                    Index25 = Number119 * 262144 + (Number120 % 4.294967296e+09 - Number120 % 16384) / 16384
                    Index26 = Number120 * 262144 + (Number119 % 4.294967296e+09 - Number119 % 16384) / 16384
                    Index35 = (Number113 % 4.294967296e+09 - Number113 % 2.68435456e+08) / 2.68435456e+08 + Number114 * 16
                    Index36 = (Number114 % 4.294967296e+09 - Number114 % 2.68435456e+08) / 2.68435456e+08 + Number113 * 16
                    Index45 = (Number117 % 4.294967296e+09 - Number117 % 8.388608e+06) / 8.388608e+06 + Number118 * 512
                    Index46 = (Number118 % 4.294967296e+09 - Number118 % 8.388608e+06) / 8.388608e+06 + Number117 * 512
                end

                Index5 = Bit32Bxor(Number109, Index5)
                Index6 = Bit32Bxor(Number112, Index6)
            end

            local Number126 = Bit32Bxor(Index5, (Bit32Band(-1 - Index7, Index9)))
            local Number128 = Bit32Bxor(Index7, (Bit32Band(-1 - Index9, Index11)))
            Index9 = Bit32Bxor(Index9, (Bit32Band(-1 - Index11, Index13)))
            Index11 = Bit32Bxor(Index11, (Bit32Band(-1 - Index13, Index5)))
            Index5, Index7, Index13 = Number126, Number128, Bit32Bxor(Index13, (Bit32Band(-1 - Index5, Index7)))

            local Number133 = Bit32Bxor(Index6, (Bit32Band(-1 - Index8, Index10)))
            local Number135 = Bit32Bxor(Index8, (Bit32Band(-1 - Index10, Index12)))
            Index10 = Bit32Bxor(Index10, (Bit32Band(-1 - Index12, Index14)))
            Index12 = Bit32Bxor(Index12, (Bit32Band(-1 - Index14, Index6)))
            Index6, Index8, Index14 = Number133, Number135, Bit32Bxor(Index14, (Bit32Band(-1 - Index6, Index8)))
            Index15, Index17, Index19, Index21, Index23 = Bit32Bxor(Index21, (Bit32Band(-1 - Index23, Index15))), Bit32Bxor(
                Index23, (Bit32Band(-1 - Index15, Index17))
            ), Bit32Bxor(Index15, (Bit32Band(-1 - Index17, Index19))), Bit32Bxor(Index17, (Bit32Band(-1 - Index19, Index21))), Bit32Bxor(
                Index19, (Bit32Band(-1 - Index21, Index23))
            )
            Index16, Index18, Index20, Index22, Index24 = Bit32Bxor(Index22, (Bit32Band(-1 - Index24, Index16))), Bit32Bxor(
                Index24, (Bit32Band(-1 - Index16, Index18))
            ), Bit32Bxor(Index16, (Bit32Band(-1 - Index18, Index20))), Bit32Bxor(Index18, (Bit32Band(-1 - Index20, Index22))), Bit32Bxor(
                Index20, (Bit32Band(-1 - Index22, Index24))
            )

            local Number158 = Bit32Bxor(Index27, (Bit32Band(-1 - Index29, Index31)))
            local Number160 = Bit32Bxor(Index29, (Bit32Band(-1 - Index31, Index33)))
            local Number162 = Bit32Bxor(Index31, (Bit32Band(-1 - Index33, Index25)))
            Index31 = Bit32Bxor(Index33, (Bit32Band(-1 - Index25, Index27)))
            Index25, Index27, Index29, Index33 = Number158, Number160, Number162, Bit32Bxor(Index25, (Bit32Band(-1 - Index27, Index29)))

            local Number166 = Bit32Bxor(Index28, (Bit32Band(-1 - Index30, Index32)))
            local Number168 = Bit32Bxor(Index30, (Bit32Band(-1 - Index32, Index34)))
            local Number170 = Bit32Bxor(Index32, (Bit32Band(-1 - Index34, Index26)))
            Index32 = Bit32Bxor(Index34, (Bit32Band(-1 - Index26, Index28)))
            Index26, Index28, Index30, Index34 = Number166, Number168, Number170, Bit32Bxor(Index26, (Bit32Band(-1 - Index28, Index30)))
            Index35, Index37, Index39, Index41, Index43 = Bit32Bxor(Index43, (Bit32Band(-1 - Index35, Index37))), Bit32Bxor(
                Index35, (Bit32Band(-1 - Index37, Index39))
            ), Bit32Bxor(Index37, (Bit32Band(-1 - Index39, Index41))), Bit32Bxor(Index39, (Bit32Band(-1 - Index41, Index43))), Bit32Bxor(
                Index41, (Bit32Band(-1 - Index43, Index35))
            )
            Index36, Index38, Index40, Index42, Index44 = Bit32Bxor(Index44, (Bit32Band(-1 - Index36, Index38))), Bit32Bxor(
                Index36, (Bit32Band(-1 - Index38, Index40))
            ), Bit32Bxor(Index38, (Bit32Band(-1 - Index40, Index42))), Bit32Bxor(Index40, (Bit32Band(-1 - Index42, Index44))), Bit32Bxor(
                Index42, (Bit32Band(-1 - Index44, Index36))
            )
            Index45, Index47, Index49, Index51, Index53 = Bit32Bxor(Index49, (Bit32Band(-1 - Index51, Index53))), Bit32Bxor(
                Index51, (Bit32Band(-1 - Index53, Index45))
            ), Bit32Bxor(Index53, (Bit32Band(-1 - Index45, Index47))), Bit32Bxor(Index45, (Bit32Band(-1 - Index47, Index49))), Bit32Bxor(
                Index47, (Bit32Band(-1 - Index49, Index51))
            )
            Index46, Index48, Index50, Index52, Index54 = Bit32Bxor(Index50, (Bit32Band(-1 - Index52, Index54))), Bit32Bxor(
                Index52, (Bit32Band(-1 - Index54, Index46))
            ), Bit32Bxor(Index54, (Bit32Band(-1 - Index46, Index48))), Bit32Bxor(Index46, (Bit32Band(-1 - Index48, Index50))), Bit32Bxor(
                Index48, (Bit32Band(-1 - Index50, Index52))
            )
            Index5 = Bit32Bxor(Index5, Data8[Index55])
            Index6 += Data9[Index55]
        end

        Data[1] = Index5
        Data2[1] = Index6
        Data[2] = Index7
        Data2[2] = Index8
        Data[3] = Index9
        Data2[3] = Index10
        Data[4] = Index11
        Data2[4] = Index12
        Data[5] = Index13
        Data2[5] = Index14
        Data[6] = Index15
        Data2[6] = Index16
        Data[7] = Index17
        Data2[7] = Index18
        Data[8] = Index19
        Data2[8] = Index20
        Data[9] = Index21
        Data2[9] = Index22
        Data[10] = Index23
        Data2[10] = Index24
        Data[11] = Index25
        Data2[11] = Index26
        Data[12] = Index27
        Data2[12] = Index28
        Data[13] = Index29
        Data2[13] = Index30
        Data[14] = Index31
        Data2[14] = Index32
        Data[15] = Index33
        Data2[15] = Index34
        Data[16] = Index35
        Data2[16] = Index36
        Data[17] = Index37
        Data2[17] = Index38
        Data[18] = Index39
        Data2[18] = Index40
        Data[19] = Index41
        Data2[19] = Index42
        Data[20] = Index43
        Data2[20] = Index44
        Data[21] = Index45
        Data2[21] = Index46
        Data[22] = Index47
        Data2[22] = Index48
        Data[23] = Index49
        Data2[23] = Index50
        Data[24] = Index51
        Data2[24] = Index52
        Data[25] = Index53
        Data2[25] = Index54
    end
end

local function Mul(List, List2, Value, Arg4)
    local List3 = table.create(Arg4)
    local Total = 0
    local Total2 = 0
    local Total3 = 1

    for Index = 1, Arg4 do
        local Index2 = Index + 1 - #List2
        local Number = math.max(1, Index2)
        local Count = #List

        for Index4 = Number, math.min(Index, Count) do
            local Value2 = Value * List[Index4]
            Total += Value2 * List2[Index + 1 - Index4]
        end

        local Total4 = Total % 1.6777216e+07
        List3[Index] = math.floor(Total4)
        Total = (Total - Total4) / 1.6777216e+07
        Total2 += Total4 * Total3
        Total3 *= 1.6777216e+07
    end

    return List3, Total2
end

local Data10 = Data
local Data11 = Data2
local Data12 = { [224] = {}, [256] = Data }
local Data13 = { [384] = {}, [512] = Data2 }
local Data14 = { [384] = {}, [512] = Data }
local Total = 0
local Total2 = 4

repeat
    local Data15 = { 4, 1, 2, -2, 2 }
    Total2 += Data15[Total2 % 6]

    local Total3 = 1

    repeat
        Total3 += Data15[Total3 % 6]

        local Total4 = Total3 * Total3
        local Total5 = Total3 % 6
        local Value = -2
        local Value2 = 2

        if Total2 < Total4 then
            local Total6 = Total2 ^ 0.3333333333333333
            local Total7 = Total6 * 1.099511627776e+12
            local Number = math.floor(Total7)
            Value2 = table.create(1, Number)

            local Data16 = { 1 }
            Value = Mul(Value2, Data16, 1, 2)
            Total5 = Value
            Value, Value2 = Mul, Total5

            local Value, Value2 = Value(Value2, Mul(Total5, Total5, 1, 4), -1, 4)
            local Index = Total5[2] % 65536 * 65536
            local Index2 = Total5[1] / 256
            local Index3 = Index + math.floor(Index2)
            local Index4 = Total5[1] % 256 * 1.6777216e+07
            local Value3 = Value2 * 4.625929269271485e-18 * Total6 / Total2
            local Index5 = Index4 + math.floor(Value3)
            local Value4 = Value2 * 4.625929269271485e-18 * Total6

            if Total < 16 then
                local Number2 = math.sqrt(Total2)
                local Total9 = Number2 * 1.099511627776e+12
                Value4 = math.floor(Total9)
                Total5 = Mul(table.create(1, Value4), Data16, 1, 2)
                Value, Value2 = Mul(Total5, Total5, -1, 2)

                local Value5 = Total5[2] % 65536 * 65536
                Value4 = Total5[1] / 256

                local Value6 = Value5 + math.floor(Value4)
                local Value7 = Total5[1] % 256 * 1.6777216e+07
                local Value8 = Value2 * 7.62939453125e-06 / Number2
                local Value9 = Value7 + math.floor(Value8)
                local Value10 = Total % 8 + 1
                Data12[224][Value10] = Value9
                Value4 = Value9 + Value6 * 0
                Data10[Value10] = Value6
                Data11[Value10] = Value4
                Value4 = 7

                if 7 < Value10 then
                    Data10 = Data14[384]
                    Value4 = 384
                    Data11 = Data13[384]
                end
            end

            Total += 1

            local Index6 = Index5 % 4.294967296e+09 + Index3 * 0
            Data4[Total] = Index3
            Data5[Total] = Index6
            break
        end
    until Total2 % Total3 == 0
until Total > 79

for Index7 = 224, 256, 32 do
    local Items = {}
    local Items2 = {}

    for Index8 = 1, 8 do
        Items[Index8] = Bit32Bxor(Data2[Index8], 2.779096485e+09) % 4.294967296e+09
        Items2[Index8] = Bit32Bxor(Data[Index8], 2.779096485e+09) % 4.294967296e+09
    end

    Sha512Feed128(Items, Items2, "SHA-512/" .. tostring(Index7) .. "€" .. string.rep("\x00", 115) .. "X", 0, 128)
    Data13[Index7] = Items
    Data14[Index7] = Items2
end

for Index12 = 1, 64 do
    local Number3 = math.sin(Index12)
    local Number4 = math.abs(Number3) * 65536
    local Total2, Result2 = math.modf(Number4)
    local Total10 = Total2 * 65536
    local Result3 = Result2 * 65536
    Data6[Index12] = Total10 + math.floor(Result3)
end

local Value11 = 29
local function NextBit()
    local Value12 = Value11 % 2
    local Value13 = (Value11 - Value12) / 2
    Value11 = Bit32Bxor(Value13, Value12 * 142)

    return Value12
end

for Index14 = 1, 24 do
    local Total11 = 0
    local Total12 = nil

    for Index15 = 1, 6 do
        Total12 = Total12 and Total12 * Total12 * 2 or 1

        local Value12 = Value11 % 2
        local Value13 = (Value11 - Value12) / 2
        Value11 = Bit32Bxor(Value13, Value12 * 142)
        Total11 += Value12 * Total12
    end

    local Value15 = Value11 % 2
    local Value16 = (Value11 - Value15) / 2
    Value11 = Bit32Bxor(Value16, Value15 * 142)

    local Value18 = Value15 * Total12
    local Total13 = Total11 + Value18 * 0
    Data9[Index14] = Value18
    Data8[Index14] = Total13
end

local function Sha256ext(Arg1, Arg2)
    local Arg3 = Data12[Arg1]
    local List = table.create(8)
    local Index = Arg3[1]
    local Index2 = Arg3[2]
    local Index3 = Arg3[3]
    local Index4 = Arg3[4]
    local Index5 = Arg3[5]
    local Index6 = Arg3[6]
    local Index7 = Arg3[7]
    local Index8 = Arg3[8]
    List[1] = Index
    List[2] = Index2
    List[3] = Index3
    List[4] = Index4
    List[5] = Index5
    List[6] = Index6
    List[7] = Index7
    List[8] = Index8

    local Text = ""
    local Value = 0
    local function Partial(List2)
        if List2 then
            local Count = #List2

            if Text then
                Value = Value + Count

                local Count2 = #Text
                local Value2 = 0

                if Text ~= "" and Count2 + Count >= 64 then
                    Value2 = 64 - Count2

                    local List3 = List
                    local Text2 = Text

                    Sha256Feed64(List3, Text2 .. string.sub(List2, 1, Value2), 0, 64)
                    Text = ""
                end

                local Count3 = Count - Value2
                local Count4 = Count3 % 64

                Sha256Feed64(List, List2, Value2, Count3 - Count4)

                local Text4 = Text
                local Count5 = Count + 1 - Count4
                Text = Text4 .. string.sub(List2, Count5)

                return Partial
            end

            error("Adding more chunks is not allowed after receiving the result", 2)
        else
            if Text then
                local List6 = table.create(10)
                List6[1] = Text
                List6[2] = "€"
                List6[3] = string.rep("\x00", (-9 - Value) % 64 + 1)
                Text = nil
                Value = Value * 1.1102230246251565e-16

                for Index = 4, 10 do
                    Value = Value % 1 * 256

                    local Value4 = Value
                    local Number = math.floor(Value4)
                    List6[Index] = string.char(Number)
                end

                local Text5 = table.concat(List6)

                Sha256Feed64(List, Text5, 0, #Text5)

                local Arg2 = Arg1 / 32

                for Index2 = 1, Arg2 do
                    List[Index2] = string.format("%08x", List[Index2] % 4.294967296e+09)
                end

                List = table.concat(List, "", 1, Arg2)
            end

            return List
        end
    end

    if Arg2 then
        Index, Index2 = Partial, Arg2
        return Index(Index2)()
    end

    return Partial
end

local function Sha512ext(Arg1, Arg2)
    local TablePack = table.pack
    local Arg3 = Data13[Arg1]
    local Values = TablePack(table.unpack(Arg3))
    local TablePack2 = table.pack
    local Arg4 = Data14[Arg1]
    local Values2 = TablePack2(table.unpack(Arg4))
    local Text = ""
    local Value = 0
    local function Partial(List)
        if List then
            local Count = #List

            if Text then
                Value = Value + Count

                local Value2 = 0

                if Text ~= "" and #Text + Count >= 128 then
                    Value2 = 128 - #Text

                    local Values3 = Values
                    local Values4 = Values2
                    local Text2 = Text

                    Sha512Feed128(Values3, Values4, Text2 .. string.sub(List, 1, Value2), 0, 128)
                    Text = ""
                end

                local Count2 = Count - Value2
                local Count3 = Count2 % 128

                Sha512Feed128(Values, Values2, List, Value2, Count2 - Count3)

                local Text4 = Text
                local Count4 = Count + 1 - Count3
                Text = Text4 .. string.sub(List, Count4)

                return Partial
            end

            error("Adding more chunks is not allowed after receiving the result", 2)
        else
            if Text then
                local List4 = table.create(3)
                List4[1] = Text
                List4[2] = "€"
                List4[3] = string.rep("\x00", (-17 - Value) % 128 + 9)
                Text = nil
                Value = Value * 1.1102230246251565e-16

                for Index = 4, 10 do
                    Value = Value % 1 * 256

                    local Value4 = Value
                    local Number = math.floor(Value4)
                    List4[Index] = string.char(Number)
                end

                local Text5 = table.concat(List4)

                Sha512Feed128(Values, Values2, Text5, 0, #Text5)

                local Arg2 = Arg1 / 64
                local Number2 = math.ceil(Arg2)

                for Index2 = 1, Number2 do
                    Values[Index2] = string.format("%08x", Values2[Index2] % 4.294967296e+09) .. string.format(
                        "%08x", Values[Index2] % 4.294967296e+09
                    )
                end

                Values2 = nil

                local Text6 = table.concat(Values, "", 1, Number2)
                local Arg3 = Arg1 / 4
                Values = string.sub(Text6, 1, Arg3)
            end

            return Values
        end
    end

    if Arg2 then
        return Partial(Arg2)()
    end

    return Partial
end

local Data17 = { 1.732584193e+09, 4.023233417e+09, 2.562383102e+09, 2.71733878e+08, 3.28537752e+09 }
local function Md5(Arg1)
    local List = table.create(4)
    local Index = Data17[1]
    local Index2 = Data17[2]
    local Index3 = Data17[3]
    local Index4 = Data17[4]
    List[1] = Index
    List[2] = Index2
    List[3] = Index3
    List[4] = Index4

    local Text = ""
    local Value = 0
    local function Partial(List2)
        if List2 then
            local Count = #List2

            if Text then
                Value = Value + Count

                local Value2 = 0

                if Text ~= "" and #Text + Count >= 64 then
                    Value2 = 64 - #Text

                    local List3 = List
                    local Text2 = Text

                    Md5Feed64(List3, Text2 .. string.sub(List2, 1, Value2), 0, 64)
                    Text = ""
                end

                local Count2 = Count - Value2
                local Count3 = Count2 % 64

                Md5Feed64(List, List2, Value2, Count2 - Count3)

                local Text4 = Text
                local Count4 = Count + 1 - Count3
                Text = Text4 .. string.sub(List2, Count4)

                return Partial
            end

            error("Adding more chunks is not allowed after receiving the result", 2)
        else
            if Text then
                local List6 = table.create(3)
                List6[1] = Text
                List6[2] = "€"
                List6[3] = string.rep("\x00", (-9 - Value) % 64)
                Text = nil
                Value = Value * 8

                for Index = 4, 11 do
                    local Value4 = Value % 256
                    List6[Index] = string.char(Value4)
                    Value = (Value - Value4) / 256
                end

                local Text5 = table.concat(List6)

                Md5Feed64(List, Text5, 0, #Text5)
                for Index2 = 1, 4 do
                    List[Index2] = string.format("%08x", List[Index2] % 4.294967296e+09)
                end

                local StringGsub = string.gsub
                local Text6 = table.concat(List)
                List = StringGsub(Text6, "(..)(..)(..)(..)", "%4%3%2%1")
            end

            return List
        end
    end

    if Arg1 then
        Index2, Index3 = Partial, Arg1
        return Index2(Index3)()
    end

    return Partial
end

local function Sha1(Arg1)
    local Values = table.pack(table.unpack(Data17))
    local Text = ""
    local Value = 0
    local function Partial(List)
        if List then
            local Count = #List

            if Text then
                Value = Value + Count

                local Value2 = 0

                if Text ~= "" and #Text + Count >= 64 then
                    Value2 = 64 - #Text

                    local Values2 = Values
                    local Text2 = Text

                    Sha1Feed64(Values2, Text2 .. string.sub(List, 1, Value2), 0, 64)
                    Text = ""
                end

                local Count2 = Count - Value2
                local Count3 = Count2 % 64

                Sha1Feed64(Values, List, Value2, Count2 - Count3)

                local Text4 = Text
                local Count4 = Count + 1 - Count3
                Text = Text4 .. string.sub(List, Count4)

                return Partial
            end

            error("Adding more chunks is not allowed after receiving the result", 2)
        else
            if Text then
                local List4 = table.create(10)
                List4[1] = Text
                List4[2] = "€"
                List4[3] = string.rep("\x00", (-9 - Value) % 64 + 1)
                Text = nil
                Value = Value * 1.1102230246251565e-16

                for Index = 4, 10 do
                    Value = Value % 1 * 256

                    local Value4 = Value
                    local Number = math.floor(Value4)
                    List4[Index] = string.char(Number)
                end

                local Text5 = table.concat(List4)

                Sha1Feed64(Values, Text5, 0, #Text5)
                for Index2 = 1, 5 do
                    Values[Index2] = string.format("%08x", Values[Index2] % 4.294967296e+09)
                end

                Values = table.concat(Values)
            end

            return Values
        end
    end

    if Arg1 then
        return Partial(Arg1)()
    end

    return Partial
end

local function Keccak(Arg1, Arg2, Arg3, Arg4)
    if type(Arg2) ~= "number" then
        error("Argument 'digest_size_in_bytes' must be a number", 2)
    end

    local List = table.create(25, 0)
    local List2 = table.create(25, 0)
    local Text = ""
    local Value = nil
    local function Partial(List3)
        if List3 then
            local Count = #List3

            if Text then
                local Value2 = 0

                if Text ~= "" and Arg1 <= #Text + Count then
                    Value2 = Arg1 - #Text

                    local Text2 = Text

                    KeccakFeed(List, List2, Text2 .. string.sub(List3, 1, Value2), 0, Arg1, Arg1)
                    Text = ""
                end

                local Count2 = Count - Value2
                local Count3 = Count2 % Arg1

                KeccakFeed(List, List2, List3, Value2, Count2 - Count3, Arg1)

                local Text4 = Text
                local Count5 = Count + 1 - Count3
                Text = Text4 .. string.sub(List3, Count5)

                return Partial
            end

            error("Adding more chunks is not allowed after receiving the result", 2)
        else
            if Text then
                local Value5 = if Arg3 then 31 else 6
                local Text5 = Text
                Text = Text5 .. (#Text + 1 == Arg1 and string.char(Value5 + 128) or string.char(Value5) .. string.rep(
                    "\x00", (-2 - #Text) % Arg1
                ) .. "€")

                local Text6 = Text
                local Count6 = #Text

                KeccakFeed(List, List2, Text6, 0, Count6, Arg1)
                Text = nil

                local Arg4 = Arg1 / 8
                local Number = math.floor(Arg4)
                local Value6 = 0
                local Data = {}
                local function GetNextQwordsOfDigest(Arg1)
                    local Result = Value6
                    local Result2 = Number

                    if Result2 <= Result then
                        Result2 = List

                        KeccakFeed(Result2, List2, "\x00\x00\x00\x00\x00\x00\x00\x00", 0, 8, 8)
                        Result = 0
                        Value6 = 0
                    end

                    local Number2 = Number - Value6
                    local Number3 = math.min(Arg1, Number2)
                    Arg1 = math.floor(Number3)

                    for Index = 1, Arg1 do
                        local Text = string.format("%08x", List2[Value6 + Index] % 4.294967296e+09)
                        Data[Index] = Text .. string.format("%08x", List[Value6 + Index] % 4.294967296e+09)
                    end

                    Value6 = Value6 + Arg1
                    return string.gsub(table.concat(Data, "", 1, Arg1), "(..)(..)(..)(..)(..)(..)(..)(..)", "%8%7%6%5%4%3%2%1"), Arg1 * 8
                end

                local Value7 = 0
                local Text7 = ""
                local Data2 = {}
                local function GetNextPartOfDigest(Arg1)
                    Arg1 = Arg1 or 1

                    local Result = Value7

                    if Arg1 <= Result then
                        Value7 = Value7 - Arg1

                        local Arg2 = Arg1 * 2
                        local Text8 = Text7
                        local Text = string.sub(Text8, 1, Arg2)
                        local Text9 = Text7
                        local Arg4 = Arg2 + 1
                        Text7 = string.sub(Text9, Arg4)

                        return Text
                    end

                    local Value = 0

                    if Value7 > 0 then
                        Value = 1
                        Data2[1] = Text7
                        Arg1 -= Value7
                    end

                    while Arg1 >= 8 do
                        local NextQwordsOfDigest, Result2 = GetNextQwordsOfDigest(Arg1 / 8)
                        Value += 1
                        Data2[Value] = NextQwordsOfDigest
                        Arg1 -= Result2
                    end

                    if Arg1 > 0 then
                        local NextQwordsOfDigest2, Result3 = GetNextQwordsOfDigest(1)
                        Text7 = NextQwordsOfDigest2
                        Value7 = Result3
                        Value += 1
                        Data2[Value] = GetNextPartOfDigest(Arg1)
                    else
                        Text7 = ""
                        Value7 = 0
                    end

                    return table.concat(Data2, "", 1, Value)
                end

                Value = if Arg2 < 0 then GetNextPartOfDigest else (GetNextPartOfDigest(Arg2))
            end

            return Value
        end
    end

    if Arg4 then
        return Partial(Arg4)()
    end

    return Partial
end

local function HexToBinFunction(Arg1)
    local Number = tonumber(Arg1, 16)
    return (string.char(Number))
end

local function Hex2bin(Arg1)
    return (string.gsub(Arg1, "%x%x", HexToBinFunction))
end

local Items5 = {
    ["+"] = 62,
    ["-"] = 62,
    [62] = "+",
    ["/"] = 63,
    _ = 63,
    [63] = "/",
    ["="] = -1,
    ["."] = -1,
    [-1] = "=",
}
local Total14 = 0

for Key, Value19 in Ipairs({ "AZ", "az", "09" }) do
    for Index16 = string.byte(Value19), string.byte(Value19, 2) do
        local Text3 = string.char(Index16)
        Items5[Text3] = Total14
        Items5[Total14] = Text3
        Total14 += 1
    end
end

local function Bin2base64(List)
    local V11, V12, V, V4, V10, V13, V14, V3, V5, V16, V15, V17
    local V6, V7, V8, V2, V9, V18
    V4 = #List / 3
    V = math.ceil(V4)
    V12 = table.create(V)
    V11 = 0
    V = #List
    V = tonumber(V)
    V4 = tonumber(3)
    V10 = tonumber(1)

    if (if V4 > 0 then V10 <= V else V <= V10) then
        while true do
            V15 = V10 + 2
            V16 = V10
            V14 = string.sub(List, V16, V15) .. "\x00"
            V3 = 1
            V5 = -1
            V13 = string.byte
            V13, V14, V3, V5 = V13(V14, 1, -1)
            V11 = V11 + 1
            V7 = V13 / 4
            V15 = Items5[math.floor(V7)]
            V6 = Items5
            V8 = V13 % 4 * 16
            V9 = V14 / 16
            V2 = math.floor(V9)
            V7 = V8 + V2
            V17 = V6[V7]
            V7 = Items5

            if not V3 then
                V8 = -1
            else
                V2 = V14 % 16 * 4
                V18 = V3 / 64
                V9 = math.floor(V18)
                V8 = V2 + V9

                if not V8 then
                    V8 = -1
                end
            end

            V6 = V7[V8]
            V8 = Items5

            if not V5 then
                V2 = -1
            else
                V2 = V3 % 64

                if not V2 then
                    V2 = -1
                end
            end

            V7 = V8[V2]
            V15 = V15 .. V17 .. V6 .. V7
            V16 = V15
            V12[V11] = V16
            V10 = V10 + V4

            if (if V4 > 0 then V10 <= V else V <= V10) then
                continue
            else
                break
            end
        end
    end

    V = table.concat
    V4 = V12

    return V(V4)
end

local function Base642bin(Arg1)
    local StringGmatch = string.gmatch
    local Text = string.gsub(Arg1, "%s+", "")
    local Items = {}
    local Total = 3

    for Key, Value in StringGmatch(Text, "()(.)") do
        local Value2 = Items5[Value]

        if Value2 < 0 then
            Total -= 1
            Value2 = 0
        end

        local Key2 = Key % 4

        if Key2 > 0 then
            Items[-Key2] = Value2
        else
            local Value4 = Items[-1] * 4
            local Value5 = Items[-2] / 16
            local Value6 = Value4 + math.floor(Value5)
            local Value7 = Items[-2] % 16 * 16
            local Value8 = Items[-3] / 4
            local Value9 = Value7 + math.floor(Value8)
            local Value10 = Items[-3] % 4 * 64 + Value2
            local Count = #Items + 1
            local Text2 = string.char(Value6, Value9, Value10)
            Items[Count] = string.sub(Text2, 1, Total)
        end
    end

    return table.concat(Items)
end

local Items6 = {}

for Index18 = 0, 255 do
    Items6[string.format("%02x", Index18)] = string.char(Index18)
end

local Value22 = nil
local function Hmac(Arg1, List, Arg3, Arg4)
    local Arg2 = Value22[Arg1]

    if not Arg2 then
        error("Unknown hash function", 2)
    end

    local Count = #List

    if Arg2 < Count then
        local StringGsub = string.gsub
        local Arg = Arg1(List)
        List = StringGsub(Arg, "%x%x", HexToBinFunction)
        Count = #List
    end

    local Arg5 = Arg1()
    local Text = string.gsub(
        List, ".",
        function(Arg1)
            local Number = Bit32Bxor(string.byte(Arg1), 54)
            return (string.char(Number))
        end
    )
    local Arg6 = Arg5(Text .. string.rep("6", Arg2 - Count))
    local Value = nil
    local function Partial(Arg3)
        if not Arg3 then
            local Result = Value

            if not Result then
                local Text = string.gsub(
                    List, ".",
                    function(Arg1)
                        local Number = Bit32Bxor(string.byte(Arg1), 92)
                        return (string.char(Number))
                    end
                )
                local StringRep2 = string.rep("\\", Arg2 - Count)
                Result = Arg1(Text .. StringRep2 .. string.gsub(Arg6(), "%x%x", HexToBinFunction))
            end

            Value = Result
            return Value
        end

        if Value then
            error("Adding more chunks is not allowed after receiving the result", 2)
        else
            Arg6(Arg3)
            return Partial
        end
    end

    if Arg3 then
        local Partial2 = Partial(Arg3)()
        return Arg4 and string.gsub(Partial2, "%x%x", Items6) or Partial2
    end

    return Partial
end

local function Sha224(Arg1)
    return Sha256ext(224, Arg1)
end

local Data18 = { md5 = Md5, sha1 = Sha1, sha224 = Sha224 }

function Data18.sha256(Arg1)
    return Sha256ext(256, Arg1)
end

function Data18.sha512_224(Arg1)
    return Sha512ext(224, Arg1)
end

function Data18.sha512_256(Arg1)
    return Sha512ext(256, Arg1)
end

function Data18.sha384(Arg1)
    return Sha512ext(384, Arg1)
end

function Data18.sha512(Arg1)
    return Sha512ext(512, Arg1)
end

function Data18.sha3_224(Arg1)
    return Keccak(144, 28, false, Arg1)
end

function Data18.sha3_256(Arg1)
    return Keccak(136, 32, false, Arg1)
end

function Data18.sha3_384(Arg1)
    return Keccak(104, 48, false, Arg1)
end

function Data18.sha3_512(Arg1)
    return Keccak(72, 64, false, Arg1)
end

function Data18.shake128(Arg1, Arg2)
    return Keccak(168, Arg2, true, Arg1)
end

function Data18.shake256(Arg1, Arg2)
    return Keccak(136, Arg2, true, Arg1)
end

Data18.hmac = Hmac
Data18.hex_to_bin = Hex2bin
Data18.base64_to_bin = Base642bin
Data18.bin_to_base64 = Bin2base64
Data18.base64_encode = Base64.Encode
Data18.base64_decode = Base64.Decode

local Md6 = Data18.md5
Value22 = {
    [Md6] = 64,
    [Data18.sha1] = 64,
    [Data18.sha224] = 64,
    [Data18.sha256] = 64,
    [Data18.sha512_224] = 128,
    [Data18.sha512_256] = 128,
    [Data18.sha384] = 128,
    [Data18.sha512] = 128,
    [Data18.sha3_224] = 144,
    [Data18.sha3_256] = 136,
    [Data18.sha3_384] = 104,
    [Data18.sha3_512] = 72,
}

return Data18
