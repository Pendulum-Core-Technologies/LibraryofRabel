local Items = {}
local Total = 0

for Index = 32, 127 do
    if Index == 34 then
        continue
    end

    if Index == 92 then
        continue
    end

    local Text = string.char(Index)
    Items[Text] = Total
    Items[Total] = Text
    Total += 1
end

local Items2 = {}

for Index3 = 1, 34 do
    local Value = Index3
    Value = ({ 34, 92, 127 })[Index3 - 31] or Value

    local Text2 = string.char(Value)
    local Value3 = Value + 31
    local Text3 = string.char(Value3)
    Items2[Text2] = Text3
    Items2[Text3] = Text2
end

local function Escape(Text)
    return (Text:gsub(
        "[%c\"\\]",
        function(Arg1)
            return "\x7f" .. Items2[Arg1]
        end
    ))
end

local function Unescape(Text)
    return (Text:gsub(
        "\x7f(.)",
        function(Arg1)
            return Items2[Arg1]
        end
    ))
end

local function Copy(Arg1)
    local Items = {}

    for Key, Value in pairs(Arg1) do
        Items[Key] = Value
    end

    return Items
end

local function Tobase93(Value)
    local Total = ""

    repeat
        local Value2 = Value % 93
        Total = Items[Value2] .. Total
        Value = (Value - Value2) / 93
    until Value == 0

    return Total
end

local function Tobase10(Text)
    local Total = 0

    for Index = 1, #Text do
        local Value = 93 ^ (Index - 1)
        local Index2 = -Index
        local Index3 = -Index
        Total += Value * Items[Text:sub(Index2, Index3)]
    end

    return Total
end

local function Compress(Arg1)
    local Items4 = {}

    for Key, Value in pairs(Items) do
        Items4[Key] = Value
    end

    local Count = #Items4
    local Value2 = 1
    local Value3 = 0
    local Data = {}
    local Data2 = {}
    local function Listkey(Arg1)
        local Arg2 = Items4[Arg1]
        local Total = ""

        repeat
            local Arg3 = Arg2 % 93
            Total = Items[Arg3] .. Total
            Arg2 = (Arg2 - Arg3) / 93
        until Arg2 == 0

        local Count = #Total

        if Value2 < Count then
            local Value4 = Value2
            local Count2 = #Total
            local Value5 = Value3
            Value2 = Count2
            Value3 = 0
            Data[Value4] = Value5
        end

        local Count3 = #Data2 + 1
        local Value6 = Value2 - #Total
        Data2[Count3] = (" "):rep(Value6) .. Total
        Value3 = Value3 + 1
    end

    Arg1 = Arg1:gsub(
        "[%c\"\\]",
        function(Arg1)
            return "\x7f" .. Items2[Arg1]
        end
    )

    local Total = ""

    for Index = 1, #Arg1 do
        local Sub = Arg1:sub(Index, Index)
        local Text = Total .. Sub

        if Items4[Text] then
            Total = Text
        else
            local Total3 = Items4[Total]
            local Total4 = ""

            repeat
                local Total5 = Total3 % 93
                Total4 = Items[Total5] .. Total4
                Total3 = (Total3 - Total5) / 93
            until Total3 == 0

            local Count2 = #Total4

            if Value2 < Count2 then
                local Count3 = #Total4
                Data[Value2] = Value3
                Value2, Value3 = Count3, 0
            end

            local Count4 = #Data2 + 1
            local Value4 = Value2 - #Total4
            Data2[Count4] = (" "):rep(Value4) .. Total4
            Value3 += 1
            Total = Sub
            Count += 1
            Items4[Text] = Count
            Items4[Count] = Text
        end
    end

    local Total7 = Items4[Total]
    local Total8 = ""

    repeat
        local Total9 = Total7 % 93
        Total8 = Items[Total9] .. Total8
        Total7 = (Total7 - Total9) / 93
    until Total7 == 0

    local Count5 = #Total8

    if Value2 < Count5 then
        local Count6 = #Total8
        Data[Value2] = Value3
        Value2, Value3 = Count6, 0
    end

    local Count7 = #Data2 + 1
    local Value5 = Value2 - #Total8
    Data2[Count7] = (" "):rep(Value5) .. Total8
    Value3 += 1
    Data[Value2] = Value3

    return table.concat(Data, ",") .. "|" .. table.concat(Data2)
end

local function Decompress(Text)
    local Items4 = {}

    for Key, Value in pairs(Items) do
        Items4[Key] = Value
    end

    local Match, Result2 = Text:match("(.-)|(.*)")
    local Items5 = {}
    local Total = 1

    for Value2 in Match:gmatch("%d+") do
        local Count = #Items5 + 1
        Items5[Count] = Result2:sub(Total, Total + Value2 * Count - 1)
        Total += Value2 * Count
    end

    local Items6 = {}
    local Total4 = nil

    for Index = 1, #Items5 do
        for Value3 in Items5[Index]:gmatch(("."):rep(Index)) do
            local Tobase = Items4[Tobase10(Value3)]

            if Total4 then
                if Tobase then
                    Items6[#Items6 + 1] = Tobase
                    Items4[#Items4 + 1] = Total4 .. Tobase:sub(1, 1)
                else
                    Tobase = Total4 .. Total4:sub(1, 1)
                    Items6[#Items6 + 1] = Tobase
                    Items4[#Items4 + 1] = Tobase
                end
            else
                Items6[1] = Tobase
            end

            Total4 = Tobase
        end
    end

    return (table.concat(Items6):gsub(
        "\x7f(.)",
        function(Arg1)
            return Items2[Arg1]
        end
    ))
end

return { compress = Compress, decompress = Decompress }
