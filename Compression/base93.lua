local TableConcat = table.concat
local StringByte = string.byte
local StringChar = string.char
local Items = {}

for Index = 0, 255 do
    Items[Index] = 255
end

local Data = {
    [0] = "A",
    [1] = "B",
    [2] = "C",
    [3] = "D",
    [4] = "E",
    [5] = "F",
    [6] = "G",
    [7] = "H",
    [8] = "I",
    [9] = "J",
    [10] = "K",
    [11] = "L",
    [12] = "M",
    [13] = "N",
    [14] = "O",
    [15] = "P",
    [16] = "Q",
    [17] = "R",
    [18] = "S",
    [19] = "T",
    [20] = "U",
    [21] = "V",
    [22] = "W",
    [23] = "X",
    [24] = "Y",
    [25] = "Z",
    [26] = "a",
    [27] = "b",
    [28] = "c",
    [29] = "d",
    [30] = "e",
    [31] = "f",
    [32] = "g",
    [33] = "h",
    [34] = "i",
    [35] = "j",
    [36] = "k",
    [37] = "l",
    [38] = "m",
    [39] = "n",
    [40] = "o",
    [41] = "p",
    [42] = "q",
    [43] = "r",
    [44] = "s",
    [45] = "t",
    [46] = "u",
    [47] = "v",
    [48] = "w",
    [49] = "x",
    [50] = "y",
    [51] = "z",
    [52] = "0",
    [53] = "1",
    [54] = "2",
    [55] = "3",
    [56] = "4",
    [57] = "5",
    [58] = "6",
    [59] = "7",
    [60] = "8",
    [61] = "9",
    [62] = "!",
    [63] = "#",
    [64] = "$",
    [65] = "%",
    [66] = "&",
    [67] = "'",
    [68] = "(",
    [69] = ")",
    [70] = "*",
    [71] = "+",
    [72] = ",",
    [73] = "-",
    [74] = ".",
    [75] = "/",
    [76] = ":",
    [77] = ";",
    [78] = "<",
    [79] = "=",
    [80] = ">",
    [81] = "?",
    [82] = "@",
    [83] = "[",
    [84] = "]",
    [85] = "^",
    [86] = "_",
    [87] = "`",
    [88] = "{",
    [89] = "|",
    [90] = "}",
    [91] = "~",
    [92] = " ",
}

for Index2 = 0, #Data do
    Items[StringByte(Data[Index2])] = Index2
end

local Items2 = {}

for Index4 = 0, 30 do
    Items2[Index4] = 2 ^ Index4
end

local Items3 = {}

for Index5 = 0, 255 do
    Items3[Index5] = StringChar(Index5)
end

local function Encode(List)
    local Total = 0
    local Total2 = 0
    local Items = {}
    local Total3 = 1

    for Index = 1, #List do
        local Byte = StringByte(List, Index)
        Total += Byte * Items2[Total2]
        Total2 += 8

        while Total2 > 13 do
            local Total4 = Total % 8192

            if Total4 > 456 then
                Total //= 8192
                Total2 -= 13
            else
                Total4 = Total % 16384
                Total //= 16384
                Total2 -= 14
            end

            Items[Total3] = Data[Total4 % 93]
            Total3 += 1
            Items[Total3] = Data[Total4 // 93]
            Total3 += 1
        end
    end

    if Total2 > 0 then
        Items[Total3] = Data[Total % 93]

        if Total2 > 7 or Total > 92 then
            Items[Total3 + 1] = Data[Total // 93]
        end
    end

    return TableConcat(Items)
end

local Data2 = { encode = Encode }

function Data2.decode(List)
    local Count = #List
    local Count2 = Count // 2 * 2
    local Total = 0
    local Total2 = 0
    local Items4 = {}
    local Total3 = 1

    for Index = 1, Count2, 2 do
        local Byte, Result2 = StringByte(List, Index, Index + 1)
        local Byte2 = Items[Byte]
        local Result3 = Items[Result2]

        if Byte2 == 255 or Result3 == 255 then
            error("malformed base93 data stream")
        end

        local Byte3 = Byte2 + Result3 * 93
        Total += Byte3 * Items2[Total2]

        local Byte4 = Byte3 % 8192
        Total2 += if Byte4 > 456 then 13 else 14

        while Total2 > 7 do
            Items4[Total3] = Items3[Total % 256]
            Total3 += 1
            Total //= 256
            Total2 -= 8
        end
    end

    if Count2 < Count then
        local Byte5 = Items[StringByte(List, Count)]

        if Byte5 == 255 then
            error("malformed base93 data stream")
        end

        Items4[Total3] = Items3[Total + Byte5 * Items2[Total2]]
    end

    return TableConcat(Items4)
end

return Data2
