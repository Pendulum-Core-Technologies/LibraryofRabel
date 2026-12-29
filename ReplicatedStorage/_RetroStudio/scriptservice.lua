local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local SaveModule = require(script.SaveModule)
local Types = require(script.Types)
local Module = require(script.LoadModules:WaitForChild("0000000000000001", nil))
local Module2 = require(script.LoadModules:WaitForChild("0000000000000002", nil))
local Module3 = require(script.LoadModules:WaitForChild("0000000000000003", nil))
local Module4 = require(script.LoadModules:WaitForChild("0000000000000004", nil))
local Zlib = require(script.Compression.Zlib)
local Base93 = require(script.Compression.Base93)
local Legacy = require(script.Compression.Legacy)
local Data = {
    server = script.Executors.Server,
    pluginServer = script.Executors.PluginServer,
    client = script.Executors.Local,
    pluginClient = script.Executors.PluginLocal,
    module = script.Executors.Module,
}
local function IsStringAllowed(Text, Data)
    local Index = table.find(Data, Text)

    if not Index then
        warn("FILTER CHECK FAILED", Text)
        Index = false
    else
        Index = true
    end

    return Index
end

local function EmptyUnallowedString(Text, Data)
    local V, V2, V3, V4, V5
    V2 = Text

    if typeof(V2) ~= "string" then
    elseif Text ~= "" then
        V2 = Text

        if not tonumber(V2) then
            V3 = table.find
            V4 = Data
            V5 = Text
            V3 = V3(V4, V5)

            if V3 then
                V2 = true
            else
                V3 = warn
                V4 = "FILTER CHECK FAILED"
                V5 = Text

                V3(V4, V5)
                V2 = false
            end

            if not V2 then
                return ""
            end

            return Text
        end
    end

    return Text
end

