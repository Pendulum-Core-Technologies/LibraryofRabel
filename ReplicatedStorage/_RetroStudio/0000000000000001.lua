-- Script Path: game:GetService("ReplicatedStorage")._RetroStudio.ScriptService.LoadModules["0000000000000001"]
-- Took 0.06s to decompile.
-- Executor: Codex (0.750.0.7502041)

local ProgrammingBlocksData = require(script.Parent.Parent:WaitForChild("ProgrammingBlocksData", nil))
local function FormatBoolOut(Text)
    return if Text == "1" then true else false
end

local function FormatNumberOut(Text)
    if Text then
        local Text2 = Text
        local Value = 1

        if string.sub(Text2, 1, 1) ~= "-" then
            local StringSplit2 = string.split(Text, ".")
            Text2 = StringSplit2[2]

            if Text2 then
                Text2 = {}
                Value = StringSplit2[1]
                Text2[1] = tonumber(Value, 16)
                Text2[2] = "."
                Value = StringSplit2[2]

                local Number2 = tonumber(Value, 16)
                Value = string.find(tostring(Number2), "e")

                if Value then
                    Value = string.find(tostring(Number2), ".", 1, true)

                    if Value then
                        Value = string.sub(Number2, 1, 1)
                        Number2 = Value .. string.sub(Number2, 3, 3)
                    else
                        Value = string.sub(Number2, 1, 1)
                        Number2 = Value
                    end
                end

                local Index = StringSplit2[2]
                Value = string.sub(Index, 1, 1)

                if Value == "0" then
                    Value = "0"
                    Text2[3] = Value
                    Text2[4] = Number2
                else
                    Text2[3] = Number2
                end

                local Text5 = table.concat(Text2)
                return (tonumber(Text5, 10))
            end

            return (tonumber(Text, 16))
        end

        local StringSplit4 = string.split(string.sub(Text, 2), ".")
        local Value2 = "."
        local Value3 = 2

        if StringSplit4[2] then
            Value3 = StringSplit4[1]
            Value2 = tonumber(Value3, 16)

            local Data = { Value2, "." }
            Value3 = StringSplit4[2]
            Value2 = tonumber(Value3, 16)
            Value3 = string.find(tostring(Value2), "e")

            if Value3 then
                Value3 = string.find(tostring(Value2), ".", 1, true)

                if Value3 then
                    Value3 = string.sub(Value2, 1, 1)
                    Value2 = Value3 .. string.sub(Value2, 3, 3)
                else
                    Value3 = string.sub(Value2, 1, 1)
                    Value2 = Value3
                end
            end

            local Index2 = StringSplit4[2]
            Value3 = string.sub(Index2, 1, 1)

            if Value3 == "0" then
                Value3 = "0"
                Data[3] = Value3
                Data[4] = Value2
            else
                Data[3] = Value2
            end

            local Text11 = table.concat(Data)
            return tonumber(Text11, 10) * -1
        end

        local Text13 = string.sub(Text, 2)
        return tonumber(Text13, 16) * -1
    end

    return 0
end

