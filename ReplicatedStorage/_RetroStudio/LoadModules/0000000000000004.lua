-- Script Path: game:GetService("ReplicatedStorage")._RetroStudio.ScriptService.LoadModules["0000000000000004"]
-- Took 0.04s to decompile.
-- Executor: Codex (0.750.0.7502041)

local ProgrammingBlocksData = require(script.Parent.Parent:WaitForChild("ProgrammingBlocksData", nil))
local Types = require(script.Parent.Parent:WaitForChild("Types", nil))
local function FormatNumberOut(Text)
    if not Text then
        return 0
    end

    if not string.find(Text, ".", 1, true) then
        if string.sub(Text, 1, 1) ~= "-" then
            return tonumber(Text, 16) or 0
        end

        local Text4 = string.sub(Text, 2)
        return -(tonumber(Text4, 16) or 0)
    end

    local StringSplit2 = string.split(Text, ".")
    local Index = StringSplit2[2]
    local Number = tonumber(Index, 16)

    if not Number then
        return 0
    end

    local Text6 = string.sub(Text, 1, 1)

    if Text6 ~= "-" then
        local Number2 = Number / 1000
        local Index2 = StringSplit2[1]
        Text6 = (tonumber(Index2, 16) or 0) + Number2
    else
        local Index4 = StringSplit2[1]
        StringSplit2[1] = string.sub(Index4, 2)

        local Number3 = Number / 1000
        local Index5 = StringSplit2[1]
        Text6 = -(tonumber(Index5, 16) or 0) - Number3
    end

    return Text6
end

local function FormatValueOut(Text, Text2)
    if Text2 == "String" or (Text2 == "Choice" or (Text2 == "Object" or (Text2 == "Table" or (Text2 == "Function" or (Text2 == "EventConnection" or Text2 == "Equation"))))) then
        return Text
    end

    if Text2 == "Number" then
        return (FormatNumberOut(Text))
    end

    if Text2 == "Bool" then
        if Text == "1" then
            return true
        end

        return false
    end

    if Text2 == "BrickColor" then
        return BrickColor.new((FormatNumberOut(Text)))
    end

    if Text2 == "Color3" then
        local StringSplit2 = string.split(Text, ",")
        return Color3.fromRGB(FormatNumberOut(StringSplit2[1]), FormatNumberOut(StringSplit2[2]), (FormatNumberOut(StringSplit2[3])))
    end

    if Text2 == "Vector3" then
        local StringSplit4 = string.split(Text, ",")
        local FormatNumberOut2 = FormatNumberOut(StringSplit4[1])
        local FormatNumberOut3 = FormatNumberOut(StringSplit4[2])
        local FormatNumberOut4 = FormatNumberOut(StringSplit4[3])

        return (Vector3.new(FormatNumberOut2, FormatNumberOut3, FormatNumberOut4))
    end

    if Text2 == "Vector2" then
        local StringSplit6 = string.split(Text, ",")
        return Vector2.new(FormatNumberOut(StringSplit6[1]), (FormatNumberOut(StringSplit6[2])))
    end

    if Text2 == "UDim2" then
        local StringSplit8 = string.split(Text, ",")
        return UDim2.new(
            FormatNumberOut(StringSplit8[1]), FormatNumberOut(StringSplit8[2]), FormatNumberOut(StringSplit8[3]),
            (FormatNumberOut(StringSplit8[4]))
        )
    end

    local Value

    if Text2 == "Tuple" then
        if string.len(Text) > 0 then
            return string.split(Text, ",")
        end

        Value = {}
    else
        Value = nil
    end

    return Value
end