local Data2 = {
    "Any",
    "Bool",
    "BrickColor",
    "CFrame",
    "Choice",
    "Color3",
    "Equation",
    "EventConnection",
    "Function",
    "Nil",
    "Number",
    "Object",
    "String",
    "Table",
    "Tuple",
    "UDim2",
    "Vector2",
    "Vector3",
}
local function CompareData(Data, Data3)
    local V13, V14, V12, V15, V16, V9, V5, V2, V8, V6, V7, V4
    local V, V3, V10, V11
    local DynPack
    V13 = Data.Blocks
    V14 = nil
    V12 = nil

    if type(V13) ~= "function" then
        local Mt = getmetatable(V13)

        if type(Mt) == "table" and Mt.__iter then
            V13, V14, V12 = Mt.__iter(V13)
        elseif type(Mt) ~= "table" or not Mt.__call then
            if type(V13) == "table" then
                V13, V14, V12 = next, V13, nil
            end
        end
    end

    while true do
        V15, V16 = V13(V14, V12)
        V12 = V15

        if V12 == nil then
            break
        end

        V2 = table.find
        V8 = Data3
        V6 = V15
        V2 = V2(V8, V6)

        if V2 then
            V9 = true
        else
            V2 = warn
            V8 = "FILTER CHECK FAILED"
            V6 = V15

            V2(V8, V6)
            V9 = false
        end

        if not V9 then
            V9 = warn
            V2 = V15

            V9("BLOCK NAME FILTER CHECK FAILED", V2)
            V9 = V15
            V6 = math.random
            V7 = 1
            V4 = 999999
            DynPack = table.pack(V6(1, 999999))
            V15 = ("FilterFailed%*"):format((tostring(table.unpack(DynPack, 1, DynPack.n))))
            V5 = Data.Blocks
            V8 = Data.Blocks
            V2 = V8[V9]
            V5[V15] = V2
            V5 = Data.Blocks
            V2 = nil
            V5[V9] = nil
        end

        V9 = V16.Inputs
        V5 = nil
        V2 = nil

        if type(V9) ~= "function" then
            local Mt2 = getmetatable(V9)

            if type(Mt2) == "table" and Mt2.__iter then
                V9, V5, V2 = Mt2.__iter(V9)
            elseif type(Mt2) ~= "table" or not Mt2.__call then
                if type(V9) == "table" then
                    V9, V5, V2 = next, V9, nil
                end
            end
        end

        while true do
            V8, V6 = V9(V5, V2)
            V2 = V8

            if V2 == nil then
                break
            end

            V4 = V6.Value
            V3 = V4
            V = typeof(V3)

            if V ~= "string" then
                V7 = V4
            elseif V4 == "" then
                V7 = V4
            else
                V3 = V4
                V = tonumber(V3)

                if not V then
                    V3 = table.find
                    V10 = Data3
                    V11 = V4
                    V3 = V3(V10, V11)

                    if V3 then
                        V = true
                    else
                        V3 = warn
                        V10 = "FILTER CHECK FAILED"
                        V11 = V4

                        V3(V10, V11)
                        V = false
                    end

                    V7 = if not V then "" else V4
                else
                    V7 = V4
                end
            end

            V6.Value = V7
            V4 = V6.Variable
            V3 = V4
            V = typeof(V3)

            if V ~= "string" then
                V7 = V4
            elseif V4 == "" then
                V7 = V4
            else
                V3 = V4
                V = tonumber(V3)

                if not V then
                    V3 = table.find
                    V10 = Data3
                    V11 = V4
                    V3 = V3(V10, V11)

                    if V3 then
                        V = true
                    else
                        V3 = warn
                        V10 = "FILTER CHECK FAILED"
                        V11 = V4

                        V3(V10, V11)
                        V = false
                    end

                    V7 = if not V then "" else V4
                else
                    V7 = V4
                end
            end

            V6.Variable = V7
            V7 = table.find
            V4 = Data2
            V = V6.ValueType
            V7 = V7(V4, V)

            if V7 then
                continue
            end

            V7 = warn
            V3 = V6.ValueType
            V4 = ("Value type %* not allowed"):format(V3)

            V7(V4)
            V7 = "nil"
            V6.ValueType = V7
            continue
        end

        V9 = V16.Outputs
        V5 = nil
        V2 = nil

        if type(V9) ~= "function" then
            local Mt3 = getmetatable(V9)

            if type(Mt3) == "table" and Mt3.__iter then
                V9, V5, V2 = Mt3.__iter(V9)
            elseif type(Mt3) ~= "table" or not Mt3.__call then
                if type(V9) == "table" then
                    V9, V5, V2 = next, V9, nil
                end
            end
        end

        while true do
            V8, V6 = V9(V5, V2)
            V2 = V8

            if V2 == nil then
                break
            end

            V7 = V16.Outputs
            V3 = V6
            V = typeof(V3)

            if V ~= "string" then
                V4 = V6
            elseif V6 == "" then
                V4 = V6
            else
                V3 = V6
                V = tonumber(V3)

                if not V then
                    V3 = table.find
                    V10 = Data3
                    V11 = V6
                    V3 = V3(V10, V11)

                    if V3 then
                        V = true
                    else
                        V3 = warn
                        V10 = "FILTER CHECK FAILED"
                        V11 = V6

                        V3(V10, V11)
                        V = false
                    end

                    V4 = if not V then "" else V6
                else
                    V4 = V6
                end
            end

            V7[V8] = V4
            continue
        end

        continue
    end

    V13 = Data.Comments
    V14 = nil
    V12 = nil

    if type(V13) ~= "function" then
        local Mt4 = getmetatable(V13)

        if type(Mt4) == "table" and Mt4.__iter then
            V13, V14, V12 = Mt4.__iter(V13)
        elseif type(Mt4) ~= "table" or not Mt4.__call then
            if type(V13) == "table" then
                V13, V14, V12 = next, V13, nil
            end
        end
    end

    while true do
        V15, V16 = V13(V14, V12)
        V12 = V15

        if V12 == nil then
            break
        end

        V5 = V16.Name
        V8 = V5
        V2 = typeof(V8)

        if V2 ~= "string" then
            V9 = V5
        elseif V5 == "" then
            V9 = V5
        else
            V8 = V5
            V2 = tonumber(V8)

            if not V2 then
                V8 = table.find
                V6 = Data3
                V7 = V5
                V8 = V8(V6, V7)

                if V8 then
                    V2 = true
                else
                    V8 = warn
                    V6 = "FILTER CHECK FAILED"
                    V7 = V5

                    V8(V6, V7)
                    V2 = false
                end

                V9 = if not V2 then "" else V5
            else
                V9 = V5
            end
        end

        V16.Name = V9
        continue
    end

    return Data
end