local function Callback(Text)
    local Vector2New = Vector2.new
    local Data = { Object = nil, Editor = { CameraZoom = 0.45, CameraPosition = Vector2New(0, 0) }, Blocks = {}, Comments = {} }
    local StringSplit2 = string.split(Text, "\x1a")
    local Index = StringSplit2[1]
    local Count = #StringSplit2
    local Total = 2

    while Total <= Count do
        local Total2 = StringSplit2[Total]
        local Total3 = StringSplit2[Total + 1]
        local Total4 = StringSplit2[Total + 2]
        local StringSplit4 = string.split(Total2, "\x1b")
        local Index2 = StringSplit4[1]
        Data.Blocks[Index2] = {
            VisualBlock = nil,
            Type = StringSplit4[2],
            VisualPosition = Vector2.new(FormatNumberOut(StringSplit4[3]), (FormatNumberOut(StringSplit4[4]))),
            ParentBlocks = {},
            ChildBlocks = {},
            Inputs = {},
            Outputs = {},
        }

        for Index3 = 5, #StringSplit4 do
            local Index4 = StringSplit4[4]

            if StringSplit4[Index3] then
                local ChildBlocks = Data.Blocks[Index2].ChildBlocks
                Index4 = StringSplit4[Index3]

                table.insert(ChildBlocks, Index4)
            else
                Index4 = "No segment "

                print(Index4 .. Index3)
            end
        end

        local StringSplit6 = string.split(Total3, "\x1b")
        local Total5 = 1

        while Total5 <= #StringSplit6 and StringSplit6[Total5] ~= "" do
            if StringSplit6[Total5] == nil then
                break
            end

            Data.Blocks[Index2].Outputs[StringSplit6[Total5]] = StringSplit6[Total5 + 1]
            Total5 += 2
        end

        local StringSplit8 = string.split(Total4, "\x1b")
        local Total7 = 2

        while Total7 <= #StringSplit8 and StringSplit8[Total7] ~= "" do
            if StringSplit8[Total7] == nil then
                break
            end

            local Total8 = StringSplit8[Total7]

            if StringSplit8[Total7 + 1] == "1" then
                local Total9 = StringSplit8[Total7 + 2]
                local Total10 = ProgrammingBlocksData.BlocksList[StringSplit4[2]].Inputs[Total8]
                Data.Blocks[Index2].Inputs[Total8] = {
                    UseVariable = true,
                    Variable = Total9,
                    ValueType = Total10 and Total10.VariableType or "String",
                }

                local Data3 = { UseVariable = true, Variable = Total9, ValueType = Total10 and Total10.VariableType or "String" }
                Total7 += 3
            else
                local Total12 = StringSplit8[Total7 + 2]
                local Total13 = StringSplit8[Total7 + 3]
                local Result = Total13

                if Total12 == "String" or (Total12 == "Choice" or (Total12 == "Object" or Total12 == "Table")) then
                    Result = Total13
                elseif Total12 == "Number" then
                    Result = FormatNumberOut(Total13)
                elseif Total12 == "Bool" then
                    Result = if Total13 == "1" then true else false
                elseif Total12 == "BrickColor" then
                    local FormatNumberOut3 = FormatNumberOut(Total13)

                    if FormatNumberOut3 then
                        if tonumber(FormatNumberOut3) then
                            local BrickColorNew = BrickColor.new
                            local Number = tonumber(FormatNumberOut3)
                            Result = BrickColorNew((math.floor(Number)))
                        end
                    end
                elseif Total12 == "Color3" then
                    local StringSplit10 = string.split(Total13, ",")
                    Result = Color3.fromRGB(
                        FormatNumberOut(StringSplit10[1]), FormatNumberOut(StringSplit10[2]), (FormatNumberOut(StringSplit10[3]))
                    )
                elseif Total12 == "Vector3" then
                    local StringSplit12 = string.split(Total13, ",")
                    local FormatNumberOut8 = FormatNumberOut(StringSplit12[1])
                    local FormatNumberOut9 = FormatNumberOut(StringSplit12[2])
                    local FormatNumberOut10 = FormatNumberOut(StringSplit12[3])
                    Result = Vector3.new(FormatNumberOut8, FormatNumberOut9, FormatNumberOut10)
                elseif Total12 == "UDim2" then
                    local StringSplit14 = string.split(Total13, ",")
                    Result = UDim2.new(
                        FormatNumberOut(StringSplit14[1]), FormatNumberOut(StringSplit14[2]), FormatNumberOut(StringSplit14[3]),
                        (FormatNumberOut(StringSplit14[4]))
                    )
                elseif Total12 == "Tuple" then
                    if string.len(Total13) > 0 then
                        Result = string.split(Total13, ",")
                    else
                        Result = {}
                    end
                end

                Data.Blocks[Index2].Inputs[Total8] = { UseVariable = false, ValueType = Total12, Value = Result }
                Total7 += 4
            end
        end

        for Key, Value in ProgrammingBlocksData.BlocksList[Data.Blocks[Index2].Type].Inputs do
            if Data.Blocks[Index2].Inputs[Key] then
                continue
            end

            local String = if Value.VariableType == "Any" then "String" else Value.VariableType
            Data.Blocks[Index2].Inputs[Key] = { UseVariable = false, Variable = "", ValueType = String, Value = Value.DefaultValue }
        end

        Total += 3

        if Total % 300 ~= 0 then
            continue
        end

        print("ANTITIMEOUT")
        task.wait(0.01)
    end

    for Key2, Value2 in pairs(Data.Blocks) do
        for Key3, Value3 in Value2.Inputs do
            if ProgrammingBlocksData.BlocksList[Value2.Type].Inputs[Key3] then
                if ProgrammingBlocksData.BlocksList[Value2.Type].Inputs[Key3].VariableType ~= "Tuple" then
                    continue
                end

                for Key4, Value5 in Value3.Value do
                    if Data.Blocks[Key2].Inputs[Value5] then
                        Data.Blocks[Key2].Inputs[Value5].TupleOf = Key3
                    else
                        Data.Blocks[Key2].Inputs[Key3].Value[Key4] = nil

                        warn("ERROR LOADING SCRIPT")
                        warn("Corrected issues with block: " .. tostring(Key2))
                        warn("Make sure to check this block as tuple parameters may have been removed")
                        warn("Please contact robloxandtyler if you find a way to replicate this issue")
                    end

                    for Key6, Value8 in Value2.Inputs do
                        if string.sub(Key6, 1, 11) ~= "TUPLEPARAM_" then
                            continue
                        end

                        if table.find(Data.Blocks[Key2].Inputs[Key3].Value, Key6) then
                            continue
                        end

                        Value2.Inputs[Key6] = nil

                        warn("ERROR LOADING SCRIPT")
                        warn("Corrected issues with block: " .. tostring(Key2))
                        warn("Make sure to check this block as tuple parameters may have been removed")
                        warn("Please contact robloxandtyler if you find a way to replicate this issue.")
                    end
                end
            end
        end

        for Key9, Value10 in pairs(Value2.ChildBlocks) do
            if Data.Blocks[Value10] and Data.Blocks[Value10].ParentBlocks then
                local ParentBlocks = Data.Blocks[Value10].ParentBlocks

                table.insert(ParentBlocks, Key2)
            end
        end
    end

    return Data
end

return Callback
