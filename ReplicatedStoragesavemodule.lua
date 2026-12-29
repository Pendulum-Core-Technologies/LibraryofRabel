local ProgrammingBlocksData = require(script.Parent:WaitForChild("ProgrammingBlocksData", nil))
local Types = require(script.Parent:WaitForChild("Types", nil))
local Zlib = require(script.Parent.Compression.Zlib)
local Base93 = require(script.Parent.Compression.Base93)
local function FormatNumberIn(Number)
    if not Number then
        return "0"
    end

    local Number2 = Number * 1000
    Number = math.round(Number2) / 1000

    local Number4 = math.floor(Number)

    if Number4 == Number then
        if Number >= 0 then
            return string.format("%X", Number)
        end

        return string.format("-%X", -Number)
    end

    local Number5 = Number * 1000 % 1000
    local Number6 = math.round(Number5)

    if Number < 0 then
        Number6 = 1000 - Number6

        local Data = {}

        table.insert(Data, "-")

        local StringFormat = string.format
        local Number7 = -Number4 - 1

        table.insert(Data, StringFormat("%X", Number7))
    else
        local Data6 = {}
        local StringFormat2 = string.format

        table.insert(Data6, StringFormat2("%X", Number4))
    end

    table.insert(nil, ".")

    local StringFormat3 = string.format

    table.insert(nil, StringFormat3("%X", Number6))
    return table.concat(nil)
end

local function FormatValueIn(Vector, Text)
    if Vector == nil then
        return ""
    end

    local TypeName = typeof(Vector)

    if Text == "String" or (Text == "Choice" or (Text == "Object" or (Text == "Table" or (Text == "Function" or (Text == "EventConnection" or Text == "Equation"))))) then
        return (tostring(Vector))
    end

    if Text == "Number" then
        if tonumber(Vector) then
            return FormatNumberIn(Vector)
        end
    end

    if Text == "Bool" and TypeName == "boolean" then
        if Vector == true then
            return "1"
        end

        if Vector == false then
            return "0"
        end
    else
        if Text == "BrickColor" and TypeName == "BrickColor" then
            return FormatNumberIn(Vector.Number)
        end

        if Text == "Color3" and TypeName == "Color3" then
            local R = Vector.R * 255
            local FormatNumberIn3 = FormatNumberIn((math.floor(R)))
            local G = Vector.G * 255
            local FormatNumberIn5 = FormatNumberIn((math.floor(G)))
            local B = Vector.B * 255

            return `{FormatNumberIn3},{FormatNumberIn5},{FormatNumberIn((math.floor(B)))}`
        end

        if Text == "Vector3" and TypeName == "Vector3" then
            return `{FormatNumberIn(Vector.X)},{FormatNumberIn(Vector.Y)},{FormatNumberIn(Vector.Z)}`
        end

        if Text == "Vector2" and TypeName == "Vector2" then
            return `{FormatNumberIn(Vector.X)},{FormatNumberIn(Vector.Y)}`
        end

        if Text == "UDim2" and TypeName == "UDim2" then
            return `{FormatNumberIn(Vector.X.Scale)},{FormatNumberIn(Vector.X.Offset)},{FormatNumberIn(Vector.Y.Scale)},{FormatNumberIn(
                Vector.Y.Offset
            )}`
        end

        if Text == "Tuple" and TypeName == "table" then
            for Key, Value in Vector do
                local Data = {}

                table.insert(Data, Value)
                if Key == #Vector then
                    continue
                end

                table.insert(Data, ",")
            end

            return table.concat({})
        end
    end

    return ""
end