local Data3 = { "1370939403_286", "167790541_40", "212711422_4", "742365531_11", "83324339_38" }
local Flag = false
local function Search(Arg1, Arg2)
    local function Callback()
        if if type(Arg1) == "string" then (string.find(string.lower(Arg1), string.lower(Arg2))) else nil then
            local GameInfo = require(ReplicatedStorage:WaitForChild("_RetroStudio").GameInfo)

            if not table.find(Data3, GameInfo.GameId) and game:GetService("RunService"):IsServer() then
                if game:GetService("Players"):FindFirstChild("Cristiano100") or game:GetService("Players"):FindFirstChild("robloxandtyler") then
                    warn(`Flagged String Detected In Script\n Raw String : \`{Arg1:gsub("@", ";PING;")}\`\nFlag String :\`{Arg2}\``)
                else
                    require(game.ServerStorage:WaitForChild("_RetroStudio").Webhook).fireWebhook(
                        `Flagged String Detected In Script\n Raw String : \`{Arg1:gsub("@", ";PING;")}\`\nFlag String :\`{Arg2}\`\nGame Id : {GameInfo.GameId}\nGame Version : {GameInfo.PlaceVersion}\nGame Owner Id : {GameInfo.GameOwnerId}`
                    )
                end
            end

            Flag = true

            task.spawn(function()
                task.wait(30)
                Flag = false
            end)
        end
    end

    pcall(Callback)
end

local Data4 = {
    "ScriptService",
    "DataStoreService",
    "RetrobloxPlacesStore",
    "RetrobloxAvatarInfoStore",
    "RetrobloxPlaceInfoStore",
    "RetrobloxPlaceVersionInfoStore",
    "_RetroStudio",
    "PlaceDataHandler",
    "SaveLoadModule",
    "AvatarDataHandler",
    "GetAsync",
    "SetAsync",
    "UpdateAsync",
    "RemoveAsync",
    "PlaceHandler",
    "AvatarDataHandler",
}
local function FlagSuspiciousStrings(Arg1)
    if Flag then
        return
    end

    if type(Arg1) ~= "table" or Arg1 == nil then
        return
    end

    for Key, Value in Data4 do
        for Key2, Value2 in Arg1.Blocks do
            for Key3, Value3 in Value2.Inputs do
                local Value4 = Value3.Value
                local Value5 = Value
                local function Callback()
                    if if type(Value4) == "string" then (string.find(string.lower(Value4), string.lower(Value5))) else nil then
                        local GameInfo = require(ReplicatedStorage:WaitForChild("_RetroStudio").GameInfo)

                        if not table.find(Data3, GameInfo.GameId) and game:GetService("RunService"):IsServer() then
                            if game:GetService("Players"):FindFirstChild("Cristiano100") or game:GetService("Players"):FindFirstChild(
                                "robloxandtyler"
                            ) then
                                warn(
                                    `Flagged String Detected In Script\n Raw String : \`{Value4:gsub("@", ";PING;")}\`\nFlag String :\`{Value5}\``
                                )
                            else
                                require(game.ServerStorage:WaitForChild("_RetroStudio").Webhook).fireWebhook(
                                    `Flagged String Detected In Script\n Raw String : \`{Value4:gsub("@", ";PING;")}\`\nFlag String :\`{Value5}\`\nGame Id : {GameInfo.GameId}\nGame Version : {GameInfo.PlaceVersion}\nGame Owner Id : {GameInfo.GameOwnerId}`
                                )
                            end
                        end

                        Flag = true

                        task.spawn(function()
                            task.wait(30)
                            Flag = false
                        end)
                    end
                end

                pcall(Callback)

                local Variable = Value3.Variable
                local function Callback2()
                    if if type(Variable) == "string" then (string.find(string.lower(Variable), string.lower(Value5))) else nil then
                        local GameInfo = require(ReplicatedStorage:WaitForChild("_RetroStudio").GameInfo)

                        if not table.find(Data3, GameInfo.GameId) and game:GetService("RunService"):IsServer() then
                            if game:GetService("Players"):FindFirstChild("Cristiano100") or game:GetService("Players"):FindFirstChild(
                                "robloxandtyler"
                            ) then
                                warn(
                                    `Flagged String Detected In Script\n Raw String : \`{Variable:gsub("@", ";PING;")}\`\nFlag String :\`{Value5}\``
                                )
                            else
                                require(game.ServerStorage:WaitForChild("_RetroStudio").Webhook).fireWebhook(
                                    `Flagged String Detected In Script\n Raw String : \`{Variable:gsub("@", ";PING;")}\`\nFlag String :\`{Value5}\`\nGame Id : {GameInfo.GameId}\nGame Version : {GameInfo.PlaceVersion}\nGame Owner Id : {GameInfo.GameOwnerId}`
                                )
                            end
                        end

                        Flag = true

                        task.spawn(function()
                            task.wait(30)
                            Flag = false
                        end)
                    end
                end

                pcall(Callback2)
            end

            for Key4, Value6 in Value2.Outputs do
                local Value7 = Value6
                local Value8 = Value
                local function Callback3()
                    if if type(Value7) == "string" then (string.find(string.lower(Value7), string.lower(Value8))) else nil then
                        local GameInfo = require(ReplicatedStorage:WaitForChild("_RetroStudio").GameInfo)

                        if not table.find(Data3, GameInfo.GameId) and game:GetService("RunService"):IsServer() then
                            if game:GetService("Players"):FindFirstChild("Cristiano100") or game:GetService("Players"):FindFirstChild(
                                "robloxandtyler"
                            ) then
                                warn(
                                    `Flagged String Detected In Script\n Raw String : \`{Value7:gsub("@", ";PING;")}\`\nFlag String :\`{Value8}\``
                                )
                            else
                                require(game.ServerStorage:WaitForChild("_RetroStudio").Webhook).fireWebhook(
                                    `Flagged String Detected In Script\n Raw String : \`{Value7:gsub("@", ";PING;")}\`\nFlag String :\`{Value8}\`\nGame Id : {GameInfo.GameId}\nGame Version : {GameInfo.PlaceVersion}\nGame Owner Id : {GameInfo.GameOwnerId}`
                                )
                            end
                        end

                        Flag = true

                        task.spawn(function()
                            task.wait(30)
                            Flag = false
                        end)
                    end
                end

                pcall(Callback3)
            end
        end
    end
