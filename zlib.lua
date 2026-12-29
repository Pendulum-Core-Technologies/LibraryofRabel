local Data = {}
local function Compress(Arg1, Arg2)
    return Data:CompressDeflate(Arg1, Arg2)
end

local Data2 = { Deflate = {}, Zlib = {}, Library = Data }
Data2.Deflate.Compress = Compress

do
    local function Decompress(Arg1)
        return Data:DecompressDeflate(Arg1)
    end

    Data2.Deflate.Decompress = Decompress
    local function Compress2(Arg1, Arg2)
        return Data:CompressZlib(Arg1, Arg2)
    end

    Data2.Zlib.Compress = Compress2
    local function Decompress2(Arg1)
        return Data:DecompressZlib(Arg1)
    end

    Data2.Zlib.Decompress = Decompress2
    Data = {}
    Data._VERSION = "1.0.2-release"
    Data._MAJOR = "LibDeflate"
    Data._MINOR = 3
    Data._COPYRIGHT = "LibDeflate 1.0.2-release Copyright (C) 2018-2020 Haoqian He. Licensed under the zlib License"

    local Assert = assert
    local Error = error
    local Pairs = pairs
    local StringByte = string.byte
    local StringChar = string.char
    local StringFind = string.find
    local StringGsub = string.gsub
    local StringSub = string.sub
    local TableConcat = table.concat
    local TableSort = table.sort
    local Tostring = tostring
    local Type = type
    local Items = {}

    for Index = 0, 255 do
        Items[Index] = StringChar(Index)
    end

    local Items2 = {}
    local Total = 1

    for Index2 = 0, 32 do
        Items2[Index2] = Total
        Total *= 2
    end

    local Items3 = {}

    for Index3 = 1, 9 do
        Items3[Index3] = {}

        for Index4 = 0, Items2[Index3 + 1] - 1 do
            local Index5 = Index4
            local Total2 = 0

            for Index6 = 1, Index3 do
                Total2 = Total2 - Total2 % 2 + (if Total2 % 2 == 1 or Index5 % 2 == 1 then 1 else 0)
                Index5 = (Index5 - Index5 % 2) / 2
                Total2 *= 2
            end

            Items3[Index3][Index4] = (Total2 - Total2 % 2) / 2
        end
    end

    local Items4 = {}
    local Items5 = {}
    local Items6 = {}
    local Total4 = 18
    local Total5 = 16
    local Total6 = 265
    local Total7 = 1

    for Index8 = 3, 258 do
        if Index8 <= 10 then
            Items4[Index8] = Index8 + 254
            Items6[Index8] = 0
        elseif Index8 == 258 then
            Items4[258] = 285
            Items6[258] = 0
        else
            if Total4 < Index8 then
                Total4 += Total5
                Total5 *= 2
                Total6 += 4
                Total7 += 1
            end

            local Result3 = Index8 - Total4 - 1 + Total5 / 2
            Items4[Index8] = (Result3 - Result3 % (Total5 / 8)) / (Total5 / 8) + Total6
            Items6[Index8] = Total7
            Items5[Index8] = Result3 % (Total5 / 8)
        end
    end

    local Items7 = { [1] = 0, [2] = 1 }
    local Items8 = {}
    local Items9 = { [1] = 0, [2] = 0 }
    local Total8 = 3
    local Total9 = 4
    local Total10 = 2
    local Total11 = 0

    for Index9 = 3, 256 do
        if Total9 < Index9 then
            Total8 *= 2
            Total9 *= 2
            Total10 += 2
            Total11 += 1
        end

        Items7[Index9] = Index9 <= Total8 and Total10 or Total10 + 1
        Items9[Index9] = if Total11 < 0 then 0 else Total11

        if Total9 >= 8 then
            Items8[Index9] = (Index9 - Total9 / 2 - 1) % (Total9 / 4)
        end
    end

    function Data.Adler32(Arg1, List)
        if Type(List) ~= "string" then
            Error(("Usage: LibDeflate:Adler32(str): 'str' - string expected got '%s'."):format((Type(List))), 2)
        end

        local Count = #List
        local Total = 1
        local Total2 = 1
        local Total3 = 0

        while Total <= Count - 15 do
            local Byte, Result2, Result3, Result4, Result5, Result6, Result7, Result8, Result9, Result10, Result11, Result12, Result13, Result14, Result15, Result16 = StringByte(
                List, Total, Total + 15
            )
            Total3 = (Total3 + Total2 * 16 + Byte * 16 + 15 * Result2 + 14 * Result3 + 13 * Result4 + 12 * Result5 + 11 * Result6 + 10 * Result7 + 9 * Result8 + 8 * Result9 + 7 * Result10 + 6 * Result11 + 5 * Result12 + 4 * Result13 + 3 * Result14 + 2 * Result15 + Result16) % 65521
            Total2 = (Total2 + Byte + Result2 + Result3 + Result4 + Result5 + Result6 + Result7 + Result8 + Result9 + Result10 + Result11 + Result12 + Result13 + Result14 + Result15 + Result16) % 65521
            Total += 16
        end

        while Total <= Count do
            Total2 = (Total2 + StringByte(List, Total, Total)) % 65521
            Total3 = (Total3 + Total2) % 65521
            Total += 1
        end

        return (Total3 * 65536 + Total2) % 4.294967296e+09
    end

    local function IsEqualAdler32(Value, Value2)
        return Value % 4.294967296e+09 == Value2 % 4.294967296e+09
    end

    function Data:CreateDictionary(List, Value, Value2)
        local TypeName = Type(List)

        if TypeName ~= "string" then
            TypeName = Error

            TypeName(
                ("Usage: LibDeflate:CreateDictionary(str, strlen, adler32): 'str' - string expected got '%s'."):format((Type(List))), 2
            )
        end

        local TypeName3 = Type(Value)

        if TypeName3 ~= "number" then
            TypeName3 = Error

            TypeName3(
                ("Usage: LibDeflate:CreateDictionary(str, strlen, adler32): 'strlen' - number expected got '%s'."):format((Type(Value))), 2
            )
        end

        if Type(Value2) ~= "number" then
            Error(
                ("Usage: LibDeflate:CreateDictionary(str, strlen, adler32): 'adler32' - number expected got '%s'."):format((Type(Value2))),
                2
            )
        end

        if Value ~= #List then
            Error(
                ("Usage: LibDeflate:CreateDictionary(str, strlen, adler32): 'strlen' does not match the actual length of 'str'. 'strlen': %u, '#str': %u . Please check if 'str' is modified unintentionally."):format(
                    Value, #List
                )
            )
        end

        if Value == 0 then
            Error("Usage: LibDeflate:CreateDictionary(str, strlen, adler32): 'str' - Empty string is not allowed.", 2)
        end

        if Value > 32768 then
            Error(
                ("Usage: LibDeflate:CreateDictionary(str, strlen, adler32): 'str' - string longer than 32768 bytes is not allowed. Got %d bytes."):format(
                    Value
                ), 2
            )
        end

        local Adler = _:Adler32(List)
        local Value5 = Value2 % 4.294967296e+09
        local Adler2 = Adler % 4.294967296e+09

        if Value5 ~= Adler % 4.294967296e+09 then
            Error(
                ("Usage: LibDeflate:CreateDictionary(str, strlen, adler32): 'adler32' does not match the actual adler32 of 'str'. 'adler32': %u, 'Adler32(str)': %u . Please check if 'str' is modified unintentionally."):format(
                    Value2, Adler
                )
            )
        end

        local Data = { adler32 = Value2, hash_tables = {}, string_table = {}, strlen = Value }
        local StringTable = Data.string_table
        local HashTables = Data.hash_tables
        StringTable[1] = StringByte(List, 1, 1)
        StringTable[2] = StringByte(List, 2, 2)

        if Value >= 3 then
            local Index = StringTable[1] * 256 + StringTable[2]
            local Total = 1

            while Total <= Value - 2 - 3 do
                local Byte, Result2, Result3, Result4 = StringByte(List, Total + 2, Total + 5)
                StringTable[Total + 2] = Byte
                StringTable[Total + 3] = Result2
                StringTable[Total + 4] = Result3
                StringTable[Total + 5] = Result4
                Index = (Index * 256 + Byte) % 1.6777216e+07

                local Index2 = HashTables[Index]

                if not Index2 then
                    Index2 = {}
                    HashTables[Index] = Index2
                end

                Index2[#Index2 + 1] = Total - Value
                Total += 1
                Index = (Index * 256 + Result2) % 1.6777216e+07

                local Index3 = HashTables[Index]

                if not Index3 then
                    Index3 = {}
                    HashTables[Index] = Index3
                end

                Index3[#Index3 + 1] = Total - Value
                Total += 1
                Index = (Index * 256 + Result3) % 1.6777216e+07

                local Index4 = HashTables[Index]

                if not Index4 then
                    Index4 = {}
                    HashTables[Index] = Index4
                end

                Index4[#Index4 + 1] = Total - Value
                Total += 1
                Index = (Index * 256 + Result4) % 1.6777216e+07

                local Index5 = HashTables[Index]

                if not Index5 then
                    Index5 = {}
                    HashTables[Index] = Index5
                end

                Index5[#Index5 + 1] = Total - Value
                Total += 1
            end

            local Value7 = Value - 2

            while Total <= Value7 do
                local Byte2 = StringByte(List, Total + 2)
                StringTable[Total + 2] = Byte2
                Index = (Index * 256 + Byte2) % 1.6777216e+07

                local Index6 = HashTables[Index]

                if not Index6 then
                    Index6 = {}
                    HashTables[Index] = Index6
                end

                Index6[#Index6 + 1] = Total - Value
                Total += 1
            end
        end

        return Data
    end

    local function IsValidDictionary(Data)
        local V, V2
        V2 = Data
        V = Type(V2)

        if V == "table" then
            V2 = Data.adler32
            V = Type(V2)

            if V ~= "number" then
                return false, ("'dictionary' - corrupted dictionary."):format((Type(Data)))
            else
                V2 = Data.string_table
                V = Type(V2)

                if V ~= "table" then
                    return false, ("'dictionary' - corrupted dictionary."):format((Type(Data)))
                else
                    V2 = Data.strlen
                    V = Type(V2)

                    if V ~= "number" then
                        return false, ("'dictionary' - corrupted dictionary."):format((Type(Data)))
                    else
                        V = Data.strlen
                        V2 = 0

                        if V <= 0 then
                            return false, ("'dictionary' - corrupted dictionary."):format((Type(Data)))
                        else
                            V = Data.strlen
                            V2 = 32768

                            if 32768 < V then
                                return false, ("'dictionary' - corrupted dictionary."):format((Type(Data)))
                            else
                                V = Data.strlen
                                V2 = #Data.string_table

                                if V ~= V2 then
                                    return false, ("'dictionary' - corrupted dictionary."):format((Type(Data)))
                                else
                                    if Type(Data.hash_tables) == "table" then
                                        return true, ""
                                    end

                                    return false, ("'dictionary' - corrupted dictionary."):format((Type(Data)))
                                end
                            end
                        end
                    end
                end
            end
        end

        return false, ("'dictionary' - table expected got '%s'."):format((Type(Data)))
    end

    local Data3 = {
        [0] = { false, nil, 0, 0, 0 },
        [1] = { false, nil, 4, 8, 4 },
        [2] = { false, nil, 5, 18, 8 },
        [3] = { false, nil, 6, 32, 32 },
        [4] = { true, 4, 4, 16, 16 },
        [5] = { true, 8, 16, 32, 32 },
        [6] = { true, 8, 16, 128, 128 },
        [7] = { true, 8, 32, 128, 256 },
        [8] = { true, 32, 128, 258, 1024 },
        [9] = { true, 32, 258, 258, 4096 },
    }
    local function IsValidArguments(Arg1, Arg2, Arg3, Arg4, Arg5)
        local TypeName = Type(Arg1)

        if TypeName ~= "string" then
            return false, ("'str' - string expected got '%s'."):format((Type(Arg1)))
        end

        if Arg2 then
            TypeName = IsValidDictionary

            local TypeName, Result2 = TypeName(Arg3)

            if not TypeName then
                return false, Result2
            end
        end

        if Arg4 then
            local TypeName3 = Type(Arg5)

            if TypeName3 ~= "nil" and TypeName3 ~= "table" then
                return false, ("'configs' - nil or table expected got '%s'."):format((Type(Arg5)))
            end

            if TypeName3 == "table" then
                for Key, Value in Pairs(Arg5) do
                    if Key ~= "level" and Key ~= "strategy" then
                        return false, ("'configs' - unsupported table key in the configs: '%s'."):format(Key)
                    end

                    if Key == "level" and not Data3[Value] then
                        return false, ("'configs' - unsupported 'level': %s."):format((Tostring(Value)))
                    end

                    if Key ~= "strategy" then
                        continue
                    end

                    if Value == "fixed" then
                        continue
                    end

                    if Value == "huffman_only" then
                        continue
                    end

                    if Value == "dynamic" then
                        continue
                    end

                    return false, ("'configs' - unsupported 'strategy': '%s'."):format((Tostring(Value)))
                end
            end
        end

        return true, ""
    end

    local function CreateWriter()
        local Value = 0
        local Value2 = 0
        local Value3 = 0
        local Value4 = 0
        local Data = {}
        local function WriteBits(Value5, Value6)
            local Value7 = Value
            Value = Value7 + Value5 * Items2[Value2]
            Value2 = Value2 + Value6
            Value3 = Value3 + Value6

            if Value2 >= 32 then
                Value4 = Value4 + 1
                Data[Value4] = Items[Value % 256] .. Items[(Value - Value % 256) / 256 % 256] .. Items[(Value - Value % 65536) / 65536 % 256] .. Items[(Value - Value % 1.6777216e+07) / 1.6777216e+07 % 256]

                local Value8 = Items2[32 - Value2 + Value6]
                Value = (Value5 - Value5 % Value8) / Value8
                Value2 = Value2 - 32
            end
        end

        local function WriteString(List)
            for Index = 1, Value2, 8 do
                Value4 = Value4 + 1
                Data[Value4] = StringChar(Value % 256)
                Value = (Value - Value % 256) / 256
            end

            Value2 = 0
            Value4 = Value4 + 1
            Data[Value4] = List

            local Value5 = Value3
            Value3 = Value5 + #List * 8
        end

        local Data2 = {}
        local function FlushWriter(Arg1)
            if Arg1 == 3 then
                return Value3
            end

            if Arg1 == 1 or Arg1 == 2 then
                local Value5 = (8 - Value2 % 8) % 8

                if Value2 > 0 then
                    local Value6 = Value - Items2[Value2]
                    Value = Value6 + Items2[Value2 + Value5]

                    for Index = 1, Value2, 8 do
                        Value4 = Value4 + 1
                        Data[Value4] = Items[Value % 256]
                        Value = (Value - Value % 256) / 256
                    end

                    Value = 0
                    Value2 = 0
                end

                if Arg1 == 2 then
                    Value3 = Value3 + Value5
                    return Value3
                end
            end

            local Text = TableConcat(Data)
            Data = {}
            Value4 = 0
            Data2[#Data2 + 1] = Text

            if Arg1 == 0 then
                return Value3
            end

            return Value3, TableConcat(Data2)
        end

        return WriteBits, WriteString, FlushWriter
    end

    local function MinHeapPush(Data, Data2, Value)
        Value += 1
        Data[Value] = Data2

        local Index = Data2[1]
        local Value2 = Value
        local Value3 = (Value2 - Value2 % 2) / 2

        while Value3 >= 1 and Index < Data[Value3][1] do
            local Value4 = Data[Value3]
            Data[Value3] = Data2
            Data[Value2] = Value4
            Value2 = Value3
            Value3 = (Value3 - Value3 % 2) / 2
        end
    end

    local function MinHeapPop(Data, Value)
        local Index = Data[1]
        local Value2 = Data[Value]
        local Index2 = Value2[1]
        Data[1] = Value2
        Data[Value] = Index
        Value -= 1

        local Value3 = 2
        local Value4 = 3
        local Total = 1

        while Value3 <= Value do
            local Value5 = Data[Value3]

            if Value4 <= Value and Data[Value4][1] < Value5[1] then
                local Value6 = Data[Value4]

                if not (Value6[1] < Index2) then
                    break
                end

                Data[Value4] = Value2
                Data[Total] = Value6
                Total = Value4
            else
                if not (Value5[1] < Index2) then
                    break
                end

                Data[Value3] = Value2
                Data[Total] = Value5
                Total = Value3
            end

            Value3 = Total * 2
            Value4 = Value3 + 1
            continue
        end

        return Index
    end

    local function GetHuffmanCodeFromBitlen(Data, Data2, Arg3, Arg4)
        local Total = 0
        local Items = {}

        for Index = 1, Arg4 do
            Total = (Total + (Data[Index - 1] or 0)) * 2
            Items[Index] = Total
        end

        local Items2 = {}

        for Index2 = 0, Arg3 do
            local Index3 = Data2[Index2]

            if Index3 then
                local Index4 = Items[Index3]
                Items[Index3] = Index4 + 1

                if Index3 <= 9 then
                    Items2[Index2] = Items3[Index3][Index4]
                else
                    local Total2 = 0

                    for Index5 = 1, Index3 do
                        Total2 = Total2 - Total2 % 2 + (if Total2 % 2 == 1 or Index4 % 2 == 1 then 1 else 0)
                        Index4 = (Index4 - Index4 % 2) / 2
                        Total2 *= 2
                    end

                    Items2[Index2] = (Total2 - Total2 % 2) / 2
                end
            end
        end

        return Items2
    end

    local function SortByFirstThenSecond(Data, Data2)
        local Index = Data[1]
        local Flag = true

        if not (Index < Data2[1]) then
            Flag = Data[1] == Data2[1] and Data[2] < Data2[2]
        end

        return Flag
    end

    local function GetHuffmanBitlenAndCode(Arg1, Value, Arg3)
        local Items = {}
        local Total = 0

        for Key, Value2 in Pairs(Arg1) do
            Total += 1
            Items[Total] = { Value2, Key }
        end

        if Total == 0 then
            return {}, {}, -1
        end

        local Data = {}

        if Total == 1 then
            local Index = Items[1][2]
            Data[Index] = 1

            return Data, { [Index] = 0 }, Index
        end

        TableSort(Items, SortByFirstThenSecond)

        local Total2 = Total
        local Items2 = {}

        for Index2 = 1, Total2 do
            Items2[Index2] = Items[Index2]
        end

        while Total2 > 1 do
            local MinHeapPop2 = MinHeapPop(Items2, Total2)
            Total2 -= 1

            local MinHeapPop3 = MinHeapPop(Items2, Total2)
            Total2 -= 1

            local Index3 = MinHeapPop2[1] + MinHeapPop3[1]

            MinHeapPush(Items2, { Index3, -1, MinHeapPop2, MinHeapPop3 }, Total2)
            Total2 += 1
        end

        local Index4 = Items2[1]
        local Data4 = { Index4, 0, 0, 0 }
        Items2[1][1] = 0

        local Total3 = -1
        local Items3 = {}
        local Total4 = 0
        local Total5 = 1
        local Total6 = 1

        while Total6 <= Total5 do
            local Total7 = Data4[Total6]
            local Index6 = Total7[1]
            local Index7 = Total7[2]
            local Index8 = Total7[3]
            local Index9 = Total7[4]

            if Index8 then
                Total5 += 1
                Data4[Total5] = Index8
                Index8[1] = Index6 + 1
            end

            if Index9 then
                Total5 += 1
                Data4[Total5] = Index9
                Index9[1] = Index6 + 1
            end

            Total6 += 1

            if Value < Index6 then
                Total4 += 1
                Index6 = Value
            end

            if Index7 >= 0 then
                Data[Index7] = Index6
                Total3 = Total3 < Index7 and Index7 or Total3
                Items3[Index6] = (Items3[Index6] or 0) + 1
            end
        end

        if Total4 > 0 then
            repeat
                local Value3 = Value - 1

                while (Items3[Value3] or 0) == 0 do
                    Value3 -= 1
                end

                Items3[Value3] = Items3[Value3] - 1
                Items3[Value3 + 1] = (Items3[Value3 + 1] or 0) + 2
                Items3[Value] = Items3[Value] - 1
                Total4 -= 2
            until Total4 <= 0

            local Total8 = 1

            for Index10 = Value, 1, -1 do
                local Index11 = Items3[Index10] or 0

                while Index11 > 0 do
                    Data[Items[Total8][2]] = Index10
                    Index11 -= 1
                    Total8 += 1
                end
            end
        end

        return Data, GetHuffmanCodeFromBitlen(Items3, Data, Arg3, Value), Total3
    end

    local function RunLengthEncodeHuffmanBitlen(Data, Value, Data2, Count)
        Count = if Count < 0 then 0 else Count

        local Value2 = Value + Count + 1
        local Total = 0
        local Items = {}
        local Items2 = {}
        local Total2 = 0
        local Items3 = {}
        local Total3 = nil
        local Total4 = 0

        for Index = 0, Value2 + 1 do
            local Value3

            if Index <= Value then
                Value3 = Data[Index]

                if not Value3 then
                    Value3 = 0
                end
            elseif Index <= Value2 then
                Value3 = Data2[Index - Value - 1]

                if not Value3 then
                    Value3 = 0
                end
            else
                Value3 = nil
            end

            if Value3 == Total3 then
                Total4 += 1

                if Value3 ~= 0 and Total4 == 6 then
                    Total += 1
                    Items[Total] = 16
                    Total2 += 1
                    Items3[Total2] = 3
                    Items2[16] = (Items2[16] or 0) + 1
                else
                    if Value3 ~= 0 then
                        continue
                    end

                    if Total4 ~= 138 then
                        continue
                    end

                    Total += 1
                    Items[Total] = 18
                    Total2 += 1
                    Items3[Total2] = 127
                    Items2[18] = (Items2[18] or 0) + 1
                end

                Total4 = 0
            else
                if Total4 == 1 then
                    Total += 1
                    Items[Total] = Total3
                    Items2[Total3] = (Items2[Total3] or 0) + 1
                elseif Total4 == 2 then
                    Total += 1
                    Items[Total] = Total3
                    Total += 1
                    Items[Total] = Total3
                    Items2[Total3] = (Items2[Total3] or 0) + 2
                elseif Total4 >= 3 then
                    Total += 1

                    local Value4 = if Total3 ~= 0 then 16 elseif Total4 <= 10 then 17 else 18
                    Items[Total] = Value4
                    Items2[Value4] = (Items2[Value4] or 0) + 1
                    Total2 += 1
                    Items3[Total2] = Total4 <= 10 and Total4 - 3 or Total4 - 11
                end

                Total3 = Value3

                if Value3 and Value3 ~= 0 then
                    Total += 1
                    Items[Total] = Value3
                    Items2[Value3] = (Items2[Value3] or 0) + 1
                    Total4 = 0
                else
                    Total4 = 1
                end
            end
        end

        return Items, Items3, Items2
    end

    local function LoadStringToTable(Arg1, Data, Value, Value2, Value3)
        local Value4 = Value - Value3

        while Value4 <= Value2 - 15 - Value3 do
            local Value5 = Value4 + 1
            local Value6 = Value4 + 2
            local Value7 = Value4 + 3
            local Value8 = Value4 + 4
            local Value9 = Value4 + 5
            local Value10 = Value4 + 6
            local Value11 = Value4 + 7
            local Value12 = Value4 + 8
            local Value13 = Value4 + 9
            local Value14 = Value4 + 10
            local Value15 = Value4 + 11
            local Value16 = Value4 + 12
            local Value17 = Value4 + 13
            local Value18 = Value4 + 14
            local Value19 = Value4 + 15
            local Byte, Result2, Result3, Result4, Result5, Result6, Result7, Result8, Result9, Result10, Result11, Result12, Result13, Result14, Result15, Result16 = StringByte(
                Arg1, Value4 + Value3, Value4 + 15 + Value3
            )
            Data[Value4] = Byte
            Data[Value5] = Result2
            Data[Value6] = Result3
            Data[Value7] = Result4
            Data[Value8] = Result5
            Data[Value9] = Result6
            Data[Value10] = Result7
            Data[Value11] = Result8
            Data[Value12] = Result9
            Data[Value13] = Result10
            Data[Value14] = Result11
            Data[Value15] = Result12
            Data[Value16] = Result13
            Data[Value17] = Result14
            Data[Value18] = Result15
            Data[Value19] = Result16
            Value4 += 16
        end

        local Value22 = Value2 - Value3

        while Value4 <= Value22 do
            Data[Value4] = StringByte(Arg1, Value4 + Value3, Value4 + Value3)
            Value4 += 1
        end

        return Data
    end

    local function GetBlockLZ77Result(Arg1, Data, Data2, Value, Value2, Value3, Data4)
        local Arg2 = Data3[Arg1]
        local Index = Arg2[1]
        local Index2 = Arg2[2]
        local Index3 = Arg2[3]
        local Index4 = Arg2[4]
        local Index5 = Arg2[5]
        local Flag = not Index and Index3 or 2.147483646e+09
        local Index6 = Index5 - Index5 % 4 / 4
        local Value4 = nil
        local Value5 = nil
        local Value6 = 0

        if Data4 then
            Value4 = Data4.hash_tables
            Value5 = Data4.string_table
            Value6 = Data4.strlen

            Assert(Value == 1)
            if Value <= Value2 and Value6 >= 2 then
                local Value9 = Value5[Value6 - 1] * 65536 + Value5[Value6] * 256 + Data[1]
                local Value10 = Data2[Value9]

                if not Value10 then
                    Value10 = {}
                    Data2[Value9] = Value10
                end

                Value10[#Value10 + 1] = -1
            end

            if Value + 1 <= Value2 and Value6 >= 1 then
                local Value13 = Value5[Value6] * 65536 + Data[1] * 256 + Data[2]
                local Value14 = Data2[Value13]

                if not Value14 then
                    Value14 = {}
                    Data2[Value13] = Value14
                end

                Value14[#Value14 + 1] = 0
            end
        end

        local Value15 = Value6 + 3
        local Value17 = (Data[Value - Value3] or 0) * 256 + (Data[Value + 1 - Value3] or 0)
        local Value18 = Value
        local Items = {}
        local Total = 0
        local Items2 = {}
        local Items3 = {}
        local Total2 = 0
        local Items10 = {}
        local Items11 = {}
        local Total3 = 0
        local Items12 = {}
        local Total4 = 0
        local Total5 = false
        local Total6 = 0
        local Total7 = 0

        while Value18 <= Value2 + (if Index then 1 else 0) do
            local Value19 = Value18 - Value3
            local Value20 = Value3 - 3
            local Total8 = Total6
            Total6 = 0
            Value17 = (Value17 * 256 + (Data[Value19 + 2] or 0)) % 1.6777216e+07

            local Value22 = Data2[Value17]
            local Value23 = nil
            local Value24 = nil
            local Value25 = nil

            if not Value22 then
                Value25 = 0
                Value22 = {}
                Data2[Value17] = Value22

                if Value4 then
                    Value24 = Value4[Value17]
                    Value23 = Value24 and #Value24 or 0
                else
                    Value23 = 0
                end
            else
                Value25 = #Value22
                Value24 = Value22
                Value23 = Value25
            end

            if Value18 <= Value2 then
                Value22[Value25 + 1] = Value18
            end

            if Value23 > 0 and (Value18 + 2 <= Value2 and (not Index or Total8 < Index3)) then
                local Index7 = Index and Index2 <= Total8 and Index6 or Index5
                local Value26 = Value2 - Value18
                local Value27 = if Value26 >= 257 then 257 else Value26
                Value27 += Value19

                local Value28 = Value19 + 3

                while Value23 >= 1 and Index7 > 0 do
                    local Value29 = Value24[Value23]

                    if Value18 - Value29 > 32768 then
                        break
                    end

                    if Value29 < Value18 then
                        local Value31 = Value28

                        if Value29 >= -257 then
                            local Value32 = Value29 - Value20

                            while true do
                                if not (Value31 <= Value27) then
                                    break
                                end

                                if Data[Value32] ~= Data[Value31] then
                                    break
                                end

                                Value31 += 1
                                Value32 += 1
                            end
                        else
                            local Value35 = Value15 + Value29

                            while Value31 <= Value27 and Value5[Value35] == Data[Value31] do
                                Value31 += 1
                                Value35 += 1
                            end
                        end

                        local Value36 = Value31 - Value19

                        if Total6 < Value36 then
                            Total6 = Value36
                            Total7 = Value18 - Value29
                        end

                        if Index4 <= Total6 then
                            break
                        end
                    end

                    Value23 -= 1
                    Index7 -= 1

                    if Value23 ~= 0 then
                        continue
                    end

                    if Value29 > 0 and Value4 then
                        Value24 = Value4[Value17]
                        Value23 = Value24 and #Value24 or 0
                    end
                end
            end

            local Result = Total7

            if not Index then
                Total8, Result = Total6, Total7
            end

            if (not Index or Total5) and (if Total8 > 3 then Total6 <= Total8 else Total8 == 3 and (Result < 4096 and Total6 <= 3)) then
                local Total9 = Items4[Total8]
                local Total10 = Items6[Total8]
                local Value37 = nil
                local Value38 = nil
                local Value39 = nil

                if Result <= 256 then
                    Value37 = Items7[Result]
                    Value39 = Items8[Result]
                    Value38 = Items9[Result]
                else
                    Value37 = 16
                    Value38 = 7

                    local Total11 = 384
                    local Total12 = 512

                    while true do
                        if Result <= Total11 then
                            Value39 = (Result - Total12 / 2 - 1) % (Total12 / 4)
                            break
                        end

                        if Result <= Total12 then
                            Value39 = (Result - Total12 / 2 - 1) % (Total12 / 4)
                            Value37 += 1
                            break
                        end

                        Value37 += 2
                        Value38 += 1
                        Total11 *= 2
                        Total12 *= 2
                    end
                end

                Total += 1
                Items[Total] = Total9
                Items2[Total9] = (Items2[Total9] or 0) + 1
                Total2 += 1
                Items3[Total2] = Value37
                Items10[Value37] = (Items10[Value37] or 0) + 1

                if Total10 > 0 then
                    local Total13 = Items5[Total8]
                    Total3 += 1
                    Items11[Total3] = Total13
                end

                if Value38 > 0 then
                    Total4 += 1
                    Items12[Total4] = Value39
                end

                for Index8 = Value18 + 1, Value18 + Total8 - (if Index then 2 else 1) do
                    Value17 = (Value17 * 256 + (Data[Index8 - Value3 + 2] or 0)) % 1.6777216e+07

                    if Total8 <= Flag then
                        local Value43 = Data2[Value17]

                        if not Value43 then
                            Value43 = {}
                            Data2[Value17] = Value43
                        end

                        Value43[#Value43 + 1] = Index8
                    end
                end

                Value18 = Value18 + Total8 - (if Index then 1 else 0)
                Total5 = false
            elseif not Index or Total5 then
                local Index9 = Data[Index and Value19 - 1 or Value19]
                Total += 1
                Items[Total] = Index9
                Items2[Index9] = (Items2[Index9] or 0) + 1
                Value18 += 1
            else
                Total5 = true
                Value18 += 1
            end
        end

        Items[Total + 1] = 256
        Items2[256] = (Items2[256] or 0) + 1

        return Items, Items11, Items2, Items3, Items12, Items10
    end

    local Data4 = {
        16,
        17,
        18,
        0,
        8,
        7,
        9,
        6,
        10,
        5,
        11,
        4,
        12,
        3,
        13,
        2,
        14,
        1,
        15,
    }
    local function GetBlockDynamicHuffmanHeader(Arg1, Arg2)
        local HuffmanBitlenAndCode, Result2, Result3 = GetHuffmanBitlenAndCode(Arg1, 15, 285)
        local HuffmanBitlenAndCode2, Result4, Result5 = GetHuffmanBitlenAndCode(Arg2, 15, 29)
        local RunLengthEncodeHuffmanBitlen2, Result6, Result7 = RunLengthEncodeHuffmanBitlen(
            HuffmanBitlenAndCode, Result3, HuffmanBitlenAndCode2, Result5
        )
        local HuffmanBitlenAndCode3, Result8 = GetHuffmanBitlenAndCode(Result7, 7, 18)
        local Total = 0

        for Index = 1, 19 do
            if (HuffmanBitlenAndCode3[Data4[Index]] or 0) == 0 then
                continue
            end

            Total = Index
        end

        local Total2 = Total - 4
        local Result9 = Result3 + 1 - 257
        local Result10 = Result5 + 1 - 1

        if Result10 < 0 then
            Result10 = 0
        end

        return Result9, Result10, Total2, HuffmanBitlenAndCode3, Result8, RunLengthEncodeHuffmanBitlen2, Result6, HuffmanBitlenAndCode, Result2, HuffmanBitlenAndCode2, Result4
    end

    local Data5 = {
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        1,
        1,
        1,
        1,
        2,
        2,
        2,
        2,
        3,
        3,
        3,
        3,
        4,
        4,
        4,
        4,
        5,
        5,
        5,
        5,
        0,
    }
    local function GetDynamicHuffmanBlockSize(List, Data, Value, Data2, List2, Data3, Data4)
        local Value2 = 17
        Value2 += (Value + 4) * 3

        for Index = 1, #List2 do
            local Index2 = List2[Index]
            Value2 += Data2[Index2]

            if Index2 >= 16 then
                local Value3 = if Index2 == 16 then 2 elseif Index2 == 17 then 3 else 7
                Value2 += Value3
            end
        end

        local Total = 0

        for Index3 = 1, #List do
            local Index4 = List[Index3]
            Value2 += Data3[Index4]

            if Index4 > 256 then
                Total += 1

                if Index4 > 264 and Index4 < 285 then
                    Value2 += Data5[Index4 - 256]
                end

                local Total2 = Data[Total]
                Value2 += Data4[Total2]

                if Total2 > 3 then
                    Value2 += (Total2 - Total2 % 2) / 2 - 1
                end
            end
        end

        return Value2
    end

    local function CompressDynamicHuffmanBlock(Arg1, Arg2, List, Data, Data2, Data3, Arg7, Arg8, Value, Data6, Data7, List2, Data8, Data9, Data10, Data11, Data12)
        Arg1(if Arg2 then 1 else 0, 1)
        Arg1(2, 2)
        Arg1(Arg7, 5)
        Arg1(Arg8, 5)
        Arg1(Value, 4)
        for Index = 1, Value + 4 do
            Arg1(Data6[Data4[Index]] or 0, 3)
        end

        local Total = 1

        for Index3 = 1, #List2 do
            local Index4 = List2[Index3]

            Arg1(Data7[Index4], Data6[Index4])
            if Index4 >= 16 then
                Arg1(Data8[Total], if Index4 == 16 then 2 elseif Index4 == 17 then 3 else 7)
                Total += 1
            end
        end

        local Total4 = 0
        local Total5 = 0
        local Total6 = 0

        for Index5 = 1, #List do
            local Index6 = List[Index5]

            Arg1(Data10[Index6], Data9[Index6])
            if Index6 > 256 then
                Total4 += 1

                if Index6 > 264 and Index6 < 285 then
                    Total5 += 1

                    Arg1(Data[Total5], Data5[Index6 - 256])
                end

                local Total8 = Data2[Total4]

                Arg1(Data12[Total8], Data11[Total8])
                if Total8 > 3 then
                    Total6 += 1

                    Arg1(Data3[Total6], (Total8 - Total8 % 2) / 2 - 1)
                end
            end
        end
    end

    local Value = nil
    local function GetFixedHuffmanBlockSize(List, Data)
        local Total = 3
        local Total2 = 0

        for Index = 1, #List do
            local Index2 = List[Index]
            Total += Value[Index2]

            if Index2 > 256 then
                Total2 += 1

                if Index2 > 264 and Index2 < 285 then
                    Total += Data5[Index2 - 256]
                end

                local Total3 = Data[Total2]
                Total += 5

                if Total3 > 3 then
                    Total += (Total3 - Total3 % 2) / 2 - 1
                end
            end
        end

        return Total
    end

    local Value2 = nil
    local Value3 = nil
    local function CompressFixedHuffmanBlock(Arg1, Arg2, List, Data, Data2, Data3)
        Arg1(if Arg2 then 1 else 0, 1)
        Arg1(1, 2)

        local Total = 0
        local Total2 = 0
        local Total3 = 0

        for Index = 1, #List do
            local Index2 = List[Index]
            local Index3 = Value2[Index2]
            local Index4 = Value[Index2]

            Arg1(Index3, Index4)
            if Index2 > 256 then
                Total += 1

                if Index2 > 264 and Index2 < 285 then
                    Total2 += 1

                    Arg1(Data[Total2], Data5[Index2 - 256])
                end

                local Total5 = Data2[Total]
                local Total6 = Value3[Total5]

                Arg1(Total6, 5)
                if Total5 > 3 then
                    Total3 += 1

                    Arg1(Data3[Total3], (Total5 - Total5 % 2) / 2 - 1)
                end
            end
        end
    end

    local function GetStoreBlockSize(Value, Value2, Value3)
        Assert(Value2 - Value + 1 <= 65535)
        Value3 += 3

        local Value5 = 3
        Value5 += (8 - Value3 % 8) % 8
        Value5 += 32
        Value5 += (Value2 - Value + 1) * 8

        return Value5
    end

    local function CompressStoreBlock(Arg1, Arg2, Arg3, Text, Value, Value2, Value3)
        Assert(Value2 - Value + 1 <= 65535)
        Arg1(if Arg3 then 1 else 0, 1)
        Arg1(0, 2)
        Value3 += 3

        local Value5 = (8 - Value3 % 8) % 8

        if Value5 > 0 then
            Arg1(Items2[Value5] - 1, Value5)
        end

        local Value7 = Value2 - Value + 1

        Arg1(Value7, 16)
        Arg1(255 - Value7 % 256 + (255 - (Value7 - Value7 % 256) / 256) * 256, 16)
        Arg2(Text:sub(Value, Value2))
    end

    local function Deflate(Data, Arg2, Arg3, Arg4, List, Data2)
        local Arg = Arg4(3)
        local Count = #List
        local Value = nil
        local Value2 = nil

        if Data then
            if Data.level then
                Value = Data.level
            end

            if Data.strategy then
                Value2 = Data.strategy
            end
        end

        if not Value then
            Value = if Count < 2048 then 7 elseif Count > 65536 then 3 else 5
        end

        local Items = {}
        local Items2 = {}
        local Total = nil
        local Total2 = nil

        while true do
            local Value3 = nil

            if not Total then
                Total = 1
                Total2 = 65535
                Value3 = 0
            else
                Total = Total2 + 1
                Total2 += 32768
                Value3 = Total - 32768 - 1
            end

            local Value4 = nil

            if Count <= Total2 then
                Total2 = Count
                Value4 = true
            else
                Value4 = false
            end

            local Value5 = nil
            local Value6 = nil
            local Value7 = nil
            local Value8 = nil
            local Value9 = nil
            local Value10 = nil
            local Value11 = nil
            local Value12 = nil
            local Value13 = nil
            local Value14 = nil
            local Value15 = nil
            local Value16 = nil
            local Value17 = nil
            local Value18 = nil
            local Value19 = nil
            local Value20 = nil
            local Value21 = nil

            if Value ~= 0 then
                local List2 = List
                local Items3 = Items
                local Total3 = Total
                local Total4 = Total2 + 3

                LoadStringToTable(List2, Items3, Total3, Total4, Value3)
                if Total == 1 and Data2 then
                    local StringTable = Data2.string_table
                    local Strlen = Data2.strlen

                    for Index = 0, if -Strlen + 1 < -257 then -257 else -Strlen + 1, -1 do
                        Items[Index] = StringTable[Strlen + Index]
                    end
                end

                local Value23 = nil
                local Value24 = nil

                if Value2 == "huffman_only" then
                    Value5 = {}
                    List2, Items3, Total3, Total4 = List, Value5, Total, Total2

                    LoadStringToTable(List2, Items3, Total3, Total4, Total - 1)
                    Value6 = {}
                    Value23 = {}
                    Value5[Total2 - Total + 2] = 256

                    for Index2 = 1, Total2 - Total + 2 do
                        local Index3 = Value5[Index2]
                        Value23[Index3] = (Value23[Index3] or 0) + 1
                    end

                    Value7 = {}
                    Value8 = {}
                    Value24 = {}
                else
                    List2, Items3 = Value, Items
                    Total3, Total4 = Items2, Total
                    Value5, Value6, Value23, Value7, Value8, Value24 = GetBlockLZ77Result(
                        List2, Items3, Total3, Total4, Total2, Value3, Data2
                    )
                end

                List2, Items3 = Value23, Value24

                local BlockDynamicHuffmanHeader, Result2, Result3, Result4, Result5, Result6, Result7, Result8, Result9, Result10, Result11 = GetBlockDynamicHuffmanHeader(
                    List2, Items3
                )
                Value9, Value10, Value11, Value12, Value13, Value14, Value15, Value16, Value17, Value18, Value19 = BlockDynamicHuffmanHeader, Result2, Result3, Result4, Result5, Result6, Result7, Result8, Result9, Result10, Result11
                Result2, Result3, Result4, Result5 = Value5, Value7, Value11, Value12
                Result6, Result7 = Value14, Value16
                Value20 = GetDynamicHuffmanBlockSize(Result2, Result3, Result4, Result5, Result6, Result7, Value18)
                Result2, Result3 = Value5, Value7
                Value21 = GetFixedHuffmanBlockSize(Result2, Result3)
            end

            local Arg5 = Arg

            Assert(Total2 - Total + 1 <= 65535)

            local Value25 = 3
            Value25 += (8 - (Arg5 + 3) % 8) % 8
            Value25 += 32
            Value25 += (Total2 - Total + 1) * 8

            local Value26 = Value25
            local Value27 = Value21 and Value21 < Value26 and Value21 or Value26
            local Value28 = Value20 and Value20 < Value27 and Value20 or Value27
            local Total7 = Total2 - Total + 1
            local Total8 = Total2 - Total

            if Value == 0 or Value2 ~= "fixed" and (Value2 ~= "dynamic" and Value25 == Value28) then
                Total7, Total8 = List, Total

                CompressStoreBlock(Arg2, Arg3, Value4, Total7, Total8, Total2, Arg)
                Arg += Value25
            elseif Value2 ~= "dynamic" and (Value2 == "fixed" or Value21 == Value28) then
                Total7, Total8 = Value6, Value7

                CompressFixedHuffmanBlock(Arg2, Value4, Value5, Total7, Total8, Value8)
                Arg += Value21
            elseif Value2 == "dynamic" or Value20 == Value28 then
                Total7, Total8 = Value6, Value7

                CompressDynamicHuffmanBlock(
                    Arg2, Value4, Value5, Total7, Total8, Value8, Value9, Value10, Value11, Value12, Value13, Value14, Value15, Value16,
                    Value17, Value18, Value19
                )
                Arg += Value20
            end

            Assert((if Value4 then (Arg4(3)) else (Arg4(0))) == Arg)
            if Value4 then
                continue
            end

            if Data2 and Total == 1 then
                local Total9 = 0

                while Items[Total9] do
                    Items[Total9] = nil
                    Total9 -= 1
                end
            end

            Data2 = nil

            local Total10 = Total2 - 32767
            local Total11 = 1

            for Index4 = Total10, Total2 do
                Items[Total11] = Items[Index4 - Value3]
                Total11 += 1
            end

            for Key, Value30 in Pairs(Items2) do
                Value25 = #Value30

                if Value25 > 0 and Total2 + 1 - Value30[1] > 32768 then
                    if Value25 == 1 then
                        Items2[Key] = nil
                    else
                        local Items4 = {}
                        local Total12 = 0

                        for Index7 = 2, Value25 do
                            local Index8 = Value30[Index7]

                            if Total2 + 1 - Index8 <= 32768 then
                                Total12 += 1
                                Items4[Total12] = Index8
                            end
                        end

                        Items2[Key] = Items4
                    end
                end
            end
        end
    end

    local function CompressDeflateInternal(Arg1, Arg2, Arg3)
        local CreateWriter2, Result2, Result3 = CreateWriter()

        Deflate(Arg3, CreateWriter2, Result2, Result3, Arg1, Arg2)

        local Result, Result4 = Result3(1)
        return Result4, (8 - Result % 8) % 8
    end

    local function CompressZlibInternal(Arg1, Arg2, Arg3)
        local CreateWriter2, Result2, Result3 = CreateWriter()

        CreateWriter2(120, 8)

        local Value = if Arg2 then 1 else 0
        local Value2 = 128 + Value * 32

        CreateWriter2(Value2 + (31 - (30720 + Value2) % 31), 8)
        if Value == 1 then
            local Adler32 = Arg2.adler32
            local Adler33 = Adler32 % 256
            local Adler34 = (Adler32 - Adler33) / 256
            local Adler35 = Adler34 % 256
            local Adler36 = (Adler34 - Adler35) / 256
            local Adler37 = Adler36 % 256

            CreateWriter2((Adler36 - Adler37) / 256 % 256, 8)
            CreateWriter2(Adler37, 8)
            CreateWriter2(Adler35, 8)
            CreateWriter2(Adler33, 8)
        end

        Deflate(Arg3, CreateWriter2, Result2, Result3, Arg1, Arg2)
        Result3(2)

        local Adler = Data:Adler32(Arg1)
        local Adler39 = Adler % 256
        local Adler40 = (Adler - Adler39) / 256
        local Adler41 = Adler40 % 256
        local Adler42 = (Adler40 - Adler41) / 256
        local Adler43 = Adler42 % 256

        CreateWriter2((Adler42 - Adler43) / 256 % 256, 8)
        CreateWriter2(Adler43, 8)
        CreateWriter2(Adler41, 8)
        CreateWriter2(Adler39, 8)

        local Result, Result4 = Result3(1)
        return Result4, (8 - Result % 8) % 8
    end

    function Data.CompressDeflate(Arg1, Arg2, Arg3)
        local Flag, Result2 = IsValidArguments(Arg2, false, nil, true, Arg3)

        if not Flag then
            Error("Usage: LibDeflate:CompressDeflate(str, configs): " .. Result2, 2)
        end

        return CompressDeflateInternal(Arg2, nil, Arg3)
    end

    function Data.CompressDeflateWithDict(Arg1, Arg2, Arg3, Arg4)
        local Flag, Result2 = IsValidArguments(Arg2, true, Arg3, true, Arg4)

        if not Flag then
            Error("Usage: LibDeflate:CompressDeflateWithDict" .. "(str, dictionary, configs): " .. Result2, 2)
        end

        return CompressDeflateInternal(Arg2, Arg3, Arg4)
    end

    function Data.CompressZlib(Arg1, Arg2, Arg3)
        local Flag, Result2 = IsValidArguments(Arg2, false, nil, true, Arg3)

        if not Flag then
            Error("Usage: LibDeflate:CompressZlib(str, configs): " .. Result2, 2)
        end

        return CompressZlibInternal(Arg2, nil, Arg3)
    end

    function Data.CompressZlibWithDict(Arg1, Arg2, Arg3, Arg4)
        local Flag, Result2 = IsValidArguments(Arg2, true, Arg3, true, Arg4)

        if not Flag then
            Error("Usage: LibDeflate:CompressZlibWithDict" .. "(str, dictionary, configs): " .. Result2, 2)
        end

        return CompressZlibInternal(Arg2, Arg3, Arg4)
    end

    local function CreateReader(List)
        local Count = #List
        local Value = 0
        local Value2 = 0
        local Value3 = 1
        local function ReadBits(Value4)
            local Value5 = Items2[Value4]
            local Result = Value
            local Value6 = nil

            if Value4 <= Result then
                Value6 = Value2 % Value5
                Value2 = (Value2 - Value6) / Value5
                Value = Value - Value4
            else
                local Value8 = Items2[Value]
                local Value9 = Value3
                local Value10 = Value3 + 3
                local Byte, Result2, Result3, Result4 = StringByte(List, Value9, Value10)
                local Value11 = Value2
                Value2 = Value11 + ((Byte or 0) + (Result2 or 0) * 256 + (Result3 or 0) * 65536 + (Result4 or 0) * 1.6777216e+07) * Value8
                Value3 = Value3 + 4
                Value = Value + 32 - Value4
                Value6 = Value2 % Value5
                Value2 = (Value2 - Value6) / Value5
            end

            return Value6
        end

        local function ReadBytes(Value4, Data, Value5)
            local Condition = Value % 8 == 0

            Assert(Condition)

            local Condition2 = Value / 8 < Value4 and Value / 8 or Value4

            for Index = 1, Condition2 do
                local Value6 = Value2 % 256
                Value5 += 1
                Data[Value5] = StringChar(Value6)
                Value2 = (Value2 - Value6) / 256
            end

            Value = Value - Condition2 * 8
            Value4 -= Condition2

            local Count2 = (Count - Value3 - Value4 + 1) * 8
            local Count3 = Count2 + Value

            if Count3 < 0 then
                return -1
            end

            local Value7 = Value3

            for Index2 = Value7, Value3 + Value4 - 1 do
                Value5 += 1
                Data[Value5] = StringSub(List, Index2, Index2)
            end

            Value3 = Value3 + Value4
            return Value5
        end

        local function Decode(Data, Data2, Value4)
            local Value5 = 0
            local Value6 = 0
            local Value7 = 0

            if Value4 > 0 then
                if Value < 15 and List then
                    local Value8 = Items2[Value]
                    local Value9 = Value3
                    local Value10 = Value3 + 3
                    local Byte, Result2, Result3, Result4 = StringByte(List, Value9, Value10)
                    local Value11 = Value2
                    Value2 = Value11 + ((Byte or 0) + (Result2 or 0) * 256 + (Result3 or 0) * 65536 + (Result4 or 0) * 1.6777216e+07) * Value8
                    Value3 = Value3 + 4
                    Value = Value + 32
                end

                local Value12 = Items2[Value4]
                Value = Value - Value4
                Value5 = Value2 % Value12
                Value2 = (Value2 - Value5) / Value12
                Value5 = Items3[Value4][Value5]

                local Value13 = Data[Value4]

                if Value5 < Value13 then
                    return Data2[Value5]
                end

                Value7 = Value13
                Value6 = Value13 * 2
                Value5 *= 2
            end

            for Index = Value4 + 1, 15 do
                local Value15 = Value2 % 2
                Value2 = (Value2 - Value15) / 2
                Value = Value - 1
                Value5 = Value15 == 1 and Value5 + 1 - Value5 % 2 or Value5

                local Index2 = Data[Index] or 0
                local Value16 = Value5 - Value6

                if Value16 < Index2 then
                    return Data2[Value7 + Value16]
                end

                Value7 += Index2
                Value6 += Index2
                Value6 *= 2
                Value5 *= 2
            end

            return -10
        end

        local function ReaderBitlenLeft()
            local Count2 = (Count - Value3 + 1) * 8
            return Count2 + Value
        end

        local function SkipToByteBoundary()
            local Value3 = Value % 8
            local Value4 = Items2[Value3]
            Value = Value - Value3
            Value2 = (Value2 - Value2 % Value4) / Value4
        end

        return ReadBits, ReadBytes, Decode, ReaderBitlenLeft, SkipToByteBoundary
    end

    local function CreateDecompressState(Arg1, Arg2)
        local CreateReader2, Result2, Result3, Result4, Result5 = CreateReader(Arg1)
        return {
            buffer_size = 0,
            ReadBits = CreateReader2,
            ReadBytes = Result2,
            Decode = Result3,
            ReaderBitlenLeft = Result4,
            SkipToByteBoundary = Result5,
            buffer = {},
            result_buffer = {},
            dictionary = Arg2,
        }
    end

    local function GetHuffmanForDecode(Data, Value, Value2)
        local Value3 = Value2
        local Items = {}

        for Index = 0, Value do
            local Index2 = Data[Index] or 0
            Value3 = Index2 > 0 and (Index2 < Value3 and Index2) or Value3
            Items[Index2] = (Items[Index2] or 0) + 1
        end

        if Items[0] == Value + 1 then
            return 0, Items, {}, 0
        end

        local Total = 1

        for Index3 = 1, Value2 do
            Total *= 2
            Total -= Items[Index3] or 0

            if Total < 0 then
                return Total
            end
        end

        local Items2 = { [1] = 0 }

        for Index4 = 1, Value2 - 1 do
            Items2[Index4 + 1] = Items2[Index4] + (Items[Index4] or 0)
        end

        local Items3 = {}

        for Index7 = 0, Value do
            local Index8 = Data[Index7] or 0

            if Index8 == 0 then
                continue
            end

            Items3[Items2[Index8]] = Index7
            Items2[Index8] = Items2[Index8] + 1
        end

        return Total, Items, Items3, Value3
    end

    local Data6 = {
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        13,
        15,
        17,
        19,
        23,
        27,
        31,
        35,
        43,
        51,
        59,
        67,
        83,
        99,
        115,
        131,
        163,
        195,
        227,
        258,
    }
    local Data7 = {
        [0] = 1,
        [1] = 2,
        [2] = 3,
        [3] = 4,
        [4] = 5,
        [5] = 7,
        [6] = 9,
        [7] = 13,
        [8] = 17,
        [9] = 25,
        [10] = 33,
        [11] = 49,
        [12] = 65,
        [13] = 97,
        [14] = 129,
        [15] = 193,
        [16] = 257,
        [17] = 385,
        [18] = 513,
        [19] = 769,
        [20] = 1025,
        [21] = 1537,
        [22] = 2049,
        [23] = 3073,
        [24] = 4097,
        [25] = 6145,
        [26] = 8193,
        [27] = 12289,
        [28] = 16385,
        [29] = 24577,
    }
    local Data8 = {
        [0] = 0,
        [1] = 0,
        [2] = 0,
        [3] = 0,
        [4] = 1,
        [5] = 1,
        [6] = 2,
        [7] = 2,
        [8] = 3,
        [9] = 3,
        [10] = 4,
        [11] = 4,
        [12] = 5,
        [13] = 5,
        [14] = 6,
        [15] = 6,
        [16] = 7,
        [17] = 7,
        [18] = 8,
        [19] = 8,
        [20] = 9,
        [21] = 9,
        [22] = 10,
        [23] = 10,
        [24] = 11,
        [25] = 11,
        [26] = 12,
        [27] = 12,
        [28] = 13,
        [29] = 13,
    }
    local function DecodeUntilEndOfBlock(Data, Arg2, Arg3, Arg4, Arg5, Arg6, Arg7)
        local Buffer = Data.buffer
        local BufferSize = Data.buffer_size
        local ReadBits = Data.ReadBits
        local Decode = Data.Decode
        local ReaderBitlenLeft = Data.ReaderBitlenLeft
        local ResultBuffer = Data.result_buffer
        local Dictionary = Data.dictionary
        local Value = nil
        local Value2 = nil
        local Value3 = 1

        if Dictionary and not Buffer[0] then
            Value = Dictionary.string_table
            Value2 = Dictionary.strlen
            Value3 = -Value2 + 1

            for Index = 0, if -Value2 + 1 < -257 then -257 else -Value2 + 1, -1 do
                Buffer[Index] = Items[Value[Value2 + Index]]
            end
        end

        repeat
            Dictionary = Decode(Arg2, Arg3, Arg4)

            if Dictionary < 0 or Dictionary > 285 then
                return -10
            end

            if Dictionary < 256 then
                BufferSize += 1
                Buffer[BufferSize] = Items[Dictionary]
            elseif Dictionary > 256 then
                Dictionary -= 256

                local Dictionary2 = Data6[Dictionary]
                local Condition = Dictionary >= 8 and Dictionary2 + ReadBits(Data5[Dictionary]) or Dictionary2
                Dictionary = Decode(Arg5, Arg6, Arg7)

                if Dictionary < 0 or Dictionary > 29 then
                    return -10
                end

                local Dictionary3 = Data7[Dictionary]
                local BufferSize2 = BufferSize - (Dictionary3 > 4 and Dictionary3 + ReadBits(Data8[Dictionary]) or Dictionary3) + 1

                if BufferSize2 < Value3 then
                    return -11
                end

                if BufferSize2 >= -257 then
                    for Index2 = 1, Condition do
                        BufferSize += 1
                        Buffer[BufferSize] = Buffer[BufferSize2]
                        BufferSize2 += 1
                    end
                else
                    local Value7 = Value2 + BufferSize2

                    for Index3 = 1, Condition do
                        BufferSize += 1
                        Buffer[BufferSize] = Items[Value[Value7]]
                        Value7 += 1
                    end
                end
            end

            if ReaderBitlenLeft() < 0 then
                return 2
            end

            if BufferSize >= 65536 then
                ResultBuffer[#ResultBuffer + 1] = TableConcat(Buffer, "", 1, 32768)

                for Index4 = 32769, BufferSize do
                    Buffer[Index4 - 32768] = Buffer[Index4]
                end

                BufferSize -= 32768
                Buffer[BufferSize + 1] = nil
            end
        until Dictionary == 256

        Data.buffer_size = BufferSize
        return 0
    end

    local function DecompressStoreBlock(Data)
        local Buffer = Data.buffer
        local BufferSize = Data.buffer_size
        local ReadBits = Data.ReadBits
        local ReadBytes = Data.ReadBytes
        local ReaderBitlenLeft = Data.ReaderBitlenLeft
        local SkipToByteBoundary = Data.SkipToByteBoundary
        local ResultBuffer = Data.result_buffer

        SkipToByteBoundary()

        local ReadBits2 = ReadBits(16)

        if ReaderBitlenLeft() < 0 then
            return 2
        end

        local ReadBits3 = ReadBits(16)

        if ReaderBitlenLeft() < 0 then
            return 2
        end

        if ReadBits2 % 256 + ReadBits3 % 256 ~= 255 then
            return -2
        end

        if (ReadBits2 - ReadBits2 % 256) / 256 + (ReadBits3 - ReadBits3 % 256) / 256 ~= 255 then
            return -2
        end

        local ReadBytes2 = ReadBytes(ReadBits2, Buffer, BufferSize)

        if ReadBytes2 < 0 then
            return 2
        end

        if ReadBytes2 >= 65536 then
            ResultBuffer[#ResultBuffer + 1] = TableConcat(Buffer, "", 1, 32768)

            for Index = 32769, ReadBytes2 do
                Buffer[Index - 32768] = Buffer[Index]
            end

            ReadBytes2 -= 32768
            Buffer[ReadBytes2 + 1] = nil
        end

        Data.buffer_size = ReadBytes2
        return 0
    end

    local Value4 = nil
    local Value5 = nil
    local Value6 = nil
    local Value7 = nil
    local function DecompressFixBlock(Arg1)
        return (DecodeUntilEndOfBlock(Arg1, Value4, Value5, 7, Value6, Value7, 5))
    end

    local function DecompressDynamicBlock(Data)
        local ReadBits = Data.ReadBits
        local Decode = Data.Decode
        local ReadBits2 = ReadBits(5) + 257
        local ReadBits3 = ReadBits(5) + 1
        local ReadBits4 = ReadBits(4) + 4

        if ReadBits2 > 286 or ReadBits3 > 30 then
            return -3
        end

        local Items = {}

        for Index = 1, ReadBits4 do
            Items[Data4[Index]] = ReadBits(3)
        end

        local HuffmanForDecode, Result2, Result3, Result4 = GetHuffmanForDecode(Items, 18, 7)

        if HuffmanForDecode ~= 0 then
            return -4
        end

        local Total = 0
        local Items2 = {}
        local Items3 = {}

        while Total < ReadBits2 + ReadBits3 do
            local Decode2 = Decode(Result2, Result3, Result4)

            if Decode2 < 0 then
                return Decode2
            end

            if Decode2 < 16 then
                if Total < ReadBits2 then
                    Items3[Total] = Decode2
                else
                    Items2[Total - ReadBits2] = Decode2
                end

                Total += 1
            else
                local Value2 = 0

                if Decode2 == 16 then
                    if Total == 0 then
                        return -5
                    end

                    Value2 = if Total - 1 < ReadBits2 then Items3[Total - 1] else Items2[Total - ReadBits2 - 1]
                    Decode2 = 3 + ReadBits(2)
                else
                    Decode2 = if Decode2 == 17 then 3 + ReadBits(3) else 11 + ReadBits(7)
                end

                local Total2 = Total + Decode2

                if ReadBits2 + ReadBits3 < Total2 then
                    return -6
                end

                while Decode2 > 0 do
                    Decode2 -= 1

                    if Total < ReadBits2 then
                        Items3[Total] = Value2
                    else
                        Items2[Total - ReadBits2] = Value2
                    end

                    Total += 1
                end
            end
        end

        if (Items3[256] or 0) == 0 then
            return -9
        end

        local HuffmanForDecode2, Result5, Result6, Result7 = GetHuffmanForDecode(Items3, ReadBits2 - 1, 15)

        if HuffmanForDecode2 ~= 0 and (HuffmanForDecode2 < 0 or ReadBits2 ~= (Result5[0] or 0) + (Result5[1] or 0)) then
            return -7
        end

        local HuffmanForDecode3, Result8, Result9, Result10 = GetHuffmanForDecode(Items2, ReadBits3 - 1, 15)
        local Value3

        if HuffmanForDecode3 ~= 0 and (HuffmanForDecode3 < 0 or ReadBits3 ~= (Result8[0] or 0) + (Result8[1] or 0)) then
            Value3 = -8
        else
            Value3 = DecodeUntilEndOfBlock(Data, Result5, Result6, Result7, Result8, Result9, Result10)
        end

        return Value3
    end

    local function Inflate(Data)
        local ReadBits = Data.ReadBits

        while true do
            local Condition = ReadBits(1) == 1
            local ReadBits2 = ReadBits(2)
            local Value = nil

            if ReadBits2 == 0 then
                Value = DecompressStoreBlock(Data)
            elseif ReadBits2 == 1 then
                Value = DecodeUntilEndOfBlock(Data, Value4, Value5, 7, Value6, Value7, 5)
            elseif ReadBits2 == 2 then
                Value = DecompressDynamicBlock(Data)
            else
                return nil, -1
            end

            if Value == 0 then
                continue
            end

            return nil, Value
        end

        Data.result_buffer[#Data.result_buffer + 1] = TableConcat(Data.buffer, "", 1, Data.buffer_size)
        return (TableConcat(Data.result_buffer))
    end

    local function DecompressDeflateInternal(Arg1, Arg2)
        local CreateDecompressState2 = CreateDecompressState(Arg1, Arg2)
        local Inflate2, Result2 = Inflate(CreateDecompressState2)
        local Value
        local Value2

        if not Inflate2 then
            Value = nil
            Value2 = Result2
        else
            local ReaderBitlenLeft2 = CreateDecompressState2.ReaderBitlenLeft()
            Value2 = ReaderBitlenLeft2 % 8
            Value = ReaderBitlenLeft2 - Value2
            Value, Value2 = Inflate2, Value / 8
        end

        return Value, Value2
    end

    local function DecompressZlibInternal(Arg1, Arg2)
        local CreateDecompressState2 = CreateDecompressState(Arg1, Arg2)
        local ReadBits = CreateDecompressState2.ReadBits
        local ReadBits2 = ReadBits(8)

        if CreateDecompressState2.ReaderBitlenLeft() < 0 then
            return nil, 2
        end

        local ReadBits3 = ReadBits2 % 16
        local ReadBits4 = (ReadBits2 - ReadBits3) / 16

        if ReadBits3 ~= 8 then
            return nil, -12
        end

        if ReadBits4 > 7 then
            return nil, -13
        end

        local ReadBits5 = ReadBits(8)

        if CreateDecompressState2.ReaderBitlenLeft() < 0 then
            return nil, 2
        end

        if (ReadBits2 * 256 + ReadBits5) % 31 ~= 0 then
            return nil, -14
        end

        local ReadBits6 = (ReadBits5 - ReadBits5 % 32) / 32 % 2
        local ReadBits7 = (ReadBits5 - ReadBits5 % 64) / 64 % 4

        if ReadBits6 == 1 then
            if not Arg2 then
                return nil, -16
            end

            local ReadBits8 = ReadBits(8)
            local ReadBits9 = ReadBits(8)
            local ReadBits10 = ReadBits(8)
            local ReadBits11 = ReadBits(8)
            local ReadBits12 = ReadBits8 * 1.6777216e+07 + ReadBits9 * 65536 + ReadBits10 * 256 + ReadBits11

            if CreateDecompressState2.ReaderBitlenLeft() < 0 then
                return nil, 2
            end

            local Adler32 = Arg2.adler32

            if ReadBits12 % 4.294967296e+09 ~= Adler32 % 4.294967296e+09 then
                return nil, -17
            end
        end

        local Inflate2, Result2 = Inflate(CreateDecompressState2)

        if not Inflate2 then
            return nil, Result2
        end

        CreateDecompressState2.SkipToByteBoundary()

        local ReadBits14 = ReadBits(8)
        local ReadBits15 = ReadBits(8)
        local ReadBits16 = ReadBits(8)
        local ReadBits17 = ReadBits(8)

        if CreateDecompressState2.ReaderBitlenLeft() < 0 then
            return nil, 2
        end

        local ReadBits18 = ReadBits14 * 1.6777216e+07 + ReadBits15 * 65536 + ReadBits16 * 256 + ReadBits17
        local Adler = Data:Adler32(Inflate2)
        local ReadBits19 = ReadBits18 % 4.294967296e+09
        local Condition = ReadBits19 == Adler % 4.294967296e+09

        if not Condition then
            Condition = nil
            ReadBits19 = -15
        else
            local ReaderBitlenLeft6 = CreateDecompressState2.ReaderBitlenLeft()
            ReadBits19 = ReaderBitlenLeft6 % 8
            Condition = ReaderBitlenLeft6 - ReadBits19
            Condition, ReadBits19 = Inflate2, Condition / 8
        end

        return Condition, ReadBits19
    end

    function Data.DecompressDeflate(Arg1, Arg2)
        local Value
        local Value2

        if Type(Arg2) ~= "string" then
            Value = false
            Value2 = ("'str' - string expected got '%s'."):format((Type(Arg2)))
        else
            Value = true
            Value2 = ""
        end

        if not Value then
            Error("Usage: LibDeflate:DecompressDeflate(str): " .. Value2, 2)
        end

        return DecompressDeflateInternal(Arg2)
    end

    function Data.DecompressDeflateWithDict(Arg1, Arg2, Arg3)
        local Value
        local Value2

        if Type(Arg2) ~= "string" then
            Value = false
            Value2 = ("'str' - string expected got '%s'."):format((Type(Arg2)))
        else
            local Flag2, Result3 = IsValidDictionary(Arg3)

            if not Flag2 then
                Value = false
                Value2 = Result3
            else
                Value = true
                Value2 = ""
            end
        end

        if not Value then
            Error("Usage: LibDeflate:DecompressDeflateWithDict(str, dictionary): " .. Value2, 2)
        end

        return DecompressDeflateInternal(Arg2, Arg3)
    end

    function Data.DecompressZlib(Arg1, Arg2)
        local Value
        local Value2

        if Type(Arg2) ~= "string" then
            Value = false
            Value2 = ("'str' - string expected got '%s'."):format((Type(Arg2)))
        else
            Value = true
            Value2 = ""
        end

        if not Value then
            Error("Usage: LibDeflate:DecompressZlib(str): " .. Value2, 2)
        end

        return DecompressZlibInternal(Arg2)
    end

    function Data.DecompressZlibWithDict(Arg1, Arg2, Arg3)
        local Value
        local Value2

        if Type(Arg2) ~= "string" then
            Value = false
            Value2 = ("'str' - string expected got '%s'."):format((Type(Arg2)))
        else
            local Flag2, Result3 = IsValidDictionary(Arg3)

            if not Flag2 then
                Value = false
                Value2 = Result3
            else
                Value = true
                Value2 = ""
            end
        end

        if not Value then
            Error("Usage: LibDeflate:DecompressZlibWithDict(str, dictionary): " .. Value2, 2)
        end

        return DecompressZlibInternal(Arg2, Arg3)
    end

    Value = {}

    for Index10 = 0, 143 do
        Value[Index10] = 8
    end

    for Index11 = 144, 255 do
        Value[Index11] = 9
    end

    Value[256] = 7
    Value[257] = 7
    Value[258] = 7
    Value[259] = 7
    Value[260] = 7
    Value[261] = 7
    Value[262] = 7
    Value[263] = 7
    Value[264] = 7
    Value[265] = 7
    Value[266] = 7
    Value[267] = 7
    Value[268] = 7
    Value[269] = 7
    Value[270] = 7
    Value[271] = 7
    Value[272] = 7
    Value[273] = 7
    Value[274] = 7
    Value[275] = 7
    Value[276] = 7
    Value[277] = 7
    Value[278] = 7
    Value[279] = 7
    Value[280] = 8
    Value[281] = 8
    Value[282] = 8
    Value[283] = 8
    Value[284] = 8
    Value[285] = 8
    Value[286] = 8
    Value[287] = 8

    local Items10 = {}

    for Index12 = 0, 31 do
        Items10[Index12] = 5
    end

    local Value8 = nil
    Value8, Value4, Value5 = GetHuffmanForDecode(Value, 287, 9)

    Assert(Value8 == 0)
    Value8, Value6, Value7 = GetHuffmanForDecode(Items10, 31, 5)

    Assert(Value8 == 0)
    Value2 = GetHuffmanCodeFromBitlen(Value4, Value, 287, 9)
    Value3 = GetHuffmanCodeFromBitlen(Value6, Items10, 31, 5)

    local Data9 = {
        ["\x00"] = "%z",
        ["("] = "%(",
        [")"] = "%)",
        ["."] = "%.",
        ["%"] = "%%",
        ["+"] = "%+",
        ["-"] = "%-",
        ["*"] = "%*",
        ["?"] = "%?",
        ["["] = "%[",
        ["]"] = "%]",
        ["^"] = "%^",
        ["$"] = "%$",
    }
    local function EscapeForGsub(Text)
        return Text:gsub("([%z%(%)%.%%%+%-%*%?%[%]%^%$])", Data9)
    end

    function Data.CreateCodec(Arg1, Text, Arg3, List)
        local V4, V8, V15, V18, V19, V21, V11, V13, V5, V12, V9, V10
        local V6, V2, V7, V, V3, V14, V22, V20, V16, V17, V23, V24
        local V25
        V8 = Text
        V4 = Type(V8)

        if V4 ~= "string" then
            V4 = Error
            V8 = "Usage: LibDeflate:CreateCodec(reserved_chars, escape_chars, map_chars): All arguments must be string."
            V15 = 2

            V4(V8, 2)
        else
            V8 = Arg3
            V4 = Type(V8)

            if V4 ~= "string" then
                V4 = Error
                V8 = "Usage: LibDeflate:CreateCodec(reserved_chars, escape_chars, map_chars): All arguments must be string."
                V15 = 2

                V4(V8, 2)
            else
                V8 = List
                V4 = Type(V8)

                if V4 ~= "string" then
                    V4 = Error
                    V8 = "Usage: LibDeflate:CreateCodec(reserved_chars, escape_chars, map_chars): All arguments must be string."
                    V15 = 2

                    V4(V8, 2)
                end
            end
        end

        if Arg3 ~= "" then
            V4 = #Text
            V8 = #List

            if not (V4 < V8) then
                if Text ~= "" then
                    V4 = Text .. Arg3 .. List
                    V8 = {}
                    V15 = #V4
                    V15 = tonumber(V15)
                    V18 = tonumber(1)
                    V19 = tonumber(1)

                    local Step = if not (if V18 > 0 then V19 <= V15 else V15 <= V19) then 1 else 2

                    while true do
                        if Step == 1 then
                            V15 = {}
                            V18 = {}
                            V19 = {}
                            V21 = {}
                            V11 = #List
                            V13 = 0

                            if not (0 < V11) then
                                Step = 5
                            else
                                V11 = {}
                                V13 = {}
                                V5 = #List
                                V5 = tonumber(V5)
                                V12 = tonumber(1)
                                V9 = tonumber(1)
                                Step = if not (if V12 > 0 then V9 <= V5 else V5 <= V9) then 4 else 3
                            end
                        elseif Step == 2 then
                            V11 = V4
                            V13 = V19
                            V5 = V19
                            V21 = StringByte(V11, V13, V5)
                            V11 = V8[V21]

                            if not V11 then
                                V11 = true
                                V8[V21] = true
                                V19 = V19 + V18
                                Step = if (if V18 > 0 then V19 <= V15 else V15 <= V19) then 2 else 1
                            else
                                return nil, "There must be no duplicate characters in the concatenation of reserved_chars, escape_chars and map_chars."
                            end
                        elseif Step == 3 then
                            V2 = V9
                            V7 = V9
                            V10 = StringSub(Text, V2, V7)
                            V7 = V9
                            V = V9
                            V6 = StringSub(List, V7, V)
                            V21[V10] = V6
                            V2 = #V19 + 1
                            V19[V2] = V10
                            V13[V6] = V10
                            V7 = #V11
                            V2 = V7 + 1
                            V11[V2] = V6
                            V9 = V9 + V12
                            Step = if (if V12 > 0 then V9 <= V5 else V5 <= V9) then 3 else 4
                        elseif Step == 4 then
                            V12 = #V15
                            V5 = V12 + 1
                            V6 = TableConcat(V11)
                            V = "([%z%(%)%.%%%+%-%*%?%[%]%^%$])"
                            V3 = Data9
                            V2 = V6:gsub(V, V3)
                            V10 = V2
                            V6 = "])"
                            V9 = "([" .. V10 .. V6
                            V12 = V9
                            V15[V5] = V12
                            V12 = #V18
                            V5 = V12 + 1
                            V18[V5] = V13
                            Step = 5
                        elseif Step == 5 then
                            V11 = 1
                            V13 = StringSub(Arg3, 1, 1)
                            V5 = 0
                            V12 = {}
                            V9 = {}
                            V10 = #V4
                            V10 = tonumber(V10)
                            V6 = tonumber(1)
                            V2 = tonumber(1)
                            Step = if not (if V6 > 0 then V2 <= V10 else V10 <= V2) then 10 else 6
                        elseif Step == 6 then
                            V = V4
                            V3 = V2
                            V14 = V2
                            V7 = StringSub(V, V3, V14)
                            V = V21[V7]
                            Step = if V then 8 else 7
                        elseif Step == 7 then
                            V = 256

                            if 256 <= V5 then
                                Step = 11
                            else
                                V = V8[V5]

                                if not V then
                                    V = Items[V5]
                                    V14 = V13
                                    V22 = V
                                    V14 = V14 .. V22
                                    V3 = V14
                                    V21[V7] = V3
                                    V3 = #V19 + 1
                                    V19[V3] = V7
                                    V9[V] = V7
                                    V14 = #V12
                                    V3 = V14 + 1
                                    V12[V3] = V
                                    V5 = V5 + 1
                                    Step = 8
                                else
                                    Step = 11
                                end
                            end
                        elseif Step == 8 then
                            V = #V4

                            if V2 == V then
                                V3 = #V15
                                V = V3 + 1
                                V23 = Data9
                                V14 = V13:gsub("([%z%(%)%.%%%+%-%*%?%[%]%^%$])", V23)
                                V22 = "(["
                                V16 = TableConcat(V12)
                                V24 = "([%z%(%)%.%%%+%-%*%?%[%]%^%$])"
                                V25 = Data9
                                V17 = V16:gsub(V24, V25)
                                V20 = V17
                                V16 = "])"
                                V14 = V14 .. V22 .. V20 .. V16
                                V3 = V14
                                V15[V] = V3
                                V3 = #V18
                                V = V3 + 1
                                V18[V] = V9
                            end

                            Step = 9
                        elseif Step == 9 then
                            V2 = V2 + V6
                            Step = if (if V6 > 0 then V2 <= V10 else V10 <= V2) then 6 else 10
                        elseif Step == 10 then
                            V9 = {}
                            V2 = TableConcat(V19)
                            V3 = "([%z%(%)%.%%%+%-%*%?%[%]%^%$])"
                            V14 = Data9
                            V7 = V2:gsub(V3, V14)
                            V6 = V7
                            V2 = "])"
                            V12 = "([" .. V6 .. V2

                            local Snap = V12
                            local Snap2 = V21
                            V10 = function(Arg1, Arg2)
                                if Type(Arg2) ~= "string" then
                                    Error(("Usage: codec:Encode(str): 'str' - string expected got '%s'."):format((Type(Arg2))), 2)
                                end

                                return StringGsub(Arg2, Snap, Snap2)
                            end
                            V9.Encode = V10
                            V5 = #V15

                            local Snap3 = "([" .. Text:gsub("([%z%(%)%.%%%+%-%*%?%[%]%^%$])", Data9) .. "])"
                            local Snap4 = V5
                            local Snap5 = V15
                            local Snap6 = V18
                            V10 = function(Arg1, Arg2)
                                if Type(Arg2) ~= "string" then
                                    Error(("Usage: codec:Decode(str): 'str' - string expected got '%s'."):format((Type(Arg2))), 2)
                                end

                                if StringFind(Arg2, Snap3) then
                                    return nil
                                end

                                for Index = 1, Snap4 do
                                    Arg2 = StringGsub(Arg2, Snap5[Index], Snap6[Index])
                                end

                                return Arg2
                            end
                            V9.Decode = V10

                            return V9
                        elseif Step == 11 then
                            V5 = V5 + 1
                            V = 255

                            if not (255 < V5) then
                                Step = 12
                            else
                                V3 = #V15
                                V = V3 + 1
                                V23 = Data9
                                V14 = V13:gsub("([%z%(%)%.%%%+%-%*%?%[%]%^%$])", V23)
                                V22 = "(["
                                V16 = TableConcat(V12)
                                V24 = "([%z%(%)%.%%%+%-%*%?%[%]%^%$])"
                                V25 = Data9
                                V17 = V16:gsub(V24, V25)
                                V20 = V17
                                V16 = "])"
                                V14 = V14 .. V22 .. V20 .. V16
                                V3 = V14
                                V15[V] = V3
                                V = #V18 + 1
                                V18[V] = V9
                                V11 = V11 + 1
                                V3 = Arg3
                                V14 = V11
                                V22 = V11
                                V = StringSub(V3, V14, V22)
                                V13 = V
                                V5 = 0
                                V12 = {}
                                V9 = {}
                                Step = if not V13 then 13 elseif V13 ~= "" then 12 else 13
                            end
                        elseif Step == 12 then
                            Step = 7
                        elseif Step == 13 then
                            return nil, "Out of escape characters."
                        else
                            break
                        end
                    end
                end

                return nil, "No characters to encode."
            end

            return nil, "The number of reserved characters must be at least as many as the number of mapped chars."
        end

        return nil, "No escape characters supplied."
    end

    local Data10 = {
        [0] = "a",
        [1] = "b",
        [2] = "c",
        [3] = "d",
        [4] = "e",
        [5] = "f",
        [6] = "g",
        [7] = "h",
        [8] = "i",
        [9] = "j",
        [10] = "k",
        [11] = "l",
        [12] = "m",
        [13] = "n",
        [14] = "o",
        [15] = "p",
        [16] = "q",
        [17] = "r",
        [18] = "s",
        [19] = "t",
        [20] = "u",
        [21] = "v",
        [22] = "w",
        [23] = "x",
        [24] = "y",
        [25] = "z",
        [26] = "A",
        [27] = "B",
        [28] = "C",
        [29] = "D",
        [30] = "E",
        [31] = "F",
        [32] = "G",
        [33] = "H",
        [34] = "I",
        [35] = "J",
        [36] = "K",
        [37] = "L",
        [38] = "M",
        [39] = "N",
        [40] = "O",
        [41] = "P",
        [42] = "Q",
        [43] = "R",
        [44] = "S",
        [45] = "T",
        [46] = "U",
        [47] = "V",
        [48] = "W",
        [49] = "X",
        [50] = "Y",
        [51] = "Z",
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
        [62] = "(",
        [63] = ")",
    }

    function Data.EncodeForPrint(Arg1, List)
        if Type(List) ~= "string" then
            Error(("Usage: LibDeflate:EncodeForPrint(str): 'str' - string expected got '%s'."):format((Type(List))), 2)
        end

        local Count = #List
        local Count2 = Count - 2
        local Total = 1
        local Items = {}
        local Total2 = 0

        while Total <= Count2 do
            local Byte, Result2, Result3 = StringByte(List, Total, Total + 2)
            Total += 3

            local Byte2 = Byte + Result2 * 256 + Result3 * 65536
            local Byte3 = Byte2 % 64
            local Byte4 = (Byte2 - Byte3) / 64
            local Byte5 = Byte4 % 64
            local Byte6 = (Byte4 - Byte5) / 64
            local Byte7 = Byte6 % 64
            local Byte8 = (Byte6 - Byte7) / 64
            Total2 += 1
            Items[Total2] = Data10[Byte3] .. Data10[Byte5] .. Data10[Byte7] .. Data10[Byte8]
        end

        local Total4 = 0
        local Total5 = 0

        while Total <= Count do
            local Byte12 = StringByte(List, Total, Total)
            Total4 += Byte12 * Items2[Total5]
            Total5 += 8
            Total += 1
        end

        while Total5 > 0 do
            local Total6 = Total4 % 64
            Total2 += 1
            Items[Total2] = Data10[Total6]
            Total4 = (Total4 - Total6) / 64
            Total5 -= 6
        end

        return TableConcat(Items)
    end

    local Data11 = {
        [97] = 0,
        [98] = 1,
        [99] = 2,
        [100] = 3,
        [101] = 4,
        [102] = 5,
        [103] = 6,
        [104] = 7,
        [105] = 8,
        [106] = 9,
        [107] = 10,
        [108] = 11,
        [109] = 12,
        [110] = 13,
        [111] = 14,
        [112] = 15,
        [113] = 16,
        [114] = 17,
        [115] = 18,
        [116] = 19,
        [117] = 20,
        [118] = 21,
        [119] = 22,
        [120] = 23,
        [121] = 24,
        [122] = 25,
        [65] = 26,
        [66] = 27,
        [67] = 28,
        [68] = 29,
        [69] = 30,
        [70] = 31,
        [71] = 32,
        [72] = 33,
        [73] = 34,
        [74] = 35,
        [75] = 36,
        [76] = 37,
        [77] = 38,
        [78] = 39,
        [79] = 40,
        [80] = 41,
        [81] = 42,
        [82] = 43,
        [83] = 44,
        [84] = 45,
        [85] = 46,
        [86] = 47,
        [87] = 48,
        [88] = 49,
        [89] = 50,
        [90] = 51,
        [48] = 52,
        [49] = 53,
        [50] = 54,
        [51] = 55,
        [52] = 56,
        [53] = 57,
        [54] = 58,
        [55] = 59,
        [56] = 60,
        [57] = 61,
        [40] = 62,
        [41] = 63,
    }

    function Data.DecodeForPrint(Arg1, Text)
        if Type(Text) ~= "string" then
            Error(("Usage: LibDeflate:DecodeForPrint(str): 'str' - string expected got '%s'."):format((Type(Text))), 2)
        end

        Text = Text:gsub("^[%c ]+", "")
        Text = Text:gsub("[%c ]+$", "")

        local Count = #Text

        if Count == 1 then
            return nil
        end

        local Count2 = Count - 3
        local Total = 1
        local Items3 = {}
        local Total2 = 0

        while Total <= Count2 do
            local Byte, Result2, Result3, Result4 = StringByte(Text, Total, Total + 3)
            local Byte2 = Data11[Byte]
            local Result5 = Data11[Result2]
            local Result6 = Data11[Result3]
            local Result7 = Data11[Result4]

            if not Byte2 or (not Result5 or (not Result6 or not Result7)) then
                return nil
            end

            Total += 4

            local Byte3 = Byte2 + Result5 * 64 + Result6 * 4096 + Result7 * 262144
            local Byte4 = Byte3 % 256
            local Byte5 = (Byte3 - Byte4) / 256
            local Byte6 = Byte5 % 256
            local Byte7 = (Byte5 - Byte6) / 256
            Total2 += 1
            Items3[Total2] = Items[Byte4] .. Items[Byte6] .. Items[Byte7]
        end

        local Total4 = 0
        local Total5 = 0

        while Total <= Count do
            local Byte11 = Data11[StringByte(Text, Total, Total)]

            if not Byte11 then
                return nil
            end

            Total4 += Byte11 * Items2[Total5]
            Total5 += 6
            Total += 1
        end

        while Total5 >= 8 do
            local Total6 = Total4 % 256
            Total2 += 1
            Items3[Total2] = Items[Total6]
            Total4 = (Total4 - Total6) / 256
            Total5 -= 8
        end

        return TableConcat(Items3)
    end

    local Value9 = nil
    local function InternalClearCache()
        Value9 = nil
    end

    Data.internals = {
        LoadStringToTable = LoadStringToTable,
        IsValidDictionary = IsValidDictionary,
        IsEqualAdler32 = IsEqualAdler32,
        _byte_to_6bit_char = Data10,
        _6bit_to_byte = Data11,
        InternalClearCache = InternalClearCache,
    }
end

return Data2