local function Callback(Data)
    local V5, V23, V18, V21, V9, V7, V11, V13, V14, V4, V, V2
    local V3, V15, V12, V6, V10, V8, V16, V17, V19, V20, V22
    local DynPack
    V5 = {}
    V18 = function(Arg1, Arg2)
        local V6 = V5

        table.insert(V6, "\x1a")

        local V7 = V5

        table.insert(V7, Arg1)

        local V8 = V5

        table.insert(V8, "\x1b")

        local V9 = V5

        table.insert(V9, Arg2)
    end
    V21 = function(Arg1, Arg2)
        local V6 = V5

        table.insert(V6, "\x1a")

        local V7 = V5

        table.insert(V7, Arg1)
        for Key, Value in Arg2 do
            local V8 = V5

            table.insert(V8, "\x1b")

            local V9 = V5

            table.insert(V9, Value)
        end
    end
    V7 = V5

    table.insert(V7, "\x1a\x1a")
    V7 = V5
    V11 = "Editor"
    V9 = table.insert

    V9(V7, V11)
    V7 = Data.Editor.CameraPosition

    if V7 ~= nil then
        V13 = V7
        V11 = typeof(V13)

        if V11 ~= "Vector2" then
            V9 = ""
        else
            V4 = FormatNumberIn(V7.X)
            V2 = V7.Y
            V = FormatNumberIn(V2)
            V13 = ("%*,%*"):format(V4, V)
            V9 = V13
        end
    else
        V9 = ""
    end

    V11 = V5

    table.insert(V11, "\x1a")
    V11 = V5

    table.insert(V11, "CameraPosition")
    V11 = V5

    table.insert(V11, "\x1b")
    V11 = V5
    V13 = V9

    table.insert(V11, V13)
    V9 = FormatNumberIn(Data.Editor.CameraZoom)
    V11 = V5

    table.insert(V11, "\x1a")
    V11 = V5

    table.insert(V11, "CameraZoom")
    V11 = V5

    table.insert(V11, "\x1b")
    V11 = V5
    V13 = V9

    table.insert(V11, V13)
    V9 = Data.Blocks
    V7 = nil
    V11 = nil

    if type(V9) ~= "function" then
        local Mt = getmetatable(V9)

        if type(Mt) == "table" and Mt.__iter then
            V9, V7, V11 = Mt.__iter(V9)
        elseif type(Mt) ~= "table" or not Mt.__call then
            if type(V9) == "table" then
                V9, V7, V11 = next, V9, nil
            end
        end
    end

    while true do
        V13, V14 = V9(V7, V11)
        V11 = V13

        if V11 == nil then
            break
        end

        V4 = V14.Inputs

        if not V4 then
            continue
        end

        V4 = V14.VisualPosition

        if not V4 then
            continue
        end

        V4 = V14.ElseChildBlock

        if not V4 then
            V4 = "nil"
            V14.ElseChildBlock = V4
        end

        V = V5

        table.insert(V, "\x1a\x1a")
        V = V5

        table.insert(V, "Block")
        V4 = V14.Type
        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "Type")
        V2 = V5

        table.insert(V2, "\x1b")
        V2 = V5
        V3 = V4

        table.insert(V2, V3)
        V = V5

        table.insert(V, "\x1a")
        V = V5

        table.insert(V, "Name")
        V = V5

        table.insert(V, "\x1b")
        V = V5
        V2 = V13
        V4 = table.insert

        V4(V, V2)
        V = V14.VisualPosition

        if V ~= nil then
            V3 = V
            V2 = typeof(V3)

            if V2 ~= "Vector2" then
                V4 = ""
            else
                V12 = FormatNumberIn(V.X)
                V10 = V.Y
                V6 = FormatNumberIn(V10)
                V3 = ("%*,%*"):format(V12, V6)
                V4 = V3
            end
        else
            V4 = ""
        end

        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "VisualPosition")
        V2 = V5

        table.insert(V2, "\x1b")
        V2 = V5
        V3 = V4

        table.insert(V2, V3)
        V4 = V14.ChildBlocks
        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "ChildBlocks")
        V = V4
        V2 = nil
        V3 = nil

        if type(V) ~= "function" then
            local Mt2 = getmetatable(V)

            if type(Mt2) == "table" and Mt2.__iter then
                V, V2, V3 = Mt2.__iter(V)
            elseif type(Mt2) ~= "table" or not Mt2.__call then
                if type(V) == "table" then
                    V, V2, V3 = next, V, nil
                end
            end
        end

        while true do
            V15, V12 = V(V2, V3)
            V3 = V15

            if V3 == nil then
                break
            end

            V10 = V5

            table.insert(V10, "\x1b")
            V10 = V5
            V8 = V12
            V6 = table.insert

            V6(V10, V8)
            continue
        end

        V4 = V14.ElseChildBlock
        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "ElseChildBlock")
        V2 = V5

        table.insert(V2, "\x1b")
        V2 = V5
        V3 = V4

        table.insert(V2, V3)
        V4 = {}
        V = V14.Inputs
        V2 = nil
        V3 = nil

        if type(V) ~= "function" then
            local Mt3 = getmetatable(V)

            if type(Mt3) == "table" and Mt3.__iter then
                V, V2, V3 = Mt3.__iter(V)
            elseif type(Mt3) ~= "table" or not Mt3.__call then
                if type(V) == "table" then
                    V, V2, V3 = next, V, nil
                end
            end
        end

        while true do
            V15, V12 = V(V2, V3)
            V3 = V15

            if V3 == nil then
                break
            end

            V10 = V4
            V8 = V15

            table.insert(V10, V8)
            V6 = V12.UseVariable

            if not V6 then
                V8 = ProgrammingBlocksData.BlocksList
                V16 = V14.Type
                V6 = V8[V16].Inputs[V15]
                V10 = if not V6 then "String" else V6.VariableType

                if V10 ~= "Any" then
                    V8 = V12.TupleOf

                    if not V8 then
                        V16 = V4

                        table.insert(V16, "0")
                        V16 = V4
                        V17 = FormatValueIn
                        V19 = V12.Value
                        V20 = V10
                        DynPack = table.pack(V17(V19, V20))
                        V8 = table.insert

                        V8(V16, table.unpack(DynPack, 1, DynPack.n))
                        continue
                    end
                end

                V16 = V4
                V8 = table.insert

                V8(V16, "1")
                V16 = V4
                V19 = V12.Value
                V22 = V12.ValueType
                V20 = V22 or "String"
                DynPack = table.pack(FormatValueIn(V19, V20))

                table.insert(V16, table.unpack(DynPack, 1, DynPack.n))
                V17 = V12.ValueType
                V16 = V4
                V8 = table.insert

                V8(V16, V17)
                continue
            end

            V10 = V4

            table.insert(V10, "2")
            V16 = V12.Variable
            V8 = V16 or ""
            V10 = V4
            V6 = table.insert

            V6(V10, V8)
            continue
        end

        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "Inputs")
        V = V4
        V2 = nil
        V3 = nil

        if type(V) ~= "function" then
            local Mt4 = getmetatable(V)

            if type(Mt4) == "table" and Mt4.__iter then
                V, V2, V3 = Mt4.__iter(V)
            elseif type(Mt4) ~= "table" or not Mt4.__call then
                if type(V) == "table" then
                    V, V2, V3 = next, V, nil
                end
            end
        end

        while true do
            V15, V12 = V(V2, V3)
            V3 = V15

            if V3 == nil then
                break
            end

            V10 = V5

            table.insert(V10, "\x1b")
            V10 = V5
            V8 = V12
            V6 = table.insert

            V6(V10, V8)
            continue
        end

        V4 = {}
        V = V14.Outputs
        V2 = nil
        V3 = nil

        if type(V) ~= "function" then
            local Mt5 = getmetatable(V)

            if type(Mt5) == "table" and Mt5.__iter then
                V, V2, V3 = Mt5.__iter(V)
            elseif type(Mt5) ~= "table" or not Mt5.__call then
                if type(V) == "table" then
                    V, V2, V3 = next, V, nil
                end
            end
        end

        while true do
            V15, V12 = V(V2, V3)
            V3 = V15

            if V3 == nil then
                break
            end

            V10 = V4
            V8 = V15

            table.insert(V10, V8)
            V10 = V4
            V8 = V12
            V6 = table.insert

            V6(V10, V8)
            continue
        end

        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "Outputs")
        V = V4
        V2 = nil
        V3 = nil

        if type(V) ~= "function" then
            local Mt6 = getmetatable(V)

            if type(Mt6) == "table" and Mt6.__iter then
                V, V2, V3 = Mt6.__iter(V)
            elseif type(Mt6) ~= "table" or not Mt6.__call then
                if type(V) == "table" then
                    V, V2, V3 = next, V, nil
                end
            end
        end

        while true do
            V15, V12 = V(V2, V3)
            V3 = V15

            if V3 == nil then
                break
            end

            V10 = V5

            table.insert(V10, "\x1b")
            V10 = V5
            V8 = V12
            V6 = table.insert

            V6(V10, V8)
            continue
        end

        continue
    end

    V9 = Data.Comments
    V7 = nil
    V11 = nil

    if type(V9) ~= "function" then
        local Mt7 = getmetatable(V9)

        if type(Mt7) == "table" and Mt7.__iter then
            V9, V7, V11 = Mt7.__iter(V9)
        elseif type(Mt7) ~= "table" or not Mt7.__call then
            if type(V9) == "table" then
                V9, V7, V11 = next, V9, nil
            end
        end
    end

    while true do
        V13, V14 = V9(V7, V11)
        V11 = V13

        if V11 == nil then
            break
        end

        V = V5

        table.insert(V, "\x1a\x1a")
        V = V5
        V2 = "Comment"
        V4 = table.insert

        V4(V, V2)
        V = V14.Position

        if V ~= nil then
            V3 = V
            V2 = typeof(V3)
            V21 = V2

            if V21 ~= "Vector2" then
                V4 = ""
            else
                V15 = FormatNumberIn(V.X)
                V6 = V.Y
                V12 = FormatNumberIn(V6)
                V2 = ("%*,%*"):format(V15, V12)
                V4 = V2
            end
        else
            V4 = ""
        end

        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "Position")
        V2 = V5

        table.insert(V2, "\x1b")
        V2 = V5
        V3 = V4

        table.insert(V2, V3)
        V = V14.Size

        if V ~= nil then
            V3 = V
            V2 = typeof(V3)

            if V2 ~= "Vector2" then
                V4 = ""
            else
                V12 = FormatNumberIn(V.X)
                V10 = V.Y
                V6 = FormatNumberIn(V10)
                V3 = ("%*,%*"):format(V12, V6)
                V4 = V3
            end
        else
            V4 = ""
        end

        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "Size")
        V2 = V5

        table.insert(V2, "\x1b")
        V2 = V5
        V3 = V4

        table.insert(V2, V3)
        V = V14.Color

        if V ~= nil then
            V3 = V
            V2 = typeof(V3)

            if V2 ~= "Color3" then
                V4 = ""
            else
                V3 = "%*,%*,%*"
                V10 = V.R * 255
                V12 = FormatNumberIn((math.floor(V10)))
                V8 = V.G * 255
                V6 = FormatNumberIn((math.floor(V8)))
                V17 = V.B
                V16 = V17 * 255
                V8 = math.floor(V16)
                V10 = FormatNumberIn(V8)
                V3 = V3:format(V12, V6, V10)
                V4 = V3
            end
        else
            V4 = ""
        end

        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "Color")
        V2 = V5

        table.insert(V2, "\x1b")
        V2 = V5
        V3 = V4

        table.insert(V2, V3)
        V4 = V14.Name
        V2 = V5

        table.insert(V2, "\x1a")
        V2 = V5

        table.insert(V2, "Name")
        V2 = V5

        table.insert(V2, "\x1b")
        V2 = V5
        V3 = V4
        V = table.insert

        V(V2, V3)
        continue
    end

    V9 = table.concat
    V7 = V5
    V9 = V9(V7)
    V18 = V9
    V9 = Zlib.Deflate.Compress
    V7 = V18
    V11 = { level = 6, strategy = "dynamic" }
    V9 = V9(V7, V11)
    V18 = V9
    V9 = Base93.encode
    V7 = V18
    V9 = V9(V7)

    return (("\x1a0000000000000004\x1b%*"):format(V9))
end

return { saveScript = Callback }