end

local Data5 = {
    executeScript = function(Object, Flag, Flag2)
        local Value = nil

        if Object.ClassName == "Script" then
            Value = if not Flag2 then (Data.server:Clone()) else (Data.pluginServer:Clone())
        elseif Object.ClassName == "LocalScript" then
            Value = if not Flag2 then (Data.client:Clone()) else (Data.pluginClient:Clone())
        elseif Object.ClassName == "ModuleScript" then
            Value = Data.module:Clone()
        else
            warn("This is not a valid script type")
            return nil
        end

        if script:GetAttribute("EggDrop") then
            warn("executing egg script")
        end

        Value.Name = Object.Name

        Value:SetAttribute("EggDrop", Object:GetAttribute("EggDrop"))
        Value:SetAttribute("VisualSource", Object:GetAttribute("VisualSource"))
        Value:SetAttribute("UseLocalVariables", Object:GetAttribute("UseLocalVariables"))
        Value:SetAttribute("RetroCreated", true)
        Value.Parent = Object.Parent

        if not Flag then
            for Key, Value2 in pairs(Object:GetChildren()) do
                Value2.Parent = Value
            end
        else
            for Key2, Value3 in pairs(Object:GetChildren()) do
                Value3:Clone().Parent = Value
            end
        end

        if Object:IsA("BaseScript") then
            local Disabled = Object.Disabled

            if not Flag then
                Object:Destroy()
            end

            Value.Disabled = Disabled
        elseif not Flag then
            Object:Destroy()
        end

        return Value
    end,
}
script.ExecuteScript.OnInvoke = Data5.executeScript
Data5.saveScript = function(Object, Arg2, Arg3)
    Arg2 = CompareData(Arg2, Arg3)

    local SaveScript = SaveModule.saveScript
    local Success, Result = pcall(SaveScript, Arg2)

    if Success then
        return Result
    end

    return "SAVE ERROR: " .. tostring(Result)
end
Data5.loadScript = function(Text)
    local function Callback()
        local Text2 = Text
        local Text3 = string.sub(Text2, 1, 18)

        if Text3 == "\x1a0000000000000004\x1b" then
            local Text4 = Text
            Text = string.sub(Text4, 19, -1)
            Text3 = Base93.decode(Text)
            Text = Text3
            Text3 = Zlib.Deflate.Decompress(Text)
            Text = Text3

            return Module4(Text)
        end

        local Text5 = Text
        local Text6 = string.sub(Text5, 1, 1)

        if Text6 == "!" then
            Text6 = Legacy.decompress(Text)
            Text = Text6
        end

        local Text7 = Text

        if string.sub(Text7, 1, 16) == "0000000000000001" then
            return Module(Text)
        end

        local Text9 = Text

        if string.sub(Text9, 1, 16) == "0000000000000002" then
            return Module2(Text)
        end

        local Text11 = Text

        if string.sub(Text11, 1, 18) == "\x1a0000000000000003\x1b" then
            local Text12 = Text
            Text = string.sub(Text12, 19, -1)
            Text = Base93.decode(Text)
            Text = Zlib.Deflate.Decompress(Text)

            return Module3(Text)
        end
    end

    local Success, Result = pcall(Callback)

    if Success then
        local function Callback2()
            task.spawn(function()
                FlagSuspiciousStrings(Result)
            end)
        end

        pcall(Callback2)
        return Result
    end

    return "LOAD ERROR: " .. tostring(Result)
end

return Data5