local function Callback(Text)
    local Vector2New = Vector2.new
    local Data = { Object = nil, Editor = { CameraZoom = 0.45, CameraPosition = Vector2New(0, 0) }, Blocks = {}, Comments = {} }
    local StringSplit2 = string.split(Text, "\x1a\x1a")

    table.remove(StringSplit2, 1)

    local Items = {}

    for Key, Value in StringSplit2 do
        local Index = string.find(Value, "\x1a")

        assert(Index, "Type splitter missing?")

        local Index3 = Index - 1
        local Text2 = string.sub(Value, 1, Index3)
        local Index4 = Index + 1
        local Text3 = string.sub(Value, Index4, -1)
        local StringSplit5 = string.split(Text3, "\x1a")
        local Items2 = {}

        for Key2, Value4 in StringSplit5 do
            local StringSplit8 = string.split(Value4, "\x1b")
            local Index5 = StringSplit8[1]

            table.remove(StringSplit8, 1)
            Items2[Index5] = StringSplit8
        end

        Items2.Class = { Text2 }
        Items[Key] = Items2
    end

    for Key3, Value5 in Items do
        local Index6 = Value5.Class[1]
        local Value6
        local Value7
        local Value8

        if Index6 == "Block" then
            local Data2 = { VisualBlock = nil, Type = Value5.Type[1] }
            local Index7 = Value5.VisualPosition[1]
            Value6 = string.split(Index7, ",")
            Value7 = Vector2.new(FormatNumberOut(Value6[1]), (FormatNumberOut(Value6[2])))
            Data2.VisualPosition = Value7
            Data2.ChildBlocks = Value5.ChildBlocks
            Data2.ElseChildBlock = Value5.ElseChildBlock
            Data2.ParentBlocks = {}
            Data2.Inputs = {}
            Data2.Outputs = {}

            local ElseChildBlock = Data2.ElseChildBlock

            if typeof(ElseChildBlock) == "table" and #Data2.ElseChildBlock ~= 0 then
                Data2.ElseChildBlock = Data2.ElseChildBlock[1]
            end

            if Data2.ElseChildBlock == "nil" then
                Data2.ElseChildBlock = nil
            end

            Value6 = Value5.Inputs

            local Total = 1

            while Total < #Value6 do
                local Total2 = Value5.Inputs[Total]
                Value7 = Value5.Inputs[Total + 1]
                Value6 = tonumber(Value7)
                Value7 = Value5.Inputs[Total + 2]

                local Total3 = ProgrammingBlocksData.BlocksList[Data2.Type].Inputs[Total2]
                local VariableType = if Total3 then Total3.VariableType else "String"
                local Value9 = nil

                if Value6 == 0 then
                    Value8 = FormatValueOut(Value7, VariableType)
                    Value9 = { UseVariable = false, Variable = "", ValueType = VariableType, Value = Value8 }
                elseif Value6 == 1 then
                    local Value10 = Value5.Inputs[Total + 3]
                    Value8 = FormatValueOut(Value7, Value10)
                    Value9 = { UseVariable = false, Variable = "", ValueType = Value10, Value = Value8 }
                    Total += 1
                elseif Value6 == 2 then
                    Value9 = { UseVariable = true, Value = nil, ValueType = VariableType, Variable = Value7 }
                end

                Data2.Inputs[Total2] = Value9
                Total += 3
            end

            local Inputs2 = ProgrammingBlocksData.BlocksList[Data2.Type].Inputs
            Value6 = nil
            Value7 = nil

            for Key4, Value11 in Inputs2, nil, nil do
                if Data2.Inputs[Key4] then
                    continue
                end

                local String = if Value11.VariableType == "Any" then "String" else Value11.VariableType
                local Inputs3 = Data2.Inputs
                Value8 = Value11.DefaultValue
                Inputs3[Key4] = { UseVariable = false, Variable = "", ValueType = String, Value = Value8 }
            end

            Value7 = 1
            Value6 = 2

            for Index8 = 1, #Value5.Outputs, 2 do
                local Outputs = Data2.Outputs
                local Index9 = Value5.Outputs[Index8]
                local Outputs2 = Value5.Outputs
                Value8 = Index8 + 1
                Outputs[Index9] = Outputs2[Value8]
            end

            local Blocks = Data.Blocks
            Value7 = Value5.Name
            Value6 = Value7[1]
            Blocks[Value6] = Data2
        elseif Index6 == "Comment" then
            local Comments = Data.Comments
            Value7 = Value5.Position[1]

            local StringSplit10 = string.split(Value7, ",")
            Value6 = Vector2.new(FormatNumberOut(StringSplit10[1]), (FormatNumberOut(StringSplit10[2])))
            Value7 = Value5.Size[1]

            local StringSplit12 = string.split(Value7, ",")
            local Vector2New3 = Vector2.new
            local FormatNumberOut5 = FormatNumberOut(StringSplit12[1])
            Value8 = StringSplit12[2]

            local Data3 = { Position = Value6 }
            Value6 = Vector2New3(FormatNumberOut5, (FormatNumberOut(Value8)))
            Data3.Size = Value6
            Value7 = Value5.Color[1]

            local StringSplit14 = string.split(Value7, ",")
            local Color3FromRGB = Color3.fromRGB
            local FormatNumberOut7 = FormatNumberOut(StringSplit14[1])
            local FormatNumberOut9 = FormatNumberOut(StringSplit14[2])
            Value8 = FormatNumberOut(StringSplit14[3])
            Data3.Color = Color3FromRGB(FormatNumberOut7, FormatNumberOut9, Value8)
            Value7 = Value5.Name
            Value6 = Value7[1]
            Data3.Name = Value6

            table.insert(Comments, Data3)
        else
            if Index6 ~= "Editor" then
                continue
            end

            local Editor = Data.Editor
            local Index10 = Value5.CameraPosition[1]
            Value6 = string.split(Index10, ",")
            Editor.CameraPosition = Vector2.new(FormatNumberOut(Value6[1]), (FormatNumberOut(Value6[2])))

            local Editor2 = Data.Editor
            Value7 = Value5.CameraZoom[1]
            Value6 = FormatNumberOut(Value7)
            Editor2.CameraZoom = Value6
        end
    end

    for Key5, Value12 in Data.Blocks do
        for Key6, Value13 in Value12.Inputs do
            if ProgrammingBlocksData.BlocksList[Value12.Type].Inputs[Key6] and ProgrammingBlocksData.BlocksList[Value12.Type].Inputs[Key6].VariableType == "Tuple" then
                for Key7, Value15 in Value13.Value do
                    if Data.Blocks[Key5].Inputs[Value15] then
                        Data.Blocks[Key5].Inputs[Value15].TupleOf = Key6
                    end
                end
            end
        end

        for Key8, Value16 in Value12.ChildBlocks do
            if not Data.Blocks[Value16] then
                warn(`Missing child block in connection: {Key5} to {Value16}`)
                warn("Deleting connection to prevent save corruption")
            else
                local ParentBlocks2 = Data.Blocks[Value16].ParentBlocks

                table.insert(ParentBlocks2, Key5)
            end
        end

        if Value12.ElseChildBlock then
            local ParentBlocks3 = Data.Blocks[Value12.ElseChildBlock].ParentBlocks

            table.insert(ParentBlocks3, Key5)
        end
    end

    return Data
end

return Callback
