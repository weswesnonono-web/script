-- ============================================================
--   CLOUD SERVICES XD  V13  //  BLACK STORM  //  GLASS EDITION
--   Discord  : discord.gg/cloudservices
--   Instagram: @cloudservices
--   Toggle   : INSERT
--   NEW: Name Bubble System - Visible for ALL players!
-- ============================================================

local UIS         = game:GetService("UserInputService")
local TweenSvc    = game:GetService("TweenService")
local Players     = game:GetService("Players")
local RunSvc      = game:GetService("RunService")
local Lighting    = game:GetService("Lighting")
local RepStorage  = game:GetService("ReplicatedStorage")
local WS          = game:GetService("Workspace")
local LP          = Players.LocalPlayer
local Mouse       = LP:GetMouse()
local Cam         = WS.CurrentCamera

-- ============================================================
--  SETTINGS
-- ============================================================
_G.CloudServices = {
    Lang        = "EN",
    -- Combat
    AimbotOn    = false, AimbotFOV = 150, AimbotSmooth = 5,
    AimbotPart  = "Head", AimbotKey = Enum.KeyCode.E, AimbotFOVViz = false,
    SilentAim   = false, TeamCheck = false,
    -- Movement
    FlyOn       = false, FlySpeed = 50,
    WalkSpeed   = 16, JumpPower = 50,
    Noclip      = false, InfJump = false, AntiVoid = false, BunnyHop = false,
    -- Visuals / ESP
    ESPOn       = false, ESPHighlight = true, ESPBoxes = false,
    ESPNames    = true, ESPHealth = false, ESPDist = 1000, ESPOpacity = 0.5,
    FullBright  = false, NoFog = false, Tracers = false,
    -- Combat extras
    HitboxOn    = false, HitboxSize = 10, HitboxTransp = 0.85,
    ReachOn     = false, ReachSize = 15,
    -- World
    LightAll    = false, NightMode  = false,
    -- Misc
    SpinBot     = false, ClickTP = false, AutoClicker = false,
    AntiAFK     = false, ChatSpam = false,
    ChatMsg     = "discord.gg/cloudservices", ChatDelay = 3,
    HideGuis    = false,
    -- UI
    Particles   = true,
    -- NAME BUBBLE SYSTEM
    NameBubbleOn    = false,
    NameBubbleStyle = 1,
    NameBubbleColor = Color3.fromRGB(160, 0, 255),
    NameBubbleColor2 = Color3.fromRGB(255, 0, 128),
    NameBubbleText  = "",
    NameBubbleShowForAll = true,
}

-- ============================================================
--  NAME BUBBLE STYLES
-- ============================================================
local BubbleStyles = {
    [1] = { name = "Classic", bgStyle = "solid", bgTransparency = 0.2, gradient = false, cornerRadius = 12, textSize = 18, textFont = Enum.Font.GothamBold, shadow = true, glow = false },
    [2] = { name = "Neon", bgStyle = "solid", bgTransparency = 0.3, gradient = false, cornerRadius = 10, textSize = 18, textFont = Enum.Font.GothamBold, shadow = false, glow = true, glowIntensity = 0.8 },
    [3] = { name = "Glass", bgStyle = "blur", bgTransparency = 0.5, gradient = true, cornerRadius = 14, textSize = 17, textFont = Enum.Font.GothamSemibold, shadow = true, glow = false },
    [4] = { name = "Dark", bgStyle = "solid", bgTransparency = 0.1, gradient = false, cornerRadius = 8, textSize = 19, textFont = Enum.Font.GothamBlack, shadow = false, glow = false },
    [5] = { name = "Gradient", bgStyle = "solid", bgTransparency = 0.25, gradient = true, cornerRadius = 12, textSize = 18, textFont = Enum.Font.GothamBold, shadow = true, glow = false },
    [6] = { name = "Outline", bgStyle = "transparent", bgTransparency = 0.85, gradient = false, cornerRadius = 12, textSize = 18, textFont = Enum.Font.GothamBold, shadow = false, glow = false, strokeThickness = 2 },
    [7] = { name = "Minimal", bgStyle = "solid", bgTransparency = 0.7, gradient = false, cornerRadius = 6, textSize = 16, textFont = Enum.Font.Gotham, shadow = false, glow = false },
    [8] = { name = "Retro", bgStyle = "solid", bgTransparency = 0.15, gradient = false, cornerRadius = 4, textSize = 20, textFont = Enum.Font.Code, shadow = true, glow = false },
    [9] = { name = "Gaming", bgStyle = "solid", bgTransparency = 0.3, gradient = true, cornerRadius = 16, textSize = 18, textFont = Enum.Font.GothamBold, shadow = true, glow = true, glowIntensity = 0.5 },
    [10] = { name = "Premium", bgStyle = "solid", bgTransparency = 0.35, gradient = true, cornerRadius = 20, textSize = 19, textFont = Enum.Font.GothamBlack, shadow = true, glow = true, glowIntensity = 0.6 },
}

-- ============================================================
--  TRANSLATIONS (ENGLISH ONLY)
-- ============================================================
local T = {
    EN = {
        title="CLOUD SERVICES XD", ver="V13  //  BLACK STORM",
        tab_Combat="Combat", tab_Move="Movement", tab_Vis="Visuals",
        tab_Players="Players", tab_World="World",
        tab_Misc="Misc", tab_Settings="Settings",
        s_aimbot="AIMBOT", s_extra_combat="COMBAT EXTRA",
        s_speed="SPEED", s_abilities="ABILITIES", s_fly="FLY",
        s_esp="ESP", s_env="ENVIRONMENT",
        s_actions="ACTIONS", s_tools="TOOLS",
        s_world_ctrl="WORLD CONTROL", s_position="POSITION",
        s_move_tricks="TRICKS", s_automation="AUTOMATION",
        s_chat="CHAT", s_ui_sec="UI",
        s_appearance="APPEARANCE", s_lang_sec="LANGUAGE", s_server="SERVER",
        s_name_bubble="NAME BUBBLE",
        name_bubble="Show Name Bubble",
        name_bubble_style="Bubble Style",
        name_bubble_color="Primary Color",
        name_bubble_color2="Secondary Color",
        name_bubble_text="Custom Text",
        name_bubble_visible="Visible for All",
        style_classic="Classic", style_neon="Neon", style_glass="Glass",
        style_dark="Dark", style_gradient="Gradient", style_outline="Outline",
        style_minimal="Minimal", style_retro="Retro", style_gaming="Gaming",
        style_premium="Premium",
        aimbot="Aimbot", show_fov="Show FOV", silent_aim="Silent Aim",
        team_check="Team Check", aimbot_key="Aimbot Key",
        target_part="Target Part", head="Head", torso="Torso",
        fov_size="FOV Size", smoothness="Smoothness",
        hitbox="Expanded Hitbox", hitbox_size="Hitbox Size",
        hitbox_transp="Hitbox Transparency",
        reach="Reach (Tool)", reach_size="Reach Size",
        reset_reach="Reset Reach",
        fly="Fly (WASD)", fly_speed="Fly Speed",
        walk_speed="Walk Speed", jump_power="Jump Power",
        noclip="Noclip", inf_jump="Infinite Jump",
        anti_void="Anti Void", bunny="Bunny Hop",
        esp="ESP", highlights="Highlights", boxes="Boxes",
        names="Name Tags", health_bar="Health Bar",
        esp_dist="ESP Distance", esp_opacity="ESP Opacity",
        fullbright="Full Bright", no_fog="No Fog", tracers="Tracers",
        refresh="Refresh List", fling="Fling Player",
        tp_to="Teleport To", spectate="Spectate",
        bring="Bring Player", copy_name="Copy Name",
        invisible="Invisible (Server)", search_player="Search player...",
        give_tools="GIVE ALL TOOLS",
        freeze="Freeze Parts", unfreeze="Unfreeze All",
        light_world="Light Up World", night_mode="Night Mode",
        del_npcs="Delete NPCs",
        save_pos="Save Position", load_pos="Load Position",
        del_click="Delete by Click",
        spin="Spin Bot", click_tp="Click TP (Ctrl+Click)",
        auto_click="Auto Clicker", anti_afk="Anti AFK",
        chat_spam="Chat Spam", hide_gui="Hide GUIs",
        particles="Particle Effect", language="Language",
        spanish="Spanish", english="English",
        rejoin="Rejoin Server", destroy_ui="Destroy UI",
        n_tools="Got %d tools!",
        n_frozen="%d parts frozen!", n_unfrozen="%d parts unfrozen!",
        n_lit="World lit up!", n_unlit="Lights removed!",
        n_night="Night Mode ON!", n_day="Day Mode ON!",
        n_npcs="%d NPCs deleted!",
        n_save="Position saved!", n_load="Position loaded!",
        n_no_save="No position saved!",
        n_no_sel="No player selected!",
        n_selected="Selected: %s", n_tp="Teleported to %s",
        n_spec="Spectating %s", n_unspec="Stopped spectating",
        n_bring="Brought %s", n_copy="Copied: %s",
        n_loaded="Cloud Services V13 loaded!", n_lang="Language changed!",
        n_reach_reset="Reach reset!",
        n_bubble_on="Name bubble activated!",
        n_bubble_off="Name bubble deactivated!",
        n_bubble_style="Style changed to: %s",
        n_bubble_color="Color updated!",
    }
}

local function L(k, ...)
    local s = (T[_G.CloudServices.Lang] or T.EN)[k] or k
    if select("#",...) > 0 then s = s:format(...) end
    return s
end

-- ============================================================
--  SCREEN GUI
-- ============================================================
local SG = Instance.new("ScreenGui")
SG.Name = "CloudServicesV13" SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling SG.IgnoreGuiInset = true
pcall(function() SG.Parent = game:GetService("CoreGui") end)
if not SG.Parent then SG.Parent = LP:WaitForChild("PlayerGui") end

-- ============================================================
--  NOTIFICATIONS
-- ============================================================
local notifCount = 0
local function Notif(text, dur)
    dur = dur or 3
    notifCount = notifCount + 1
    local slot = notifCount
    local N = Instance.new("Frame", SG)
    N.Size = UDim2.new(0,268,0,40)
    N.Position = UDim2.new(1,-282,1,-(56 + (slot-1)*46))
    N.BackgroundColor3 = Color3.fromRGB(10,10,12)
    N.BackgroundTransparency = 0.12
    N.BorderSizePixel = 0 N.ZIndex = 30
    Instance.new("UICorner", N).CornerRadius = UDim.new(0,7)
    local NS = Instance.new("UIStroke", N)
    NS.Color = Color3.fromRGB(160,0,255) NS.Thickness = 1 NS.Transparency = 0.3
    local NL = Instance.new("TextLabel", N)
    NL.Size = UDim2.new(1,-12,1,0) NL.Position = UDim2.new(0,8,0,0)
    NL.BackgroundTransparency = 1 NL.Font = Enum.Font.GothamBold
    NL.Text = text NL.TextColor3 = Color3.new(1,1,1) NL.TextSize = 11
    NL.TextXAlignment = Enum.TextXAlignment.Left NL.TextWrapped = true NL.ZIndex = 31
    task.delay(dur, function()
        TweenSvc:Create(N,TweenInfo.new(0.3),{BackgroundTransparency=1}):Play()
        TweenSvc:Create(NS,TweenInfo.new(0.3),{Transparency=1}):Play()
        TweenSvc:Create(NL,TweenInfo.new(0.3),{TextTransparency=1}):Play()
        task.delay(0.35,function() N:Destroy() notifCount=math.max(0,notifCount-1) end)
    end)
end

-- ============================================================
--  LIVE TRANSLATION REGISTRY
-- ============================================================
local Reg = {}
local function RegAdd(el, fn) table.insert(Reg,{el,fn}) end
local function UpdateLang()
    for _,r in ipairs(Reg) do
        local el,fn = r[1],r[2]
        if el and el.Parent then
            local ok,txt = pcall(fn)
            if ok and (el:IsA("TextLabel") or el:IsA("TextButton")) then el.Text = txt end
        end
    end
end

-- ============================================================
--  MAIN FRAME (glass)
-- ============================================================
local MF = Instance.new("Frame", SG)
MF.Name = "Main"
MF.Size = UDim2.new(0,860,0,640)
MF.Position = UDim2.new(0.5,-430,0.5,-320)
MF.BackgroundColor3 = Color3.fromRGB(9,9,11)
MF.BackgroundTransparency = 0.14
MF.BorderSizePixel = 0
MF.ClipsDescendants = true
Instance.new("UICorner",MF).CornerRadius = UDim.new(0,12)

local Rim = Instance.new("UIStroke",MF)
Rim.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Rim.Color = Color3.fromRGB(160,0,255) Rim.Thickness = 1.6 Rim.Transparency = 0.35

local Sh = Instance.new("Frame",MF)
Sh.Size = UDim2.new(0.78,0,0,1) Sh.Position = UDim2.new(0.11,0,0,1)
Sh.BackgroundColor3 = Color3.fromRGB(180,80,255) Sh.BackgroundTransparency = 0.42
Sh.BorderSizePixel = 0 Sh.ZIndex = 5

local rt = 0
RunSvc.RenderStepped:Connect(function(dt)
    rt += dt
    Rim.Transparency = 0.18 + math.sin(rt*1.6)*0.18
    Rim.Color = Color3.fromHSV(0.76 + math.sin(rt*0.5)*0.04, 1, 1)
end)

-- ============================================================
--  TOP BAR
-- ============================================================
local TB = Instance.new("Frame",MF)
TB.Size = UDim2.new(1,0,0,40) TB.BackgroundColor3 = Color3.fromRGB(6,6,8)
TB.BackgroundTransparency = 0.2 TB.BorderSizePixel = 0 TB.ZIndex = 4
Instance.new("UICorner",TB).CornerRadius = UDim.new(0,12)

local TBF = Instance.new("Frame",TB)
TBF.Size = UDim2.new(1,0,0,12) TBF.Position = UDim2.new(0,0,1,-12)
TBF.BackgroundColor3 = Color3.fromRGB(6,6,8) TBF.BackgroundTransparency = 0.2
TBF.BorderSizePixel = 0 TBF.ZIndex = 4

local TBSep = Instance.new("Frame",MF)
TBSep.Size = UDim2.new(1,0,0,1) TBSep.Position = UDim2.new(0,0,0,40)
TBSep.BackgroundColor3 = Color3.fromRGB(160,0,255) TBSep.BackgroundTransparency = 0.45
TBSep.BorderSizePixel = 0 TBSep.ZIndex = 5

local TitleL = Instance.new("TextLabel",TB)
TitleL.Size = UDim2.new(0,140,1,0) TitleL.Position = UDim2.new(0,12,0,0)
TitleL.BackgroundTransparency = 1 TitleL.Font = Enum.Font.GothamBlack
TitleL.Text = "CLOUD SERVICES XD" TitleL.TextColor3 = Color3.fromRGB(200,80,255) TitleL.TextSize = 16
TitleL.TextXAlignment = Enum.TextXAlignment.Left TitleL.ZIndex = 5

local tt = 0
RunSvc.RenderStepped:Connect(function(dt)
    tt += dt
    TitleL.TextColor3 = Color3.fromHSV(0.77 + math.sin(tt*1.2)*0.04, 1, 1)
end)

local VerL = Instance.new("TextLabel",TB)
VerL.Size = UDim2.new(0,190,1,0) VerL.Position = UDim2.new(0,132,0,0)
VerL.BackgroundTransparency = 1 VerL.Font = Enum.Font.Gotham
VerL.Text = "V13  //  BLACK STORM" VerL.TextColor3 = Color3.fromRGB(105,105,115) VerL.TextSize = 11
VerL.TextXAlignment = Enum.TextXAlignment.Left VerL.ZIndex = 5

local function TopBtn(lbl,ox,fn)
    local B = Instance.new("TextButton",TB)
    B.Size = UDim2.new(0,28,0,24) B.Position = UDim2.new(1,ox,0.5,-12)
    B.BackgroundColor3 = Color3.fromRGB(24,24,28) B.BackgroundTransparency = 0.28
    B.Text = lbl B.TextColor3 = Color3.fromRGB(155,155,165) B.Font = Enum.Font.GothamBold B.TextSize = 12
    B.AutoButtonColor = false B.ZIndex = 6
    Instance.new("UICorner",B).CornerRadius = UDim.new(0,5)
    B.MouseEnter:Connect(function() TweenSvc:Create(B,TweenInfo.new(0.12),{BackgroundTransparency=0,TextColor3=Color3.new(1,1,1)}):Play() end)
    B.MouseLeave:Connect(function() TweenSvc:Create(B,TweenInfo.new(0.12),{BackgroundTransparency=0.28,TextColor3=Color3.fromRGB(155,155,165)}):Play() end)
    B.MouseButton1Click:Connect(fn)
end
local minimized = false
TopBtn("-",-68,function()
    minimized = not minimized
    TweenSvc:Create(MF,TweenInfo.new(0.28,Enum.EasingStyle.Quart),{
        Size = minimized and UDim2.new(0,860,0,40) or UDim2.new(0,860,0,640)
    }):Play()
end)
TopBtn("x",-34,function()
    TweenSvc:Create(MF,TweenInfo.new(0.22,Enum.EasingStyle.Quart),{
        BackgroundTransparency=1, Size=UDim2.new(0,860,0,0)
    }):Play()
    task.delay(0.25,function() MF.Visible=false end)
end)

-- ============================================================
--  SIDEBAR
-- ============================================================
local SB = Instance.new("Frame",MF)
SB.Size = UDim2.new(0,148,1,-40) SB.Position = UDim2.new(0,0,0,40)
SB.BackgroundColor3 = Color3.fromRGB(5,5,7) SB.BackgroundTransparency = 0.26
SB.BorderSizePixel = 0 SB.ZIndex = 3

local SBLine = Instance.new("Frame",SB)
SBLine.Size = UDim2.new(0,1,1,0) SBLine.Position = UDim2.new(1,-1,0,0)
SBLine.BackgroundColor3 = Color3.fromRGB(160,0,255) SBLine.BackgroundTransparency = 0.5
SBLine.BorderSizePixel = 0 SBLine.ZIndex = 4

local TabScroll = Instance.new("ScrollingFrame",SB)
TabScroll.Position = UDim2.new(0,0,0,8) TabScroll.Size = UDim2.new(1,0,1,-70)
TabScroll.BackgroundTransparency = 1 TabScroll.ScrollBarThickness = 0 TabScroll.ZIndex = 4
local TabL = Instance.new("UIListLayout",TabScroll)
TabL.HorizontalAlignment = Enum.HorizontalAlignment.Center TabL.Padding = UDim.new(0,4)

-- ============================================================
--  SOCIAL BUTTONS
-- ============================================================
local SocDiv = Instance.new("Frame",SB)
SocDiv.Size = UDim2.new(0.82,0,0,1) SocDiv.Position = UDim2.new(0.09,0,1,-62)
SocDiv.BackgroundColor3 = Color3.new(1,1,1) SocDiv.BackgroundTransparency = 0.82
SocDiv.BorderSizePixel = 0 SocDiv.ZIndex = 5

local SocF = Instance.new("Frame",SB)
SocF.Size = UDim2.new(1,0,0,54) SocF.Position = UDim2.new(0,0,1,-56)
SocF.BackgroundTransparency = 1 SocF.ZIndex = 5

local SocRow = Instance.new("Frame",SocF)
SocRow.Size = UDim2.new(0,90,0,34) SocRow.Position = UDim2.new(0.5,-45,0.5,-17)
SocRow.BackgroundTransparency = 1 SocRow.ZIndex = 5

local SocLayout = Instance.new("UIListLayout",SocRow)
SocLayout.FillDirection = Enum.FillDirection.Horizontal
SocLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SocLayout.VerticalAlignment = Enum.VerticalAlignment.Center
SocLayout.Padding = UDim.new(0,8)

local function SocBtn(lbl,onClick)
    local B = Instance.new("TextButton",SocRow)
    B.Size = UDim2.new(0,38,0,30) B.BackgroundColor3 = Color3.fromRGB(16,16,20)
    B.BackgroundTransparency = 0.22 B.Font = Enum.Font.GothamBlack
    B.TextSize = 10 B.Text = lbl B.TextColor3 = Color3.fromRGB(175,175,185)
    B.AutoButtonColor = false B.ZIndex = 6
    Instance.new("UICorner",B).CornerRadius = UDim.new(0,7)
    local BS = Instance.new("UIStroke",B) BS.Color = Color3.new(1,1,1) BS.Thickness = 1 BS.Transparency = 0.74
    B.MouseEnter:Connect(function()
        TweenSvc:Create(B,TweenInfo.new(0.13),{BackgroundTransparency=0,TextColor3=Color3.new(1,1,1)}):Play()
        TweenSvc:Create(BS,TweenInfo.new(0.13),{Transparency=0.28}):Play()
    end)
    B.MouseLeave:Connect(function()
        TweenSvc:Create(B,TweenInfo.new(0.13),{BackgroundTransparency=0.22,TextColor3=Color3.fromRGB(175,175,185)}):Play()
        TweenSvc:Create(BS,TweenInfo.new(0.13),{Transparency=0.74}):Play()
    end)
    B.MouseButton1Click:Connect(onClick)
end

SocBtn("DC",function()
    pcall(function() game:GetService("GuiService"):OpenBrowserWindow("https://discord.gg/cloudservices") end)
    pcall(function() setclipboard("discord.gg/cloudservices") end)
    Notif("Discord: discord.gg/cloudservices",3)
end)
SocBtn("IG",function()
    pcall(function() game:GetService("GuiService"):OpenBrowserWindow("https://www.instagram.com/cloudservices") end)
    pcall(function() setclipboard("instagram.com/cloudservices") end)
    Notif("Instagram: @cloudservices",3)
end)

-- ============================================================
--  PAGE CONTAINER
-- ============================================================
local PC = Instance.new("Frame",MF)
PC.Size = UDim2.new(1,-156,1,-48) PC.Position = UDim2.new(0,152,0,44)
PC.BackgroundTransparency = 1 PC.ZIndex = 3

local Pages = {}
local function CreatePage(key)
    local P = Instance.new("ScrollingFrame",PC)
    P.Name = key P.Size = UDim2.new(1,0,1,0) P.BackgroundTransparency = 1
    P.Visible = false P.CanvasSize = UDim2.new(0,0,0,0)
    P.ScrollBarThickness = 2
    P.ScrollBarImageColor3 = Color3.fromRGB(90,90,105)
    P.ScrollBarImageTransparency = 0.45 P.ZIndex = 3
    local Lay = Instance.new("UIListLayout",P)
    Lay.Padding = UDim.new(0,5) Lay.SortOrder = Enum.SortOrder.LayoutOrder
    local Pad = Instance.new("UIPadding",P)
    Pad.PaddingTop = UDim.new(0,4) Pad.PaddingBottom = UDim.new(0,8)
    Pad.PaddingLeft = UDim.new(0,4) Pad.PaddingRight = UDim.new(0,6)
    Lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        P.CanvasSize = UDim2.new(0,0,0,Lay.AbsoluteContentSize.Y+16)
    end)
    Pages[key] = P

    local Btn = Instance.new("TextButton",TabScroll)
    Btn.Size = UDim2.new(0.9,0,0,34) Btn.BackgroundColor3 = Color3.fromRGB(14,14,17)
    Btn.BackgroundTransparency = 0.28 Btn.Font = Enum.Font.GothamBold
    Btn.TextColor3 = Color3.fromRGB(100,100,112) Btn.TextSize = 12
    Btn.AutoButtonColor = false Btn.ZIndex = 5
    Instance.new("UICorner",Btn).CornerRadius = UDim.new(0,7)
    local BStr = Instance.new("UIStroke",Btn) BStr.Color = Color3.fromRGB(34,34,40) BStr.Thickness = 1
    local Acc = Instance.new("Frame",Btn)
    Acc.Size = UDim2.new(0,2,0.48,0) Acc.Position = UDim2.new(0,5,0.26,0)
    Acc.BackgroundColor3 = Color3.new(1,1,1) Acc.BackgroundTransparency = 1
    Acc.BorderSizePixel = 0 Acc.ZIndex = 6
    Instance.new("UICorner",Acc).CornerRadius = UDim.new(1,0)
    local Pad2 = Instance.new("UIPadding",Btn) Pad2.PaddingLeft = UDim.new(0,15)

    Btn.Text = L("tab_"..key)
    RegAdd(Btn, function() return L("tab_"..key) end)

    Btn.MouseButton1Click:Connect(function()
        for _,p in pairs(Pages) do p.Visible = false end
        P.Visible = true
        for _,b in pairs(TabScroll:GetChildren()) do
            if b:IsA("TextButton") then
                local a = b:FindFirstChildOfClass("Frame")
                local s = b:FindFirstChildOfClass("UIStroke")
                TweenSvc:Create(b,TweenInfo.new(0.17),{TextColor3=Color3.fromRGB(100,100,112),BackgroundTransparency=0.28}):Play()
                if a then TweenSvc:Create(a,TweenInfo.new(0.17),{BackgroundTransparency=1,BackgroundColor3=Color3.fromRGB(160,0,255)}):Play() end
                if s then TweenSvc:Create(s,TweenInfo.new(0.17),{Color=Color3.fromRGB(34,34,40)}):Play() end
            end
        end
        TweenSvc:Create(Btn,TweenInfo.new(0.17),{TextColor3=Color3.fromRGB(210,100,255),BackgroundTransparency=0.08}):Play()
        TweenSvc:Create(Acc,TweenInfo.new(0.17),{BackgroundTransparency=0,BackgroundColor3=Color3.fromRGB(180,0,255)}):Play()
        BStr.Color = Color3.fromRGB(160,0,255)
    end)
    Btn.MouseEnter:Connect(function()
        TweenSvc:Create(Btn,TweenInfo.new(0.13),{BackgroundTransparency=0.14,TextColor3=Color3.fromRGB(200,140,255)}):Play()
    end)
    Btn.MouseLeave:Connect(function()
        if Btn.TextColor3 ~= Color3.fromRGB(210,100,255) then
            TweenSvc:Create(Btn,TweenInfo.new(0.13),{BackgroundTransparency=0.28,TextColor3=Color3.fromRGB(100,100,112)}):Play()
        end
    end)
    return P
end

-- ============================================================
--  COMPONENT HELPERS
-- ============================================================
local function Sec(parent, key)
    local F = Instance.new("Frame",parent)
    F.Size = UDim2.new(1,0,0,22) F.BackgroundTransparency = 1
    local Line = Instance.new("Frame",F)
    Line.Size = UDim2.new(1,-4,0,1) Line.Position = UDim2.new(0,0,1,-1)
    Line.BackgroundColor3 = Color3.fromRGB(140,0,220) Line.BackgroundTransparency = 0.6
    Line.BorderSizePixel = 0 Line.ZIndex = 4
    local Lbl = Instance.new("TextLabel",F)
    Lbl.Size = UDim2.new(1,-4,1,0) Lbl.BackgroundTransparency = 1
    Lbl.Font = Enum.Font.GothamBlack Lbl.TextColor3 = Color3.fromRGB(185,80,255)
    Lbl.TextSize = 10 Lbl.TextXAlignment = Enum.TextXAlignment.Left Lbl.ZIndex = 4
    Lbl.Text = L(key)
    RegAdd(Lbl,function() return L(key) end)
end

local function Toggle(parent, key, cb, default)
    local on = default or false
    local F = Instance.new("Frame",parent)
    F.Size = UDim2.new(1,0,0,44) F.BackgroundColor3 = Color3.fromRGB(11,11,14)
    F.BackgroundTransparency = 0.18 F.BorderSizePixel = 0 F.ZIndex = 4
    Instance.new("UICorner",F).CornerRadius = UDim.new(0,8)
    local FS = Instance.new("UIStroke",F)
    FS.Color = on and Color3.fromRGB(180,0,255) or Color3.fromRGB(34,34,40)
    FS.Thickness = 1 FS.Transparency = on and 0.3 or 0

    local Lbl = Instance.new("TextLabel",F)
    Lbl.Position = UDim2.new(0,10,0,0) Lbl.Size = UDim2.new(1,-64,1,0)
    Lbl.BackgroundTransparency = 1 Lbl.Font = Enum.Font.Gotham
    Lbl.TextColor3 = Color3.new(1,1,1) Lbl.TextSize = 12
    Lbl.TextXAlignment = Enum.TextXAlignment.Left Lbl.ZIndex = 5
    Lbl.Text = L(key) RegAdd(Lbl,function() return L(key) end)

    local Pill = Instance.new("TextButton",F)
    Pill.Position = UDim2.new(1,-50,0.5,-10) Pill.Size = UDim2.new(0,40,0,20)
    Pill.BackgroundColor3 = on and Color3.fromRGB(160,0,255) or Color3.fromRGB(28,28,34)
    Pill.Text="" Pill.AutoButtonColor=false Pill.ZIndex=6
    Instance.new("UICorner",Pill).CornerRadius = UDim.new(1,0)

    local Knob = Instance.new("Frame",Pill)
    Knob.Size = UDim2.new(0,14,0,14)
    Knob.Position = on and UDim2.new(1,-17,0.5,-7) or UDim2.new(0,3,0.5,-7)
    Knob.BackgroundColor3 = Color3.new(1,1,1) Knob.BorderSizePixel=0 Knob.ZIndex=7
    Instance.new("UICorner",Knob).CornerRadius = UDim.new(1,0)

    Pill.MouseButton1Click:Connect(function()
        on = not on
        TweenSvc:Create(Pill,TweenInfo.new(0.22,Enum.EasingStyle.Back),{
            BackgroundColor3 = on and Color3.fromRGB(160,0,255) or Color3.fromRGB(28,28,34)
        }):Play()
        TweenSvc:Create(Knob,TweenInfo.new(0.22,Enum.EasingStyle.Back),{
            Position = on and UDim2.new(1,-17,0.5,-7) or UDim2.new(0,3,0.5,-7)
        }):Play()
        FS.Color = on and Color3.fromRGB(180,0,255) or Color3.fromRGB(34,34,40)
        FS.Transparency = on and 0.3 or 0
        if cb then cb(on) end
    end)
end

local function Slider(parent, key, mn, mx, def, cb)
    local F = Instance.new("Frame",parent)
    F.Size = UDim2.new(1,0,0,52) F.BackgroundColor3 = Color3.fromRGB(11,11,14)
    F.BackgroundTransparency = 0.18 F.BorderSizePixel = 0 F.ZIndex = 4
    Instance.new("UICorner",F).CornerRadius = UDim.new(0,8)
    Instance.new("UIStroke",F).Color = Color3.fromRGB(34,34,40)

    local Lbl = Instance.new("TextLabel",F)
    Lbl.Position = UDim2.new(0,10,0,5) Lbl.Size = UDim2.new(1,-14,0,18)
    Lbl.BackgroundTransparency=1 Lbl.Font=Enum.Font.Gotham
    Lbl.TextColor3=Color3.new(1,1,1) Lbl.TextSize=12
    Lbl.TextXAlignment=Enum.TextXAlignment.Left Lbl.ZIndex=5
    Lbl.Text = L(key)..": "..def

    local Track = Instance.new("Frame",F)
    Track.Position = UDim2.new(0,10,0,32) Track.Size = UDim2.new(1,-20,0,4)
    Track.BackgroundColor3 = Color3.fromRGB(32,32,38) Track.BorderSizePixel=0 Track.ZIndex=5
    Instance.new("UICorner",Track).CornerRadius = UDim.new(1,0)

    local Fill = Instance.new("Frame",Track)
    Fill.Size = UDim2.new((def-mn)/(mx-mn),0,1,0)
    Fill.BackgroundColor3 = Color3.fromRGB(160,0,255) Fill.BorderSizePixel=0 Fill.ZIndex=6
    Instance.new("UICorner",Fill).CornerRadius = UDim.new(1,0)

    local Knob = Instance.new("Frame",Fill)
    Knob.Size = UDim2.new(0,13,0,13) Knob.Position = UDim2.new(1,-7,0.5,-7)
    Knob.BackgroundColor3 = Color3.fromRGB(220,140,255) Knob.BorderSizePixel=0 Knob.ZIndex=7
    Instance.new("UICorner",Knob).CornerRadius = UDim.new(1,0)

    RegAdd(Lbl,function()
        local v = math.floor(mn+(mx-mn)*Fill.Size.X.Scale)
        return L(key)..": "..v
    end)

    local drag=false
    local function Upd(inp)
        local p=math.clamp((inp.Position.X-Track.AbsolutePosition.X)/Track.AbsoluteSize.X,0,1)
        Fill.Size=UDim2.new(p,0,1,0)
        local v=math.floor(mn+(mx-mn)*p)
        Lbl.Text=L(key)..": "..v
        if cb then cb(v) end
    end
    Track.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true Upd(i) end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end end)
    UIS.InputChanged:Connect(function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then Upd(i) end end)
end

local function Btn(parent, key, cb, ovr)
    local B = Instance.new("TextButton",parent)
    B.Size = UDim2.new(1,0,0,38) B.BackgroundColor3 = Color3.fromRGB(15,15,18)
    B.BackgroundTransparency = 0.18 B.Font = Enum.Font.GothamBold
    B.TextColor3 = Color3.new(1,1,1) B.TextSize = 12 B.AutoButtonColor=false B.ZIndex=4
    B.Text = ovr or L(key)
    Instance.new("UICorner",B).CornerRadius = UDim.new(0,8)
    local BS = Instance.new("UIStroke",B) BS.Color=Color3.fromRGB(44,44,52) BS.Thickness=1
    if not ovr then RegAdd(B,function() return L(key) end) end
    B.MouseEnter:Connect(function()
        TweenSvc:Create(B,TweenInfo.new(0.12),{BackgroundTransparency=0,BackgroundColor3=Color3.fromRGB(40,10,55)}):Play()
        TweenSvc:Create(BS,TweenInfo.new(0.12),{Color=Color3.fromRGB(160,0,255)}):Play()
    end)
    B.MouseLeave:Connect(function()
        TweenSvc:Create(B,TweenInfo.new(0.12),{BackgroundTransparency=0.18,BackgroundColor3=Color3.fromRGB(15,15,18)}):Play()
        TweenSvc:Create(BS,TweenInfo.new(0.12),{Color=Color3.fromRGB(44,44,52)}):Play()
    end)
    B.MouseButton1Down:Connect(function() TweenSvc:Create(B,TweenInfo.new(0.07),{BackgroundColor3=Color3.fromRGB(80,0,120)}):Play() end)
    B.MouseButton1Up:Connect(function() TweenSvc:Create(B,TweenInfo.new(0.07),{BackgroundColor3=Color3.fromRGB(40,10,55)}):Play() end)
    B.MouseButton1Click:Connect(cb)
    return B
end

local function Drop(parent, key, opts, cb)
    local F = Instance.new("Frame",parent)
    F.Size = UDim2.new(1,0,0,44) F.BackgroundColor3 = Color3.fromRGB(11,11,14)
    F.BackgroundTransparency = 0.18 F.BorderSizePixel=0 F.ZIndex=4
    Instance.new("UICorner",F).CornerRadius = UDim.new(0,8)
    Instance.new("UIStroke",F).Color = Color3.fromRGB(34,34,40)
    local Lbl = Instance.new("TextLabel",F)
    Lbl.Position = UDim2.new(0,10,0,0) Lbl.Size = UDim2.new(0.52,0,1,0)
    Lbl.BackgroundTransparency=1 Lbl.Font=Enum.Font.Gotham
    Lbl.TextColor3=Color3.new(1,1,1) Lbl.TextSize=12
    Lbl.TextXAlignment=Enum.TextXAlignment.Left Lbl.ZIndex=5
    Lbl.Text=L(key) RegAdd(Lbl,function() return L(key) end)
    local SB2 = Instance.new("TextButton",F)
    SB2.Position = UDim2.new(1,-105,0.5,-12) SB2.Size = UDim2.new(0,97,0,24)
    SB2.BackgroundColor3 = Color3.fromRGB(20,20,24) SB2.BackgroundTransparency=0.18
    SB2.Font=Enum.Font.GothamBold SB2.TextColor3=Color3.fromRGB(180,180,195) SB2.TextSize=11
    SB2.AutoButtonColor=false SB2.ZIndex=6
    Instance.new("UICorner",SB2).CornerRadius = UDim.new(0,6)
    Instance.new("UIStroke",SB2).Color = Color3.fromRGB(62,62,74)
    local curr=1 SB2.Text=L(opts[1])
    RegAdd(SB2,function() return L(opts[curr]) end)
    SB2.MouseButton1Click:Connect(function()
        curr=(curr%#opts)+1 SB2.Text=L(opts[curr])
        TweenSvc:Create(SB2,TweenInfo.new(0.08),{BackgroundTransparency=0}):Play()
        task.delay(0.13,function() TweenSvc:Create(SB2,TweenInfo.new(0.13),{BackgroundTransparency=0.18}):Play() end)
        if cb then cb(opts[curr]) end
    end)
end

local function KB(parent, key, default, cb)
    local F = Instance.new("Frame",parent)
    F.Size = UDim2.new(1,0,0,44) F.BackgroundColor3 = Color3.fromRGB(11,11,14)
    F.BackgroundTransparency = 0.18 F.BorderSizePixel=0 F.ZIndex=4
    Instance.new("UICorner",F).CornerRadius = UDim.new(0,8)
    Instance.new("UIStroke",F).Color = Color3.fromRGB(34,34,40)
    local Lbl = Instance.new("TextLabel",F)
    Lbl.Position = UDim2.new(0,10,0,0) Lbl.Size = UDim2.new(1,-118,1,0)
    Lbl.BackgroundTransparency=1 Lbl.Font=Enum.Font.Gotham
    Lbl.TextColor3=Color3.new(1,1,1) Lbl.TextSize=12
    Lbl.TextXAlignment=Enum.TextXAlignment.Left Lbl.ZIndex=5
    Lbl.Text=L(key) RegAdd(Lbl,function() return L(key) end)
    local KBtn = Instance.new("TextButton",F)
    KBtn.Position = UDim2.new(1,-105,0.5,-12) KBtn.Size = UDim2.new(0,97,0,24)
    KBtn.BackgroundColor3 = Color3.fromRGB(20,20,24) KBtn.BackgroundTransparency=0.18
    KBtn.Font=Enum.Font.GothamBold KBtn.TextColor3=Color3.fromRGB(180,180,195) KBtn.TextSize=11
    KBtn.Text="[ "..default.Name.." ]" KBtn.AutoButtonColor=false KBtn.ZIndex=6
    Instance.new("UICorner",KBtn).CornerRadius = UDim.new(0,6)
    Instance.new("UIStroke",KBtn).Color = Color3.fromRGB(62,62,74)
    KBtn.MouseButton1Click:Connect(function()
        KBtn.Text="[ ... ]"
        local c c=UIS.InputBegan:Connect(function(i)
            if i.UserInputType==Enum.UserInputType.Keyboard then
                KBtn.Text="[ "..i.KeyCode.Name.." ]"
                if cb then cb(i.KeyCode) end c:Disconnect()
            end
        end)
    end)
end

local function ColorPicker(parent, key, defaultColor, cb)
    local F = Instance.new("Frame",parent)
    F.Size = UDim2.new(1,0,0,70) F.BackgroundColor3 = Color3.fromRGB(11,11,14)
    F.BackgroundTransparency = 0.18 F.BorderSizePixel = 0 F.ZIndex = 4
    Instance.new("UICorner",F).CornerRadius = UDim.new(0,8)
    Instance.new("UIStroke",F).Color = Color3.fromRGB(34,34,40)

    local Lbl = Instance.new("TextLabel",F)
    Lbl.Position = UDim2.new(0,10,0,5) Lbl.Size = UDim2.new(1,-14,0,18)
    Lbl.BackgroundTransparency=1 Lbl.Font=Enum.Font.Gotham
    Lbl.TextColor3=Color3.new(1,1,1) Lbl.TextSize=12
    Lbl.TextXAlignment=Enum.TextXAlignment.Left Lbl.ZIndex=5
    Lbl.Text = L(key)
    RegAdd(Lbl,function() return L(key) end)

    local Preview = Instance.new("Frame",F)
    Preview.Position = UDim2.new(0,10,0,28) Preview.Size = UDim2.new(0,30,0,30)
    Preview.BackgroundColor3 = defaultColor Preview.BorderSizePixel = 0 Preview.ZIndex = 6
    Instance.new("UICorner",Preview).CornerRadius = UDim.new(0,6)
    local PrevStroke = Instance.new("UIStroke",Preview)
    PrevStroke.Color = Color3.new(1,1,1) PrevStroke.Thickness = 1 PrevStroke.Transparency = 0.5

    local ColorsRow = Instance.new("Frame",F)
    ColorsRow.Position = UDim2.new(0,48,0,28) ColorsRow.Size = UDim2.new(1,-56,0,30)
    ColorsRow.BackgroundTransparency = 1 ColorsRow.ZIndex = 5

    local ColorList = Instance.new("UIListLayout",ColorsRow)
    ColorList.FillDirection = Enum.FillDirection.Horizontal
    ColorList.HorizontalAlignment = Enum.HorizontalAlignment.Left
    ColorList.VerticalAlignment = Enum.VerticalAlignment.Center
    ColorList.Padding = UDim.new(0,4)

    local presetColors = {
        Color3.fromRGB(160, 0, 255), Color3.fromRGB(255, 0, 128),
        Color3.fromRGB(0, 200, 255), Color3.fromRGB(0, 255, 100),
        Color3.fromRGB(255, 200, 0), Color3.fromRGB(255, 80, 0),
        Color3.fromRGB(255, 50, 50), Color3.fromRGB(255, 255, 255),
    }

    for _, color in ipairs(presetColors) do
        local ColorBtn = Instance.new("TextButton",ColorsRow)
        ColorBtn.Size = UDim2.new(0,24,0,24) ColorBtn.BackgroundColor3 = color
        ColorBtn.Text = "" ColorBtn.AutoButtonColor = false ColorBtn.ZIndex = 6
        Instance.new("UICorner",ColorBtn).CornerRadius = UDim.new(0,4)
        local CBStroke = Instance.new("UIStroke",ColorBtn)
        CBStroke.Color = Color3.new(1,1,1) CBStroke.Thickness = 1 CBStroke.Transparency = 0.7

        ColorBtn.MouseButton1Click:Connect(function()
            Preview.BackgroundColor3 = color
            if cb then cb(color) end
            Notif(L("n_bubble_color"),2)
        end)
        ColorBtn.MouseEnter:Connect(function()
            TweenSvc:Create(ColorBtn,TweenInfo.new(0.1),{Size=UDim2.new(0,28,0,28)}):Play()
            TweenSvc:Create(CBStroke,TweenInfo.new(0.1),{Transparency=0.3}):Play()
        end)
        ColorBtn.MouseLeave:Connect(function()
            TweenSvc:Create(ColorBtn,TweenInfo.new(0.1),{Size=UDim2.new(0,24,0,24)}):Play()
            TweenSvc:Create(CBStroke,TweenInfo.new(0.1),{Transparency=0.7}):Play()
        end)
    end

    return Preview
end

-- ============================================================
--  NAME BUBBLE SYSTEM
-- ============================================================
local NameBubbleGui = nil
local NameBubblePart = nil

local function CreateNameBubble()
    local char = LP.Character
    if not char then return end

    local head = char:FindFirstChild("Head")
    if not head then return end

    local style = BubbleStyles[_G.CloudServices.NameBubbleStyle]
    local displayName = _G.CloudServices.NameBubbleText
    if displayName == "" then
        displayName = LP.DisplayName ~= "" and LP.DisplayName or LP.Name
    end

    local existingGui = head:FindFirstChild("CloudServicesNameBubble")
    if existingGui then existingGui:Destroy() end

    NameBubbleGui = Instance.new("BillboardGui")
    NameBubbleGui.Name = "CloudServicesNameBubble"
    NameBubbleGui.Adornee = head
    NameBubbleGui.Size = UDim2.new(0, 300, 0, 50)
    NameBubbleGui.StudsOffset = Vector3.new(0, 3, 0)
    NameBubbleGui.AlwaysOnTop = true
    NameBubbleGui.MaxDistance = 500
    NameBubbleGui.ResetOnSpawn = false
    NameBubbleGui.Parent = head

    local BubbleFrame = Instance.new("Frame", NameBubbleGui)
    BubbleFrame.Size = UDim2.new(1, 0, 1, 0)
    BubbleFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    BubbleFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    BubbleFrame.BackgroundColor3 = _G.CloudServices.NameBubbleColor
    BubbleFrame.BackgroundTransparency = style.bgTransparency
    BubbleFrame.BorderSizePixel = 0
    BubbleFrame.ZIndex = 1

    local UICorner = Instance.new("UICorner", BubbleFrame)
    UICorner.CornerRadius = UDim.new(0, style.cornerRadius)

    if style.gradient then
        local UIGradient = Instance.new("UIGradient", BubbleFrame)
        UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, _G.CloudServices.NameBubbleColor),
            ColorSequenceKeypoint.new(1, _G.CloudServices.NameBubbleColor2),
        })
        UIGradient.Rotation = 45
    end

    if style.shadow then
        local Shadow = Instance.new("ImageLabel", BubbleFrame)
        Shadow.Name = "Shadow"
        Shadow.AnchorPoint = Vector2.new(0.5, 0.5)
        Shadow.BackgroundTransparency = 1
        Shadow.Position = UDim2.new(0.5, 0, 0.5, 2)
        Shadow.Size = UDim2.new(1, 14, 1, 14)
        Shadow.ZIndex = 0
        Shadow.Image = "rbxassetid://6014261993"
        Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
        Shadow.ImageTransparency = 0.5
        Shadow.ScaleType = Enum.ScaleType.Slice
        Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
    end

    if style.glow then
        local Glow = Instance.new("ImageLabel", BubbleFrame)
        Glow.Name = "Glow"
        Glow.AnchorPoint = Vector2.new(0.5, 0.5)
        Glow.BackgroundTransparency = 1
        Glow.Position = UDim2.new(0.5, 0, 0.5, 0)
        Glow.Size = UDim2.new(1, 20, 1, 20)
        Glow.ZIndex = 0
        Glow.Image = "rbxassetid://6014261993"
        Glow.ImageColor3 = _G.CloudServices.NameBubbleColor
        Glow.ImageTransparency = 1 - (style.glowIntensity or 0.5)
        Glow.ScaleType = Enum.ScaleType.Slice
        Glow.SliceCenter = Rect.new(49, 49, 450, 450)
    end

    if style.bgStyle == "outline" or style.strokeThickness then
        local UIStroke = Instance.new("UIStroke", BubbleFrame)
        UIStroke.Color = _G.CloudServices.NameBubbleColor
        UIStroke.Thickness = style.strokeThickness or 2
        UIStroke.Transparency = 0
    end

    local TextLabel = Instance.new("TextLabel", BubbleFrame)
    TextLabel.Size = UDim2.new(1, -16, 1, 0)
    TextLabel.Position = UDim2.new(0, 8, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Font = style.textFont
    TextLabel.Text = displayName
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.TextSize = style.textSize
    TextLabel.TextStrokeTransparency = 0.6
    TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.ZIndex = 2

    if _G.CloudServices.NameBubbleShowForAll then
        local existingPart = WS:FindFirstChild("CloudServicesNameBubble_"..LP.Name)
        if existingPart then existingPart:Destroy() end

        NameBubblePart = Instance.new("Part")
        NameBubblePart.Name = "CloudServicesNameBubble_"..LP.Name
        NameBubblePart.Anchored = true
        NameBubblePart.CanCollide = false
        NameBubblePart.Transparency = 1
        NameBubblePart.Size = Vector3.new(4, 1, 1)
        NameBubblePart.Parent = WS

        local PartBillboard = Instance.new("BillboardGui")
        PartBillboard.Name = "NameDisplay"
        PartBillboard.Size = UDim2.new(0, 280, 0, 45)
        PartBillboard.StudsOffset = Vector3.new(0, 0, 0)
        PartBillboard.AlwaysOnTop = true
        PartBillboard.MaxDistance = 600
        PartBillboard.Parent = NameBubblePart

        local PartBubbleFrame = BubbleFrame:Clone()
        PartBubbleFrame.Parent = PartBillboard
        PartBubbleFrame.Size = UDim2.new(1, 0, 1, 0)
        PartBubbleFrame.Position = UDim2.new(0, 0, 0, 0)
        PartBubbleFrame.AnchorPoint = Vector2.new(0, 0)

        RunSvc.RenderStepped:Connect(function()
            if NameBubblePart and NameBubblePart.Parent and head and head.Parent then
                NameBubblePart.CFrame = head.CFrame * CFrame.new(0, 4, 0)
            end
        end)
    end
end

local function RemoveNameBubble()
    if NameBubbleGui and NameBubbleGui.Parent then
        NameBubbleGui:Destroy()
    end
    if NameBubblePart and NameBubblePart.Parent then
        NameBubblePart:Destroy()
    end
    local char = LP.Character
    if char then
        local head = char:FindFirstChild("Head")
        if head then
            local existingGui = head:FindFirstChild("CloudServicesNameBubble")
            if existingGui then existingGui:Destroy() end
        end
    end
    local existingPart = WS:FindFirstChild("CloudServicesNameBubble_"..LP.Name)
    if existingPart then existingPart:Destroy() end
end

local function UpdateNameBubble()
    if _G.CloudServices.NameBubbleOn then
        RemoveNameBubble()
        CreateNameBubble()
    end
end

LP.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if _G.CloudServices.NameBubbleOn then
        CreateNameBubble()
    end
end)

if _G.CloudServices.NameBubbleOn and LP.Character then
    CreateNameBubble()
end

-- ============================================================
--  PARTICLES
-- ============================================================
local function StartParticles()
    task.spawn(function()
        while true do
            if _G.CloudServices.Particles and MF and MF.Visible and not minimized then
                local P = Instance.new("Frame",SG)
                P.BorderSizePixel=0 P.ZIndex=0
                P.BackgroundTransparency=math.random(4,7)/10
                local hue = 0.74 + math.random()*0.08
                P.BackgroundColor3=Color3.fromHSV(hue,1,1)
                P.Size=UDim2.new(0,math.random(1,3),0,math.random(6,18))
                P.Position=UDim2.new(math.random(),0,-0.04,0)
                Instance.new("UICorner",P).CornerRadius=UDim.new(1,0)
                task.spawn(function()
                    local t=TweenSvc:Create(P,TweenInfo.new(math.random(8,15)/10,Enum.EasingStyle.Linear),{
                        Position=UDim2.new(P.Position.X.Scale,math.random(-20,20),1.04,0),
                        BackgroundTransparency=1,
                        Size=UDim2.new(0,1,0,math.random(3,8))
                    })
                    t:Play() t.Completed:Wait() P:Destroy()
                end)
            end
            task.wait(0.038)
        end
    end)
end

-- ============================================================
--  BUILD PAGES
-- ============================================================
local CombatP  = CreatePage("Combat")
local MoveP    = CreatePage("Move")
local VisP     = CreatePage("Vis")
local PlayersP = CreatePage("Players")
local WorldP   = CreatePage("World")
local MiscP    = CreatePage("Misc")
local SettP    = CreatePage("Settings")

-- ============================================================
--  COMBAT PAGE
-- ============================================================
Sec(CombatP,"s_aimbot")
Toggle(CombatP,"aimbot",     function(v) _G.CloudServices.AimbotOn    =v end)
Toggle(CombatP,"show_fov",   function(v) _G.CloudServices.AimbotFOVViz=v end)
Toggle(CombatP,"silent_aim", function(v) _G.CloudServices.SilentAim   =v end)
Toggle(CombatP,"team_check", function(v) _G.CloudServices.TeamCheck    =v end)
KB(CombatP,"aimbot_key",_G.CloudServices.AimbotKey,function(k) _G.CloudServices.AimbotKey=k end)
Drop(CombatP,"target_part",{"head","torso"},function(v) _G.CloudServices.AimbotPart=(v=="torso" and "LowerTorso" or "Head") end)
Slider(CombatP,"fov_size",  50,800,150,function(v) _G.CloudServices.AimbotFOV   =v end)
Slider(CombatP,"smoothness", 1, 25,  5,function(v) _G.CloudServices.AimbotSmooth=v end)

Sec(CombatP,"s_extra_combat")
Toggle(CombatP,"hitbox",function(v)
    _G.CloudServices.HitboxOn=v
    if not v then
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LP and p.Character then
                local hrp=p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local hb=hrp:FindFirstChild("CloudServicesHB")
                    if hb then hb:Destroy() end
                end
            end
        end
    end
end)
Slider(CombatP,"hitbox_size", 1,60,10,function(v) _G.CloudServices.HitboxSize=v end)
Slider(CombatP,"hitbox_transp",0,10,8,function(v) _G.CloudServices.HitboxTransp=v/10 end)

Toggle(CombatP,"reach",function(v)
    _G.CloudServices.ReachOn=v
    local char=LP.Character if not char then return end
    local Tool=char:FindFirstChildOfClass("Tool")
    if not Tool then Notif("Equip a tool first!",2) _G.CloudServices.ReachOn=false return end
    for _,p in pairs(Tool:GetDescendants()) do
        if p:IsA("BasePart") then
            if v then
                if not p:FindFirstChild("CloudServicesOGSize") then
                    local sv=Instance.new("Vector3Value",p) sv.Name="CloudServicesOGSize" sv.Value=p.Size
                end
                p.Size=Vector3.new(p.Size.X,p.Size.Y,_G.CloudServices.ReachSize) p.Massless=true
            else
                local sv=p:FindFirstChild("CloudServicesOGSize")
                if sv then p.Size=sv.Value sv:Destroy() end
            end
        end
    end
end)
Slider(CombatP,"reach_size",5,80,15,function(v) _G.CloudServices.ReachSize=v end)
Btn(CombatP,"reset_reach",function()
    local char=LP.Character if not char then return end
    local Tool=char:FindFirstChildOfClass("Tool") if not Tool then return end
    for _,p in pairs(Tool:GetDescendants()) do
        if p:IsA("BasePart") then
            local sv=p:FindFirstChild("CloudServicesOGSize")
            if sv then p.Size=sv.Value sv:Destroy() end
        end
    end
    _G.CloudServices.ReachOn=false Notif(L("n_reach_reset"),2)
end)

-- FOV drawing
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness=1.5 FOVCircle.NumSides=90 FOVCircle.Radius=150
FOVCircle.Color=Color3.new(1,1,1) FOVCircle.Visible=false

RunSvc.RenderStepped:Connect(function()
    FOVCircle.Position=Vector2.new(Mouse.X,Mouse.Y+36)
    FOVCircle.Radius=_G.CloudServices.AimbotFOV
    FOVCircle.Visible=_G.CloudServices.AimbotFOVViz and MF.Visible
    if _G.CloudServices.AimbotOn and UIS:IsKeyDown(_G.CloudServices.AimbotKey) then
        local tgt,best=nil,_G.CloudServices.AimbotFOV
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LP and p.Character and p.Character:FindFirstChild(_G.CloudServices.AimbotPart) then
                if _G.CloudServices.TeamCheck and p.Team==LP.Team then continue end
                local pos,on=Cam:WorldToViewportPoint(p.Character[_G.CloudServices.AimbotPart].Position)
                if on then
                    local mag=(Vector2.new(pos.X,pos.Y)-Vector2.new(Mouse.X,Mouse.Y)).Magnitude
                    if mag<best then best=mag tgt=p end
                end
            end
        end
        if tgt then
            local pos=Cam:WorldToViewportPoint(tgt.Character[_G.CloudServices.AimbotPart].Position)
            mousemoverel((pos.X-Mouse.X)/_G.CloudServices.AimbotSmooth,(pos.Y-Mouse.Y)/_G.CloudServices.AimbotSmooth)
        end
    end
end)

RunSvc.Heartbeat:Connect(function()
    if not _G.CloudServices.HitboxOn then return end
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            local hrp=p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local hb=hrp:FindFirstChild("CloudServicesHB")
                if not hb then
                    hb=Instance.new("Part",hrp) hb.Name="CloudServicesHB"
                    hb.CanCollide=false hb.Massless=true hb.Anchored=false
                    hb.CFrame=hrp.CFrame
                    local w=Instance.new("Weld",hb) w.Part0=hrp w.Part1=hb
                    local bb=Instance.new("SelectionBox",hb) bb.Adornee=hb bb.Color3=Color3.new(1,1,1) bb.LineThickness=0.02
                    bb.Transparency=_G.CloudServices.HitboxTransp
                end
                hb.Size=Vector3.new(_G.CloudServices.HitboxSize,_G.CloudServices.HitboxSize,_G.CloudServices.HitboxSize)
                local sb=hb:FindFirstChildOfClass("SelectionBox")
                if sb then sb.Transparency=_G.CloudServices.HitboxTransp end
            end
        end
    end
end)

-- ============================================================
--  MOVEMENT PAGE
-- ============================================================
Sec(MoveP,"s_speed")
Slider(MoveP,"walk_speed",16,500,16,function(v) _G.CloudServices.WalkSpeed=v end)
Slider(MoveP,"jump_power",50,600,50,function(v) _G.CloudServices.JumpPower=v end)
Sec(MoveP,"s_abilities")
Toggle(MoveP,"inf_jump", function(v) _G.CloudServices.InfJump =v end)
Toggle(MoveP,"noclip",   function(v) _G.CloudServices.Noclip  =v end)
Toggle(MoveP,"anti_void",function(v) _G.CloudServices.AntiVoid=v end)
Toggle(MoveP,"bunny",    function(v) _G.CloudServices.BunnyHop=v end)
Sec(MoveP,"s_fly")
Toggle(MoveP,"fly",      function(v) _G.CloudServices.FlyOn   =v end)
Slider(MoveP,"fly_speed",10,500,50,function(v) _G.CloudServices.FlySpeed=v end)

UIS.JumpRequest:Connect(function()
    if _G.CloudServices.InfJump and LP.Character and LP.Character:FindFirstChild("Humanoid") then
        LP.Character.Humanoid:ChangeState("Jumping")
    end
end)

local bv,bg
RunSvc.RenderStepped:Connect(function()
    local char=LP.Character if not char then return end
    local hrp=char:FindFirstChild("HumanoidRootPart")
    local hum=char:FindFirstChild("Humanoid")
    if hum then hum.WalkSpeed=_G.CloudServices.WalkSpeed hum.JumpPower=_G.CloudServices.JumpPower end
    if hrp then
        if _G.CloudServices.Noclip then
            for _,v in pairs(char:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end
        end
        if _G.CloudServices.AntiVoid and hrp.Position.Y<-80 then hrp.Velocity=Vector3.new(0,200,0) end
        if _G.CloudServices.SpinBot then hrp.CFrame=hrp.CFrame*CFrame.Angles(0,math.rad(25),0) end
        if _G.CloudServices.FlyOn then
            if not bv then
                bv=Instance.new("BodyVelocity",hrp) bv.MaxForce=Vector3.new(1e9,1e9,1e9)
                bg=Instance.new("BodyGyro",hrp) bg.MaxTorque=Vector3.new(1e9,1e9,1e9)
            end
            local mv=Vector3.new()
            if UIS:IsKeyDown(Enum.KeyCode.W) then mv+=Cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then mv-=Cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then mv-=Cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then mv+=Cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then mv+=Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then mv-=Vector3.new(0,1,0) end
            bv.Velocity=mv*_G.CloudServices.FlySpeed bg.CFrame=Cam.CFrame
        else
            if bv then bv:Destroy() bv=nil end
            if bg then bg:Destroy() bg=nil end
        end
    end
end)

-- ============================================================
--  VISUALS PAGE
-- ============================================================
Sec(VisP,"s_esp")
Toggle(VisP,"esp",        function(v) _G.CloudServices.ESPOn      =v end)
Toggle(VisP,"highlights", function(v) _G.CloudServices.ESPHighlight=v end)
Toggle(VisP,"boxes",      function(v) _G.CloudServices.ESPBoxes   =v end)
Toggle(VisP,"names",      function(v) _G.CloudServices.ESPNames   =v end)
Toggle(VisP,"health_bar", function(v) _G.CloudServices.ESPHealth  =v end)
Toggle(VisP,"tracers",    function(v) _G.CloudServices.Tracers    =v end)
Slider(VisP,"esp_dist",  100,10000,1000,function(v) _G.CloudServices.ESPDist   =v end)
Slider(VisP,"esp_opacity", 1,10,5,     function(v) _G.CloudServices.ESPOpacity =v/10 end)
Sec(VisP,"s_env")
Toggle(VisP,"fullbright",function(v)
    _G.CloudServices.FullBright=v
    if v then Lighting.Brightness=3 Lighting.ClockTime=14 Lighting.GlobalShadows=false
    else Lighting.Brightness=1 Lighting.ClockTime=12 Lighting.GlobalShadows=true end
end)
Toggle(VisP,"no_fog",function(v)
    _G.CloudServices.NoFog=v
    if v then Lighting.FogEnd=100000 Lighting.FogStart=99999 end
end)

-- ============================================================
--  NAME BUBBLE SECTION
-- ============================================================
Sec(VisP,"s_name_bubble")

Toggle(VisP,"name_bubble",function(v)
    _G.CloudServices.NameBubbleOn = v
    if v then
        CreateNameBubble()
        Notif(L("n_bubble_on"),2)
    else
        RemoveNameBubble()
        Notif(L("n_bubble_off"),2)
    end
end)

Drop(VisP,"name_bubble_style",{
    "style_classic","style_neon","style_glass","style_dark",
    "style_gradient","style_outline","style_minimal","style_retro",
    "style_gaming","style_premium"
},function(v)
    local styleMap = {
        ["style_classic"]=1, ["style_neon"]=2, ["style_glass"]=3, ["style_dark"]=4,
        ["style_gradient"]=5, ["style_outline"]=6, ["style_minimal"]=7, ["style_retro"]=8,
        ["style_gaming"]=9, ["style_premium"]=10
    }
    _G.CloudServices.NameBubbleStyle = styleMap[v] or 1
    UpdateNameBubble()
    local styleName = BubbleStyles[_G.CloudServices.NameBubbleStyle].name
    Notif(L("n_bubble_style", styleName),2)
end)

ColorPicker(VisP,"name_bubble_color",_G.CloudServices.NameBubbleColor,function(color)
    _G.CloudServices.NameBubbleColor = color
    UpdateNameBubble()
end)

ColorPicker(VisP,"name_bubble_color2",_G.CloudServices.NameBubbleColor2,function(color)
    _G.CloudServices.NameBubbleColor2 = color
    UpdateNameBubble()
end)

local TextFrame = Instance.new("Frame",VisP)
TextFrame.Size = UDim2.new(1,0,0,44) TextFrame.BackgroundColor3 = Color3.fromRGB(11,11,14)
TextFrame.BackgroundTransparency = 0.18 TextFrame.BorderSizePixel = 0 TextFrame.ZIndex = 4
Instance.new("UICorner",TextFrame).CornerRadius = UDim.new(0,8)
Instance.new("UIStroke",TextFrame).Color = Color3.fromRGB(34,34,40)

local TextLbl = Instance.new("TextLabel",TextFrame)
TextLbl.Position = UDim2.new(0,10,0,0) TextLbl.Size = UDim2.new(0.45,0,1,0)
TextLbl.BackgroundTransparency = 1 TextLbl.Font = Enum.Font.Gotham
TextLbl.TextColor3 = Color3.new(1,1,1) TextLbl.TextSize = 12
TextLbl.TextXAlignment = Enum.TextXAlignment.Left TextLbl.ZIndex = 5
TextLbl.Text = L("name_bubble_text")
RegAdd(TextLbl,function() return L("name_bubble_text") end)

local TextInput = Instance.new("TextBox",TextFrame)
TextInput.Position = UDim2.new(1,-140,0.5,-12) TextInput.Size = UDim2.new(0,130,0,24)
TextInput.BackgroundColor3 = Color3.fromRGB(20,20,24) TextInput.BackgroundTransparency = 0.18
TextInput.Font = Enum.Font.Gotham TextInput.TextColor3 = Color3.fromRGB(180,180,195) TextInput.TextSize = 11
TextInput.PlaceholderText = "Custom name..." TextInput.PlaceholderColor3 = Color3.fromRGB(90,60,110)
TextInput.Text = _G.CloudServices.NameBubbleText TextInput.ClearTextOnFocus = false TextInput.ZIndex = 6
Instance.new("UICorner",TextInput).CornerRadius = UDim.new(0,6)
Instance.new("UIStroke",TextInput).Color = Color3.fromRGB(62,62,74)

TextInput.FocusLost:Connect(function()
    _G.CloudServices.NameBubbleText = TextInput.Text
    UpdateNameBubble()
end)

-- ESP heartbeat
RunSvc.Heartbeat:Connect(function()
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            local hrp=p.Character:FindFirstChild("HumanoidRootPart")
            local myH=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then continue end
            local dist=myH and (hrp.Position-myH.Position).Magnitude or 9999
            local vis=_G.CloudServices.ESPOn and dist<=_G.CloudServices.ESPDist

            local hl=p.Character:FindFirstChild("CSHL")
            if vis and _G.CloudServices.ESPHighlight then
                if not hl then hl=Instance.new("Highlight",p.Character) hl.Name="CSHL" hl.OutlineColor=Color3.new(1,1,1) end
                hl.FillColor=Color3.fromRGB(16,16,20) hl.FillTransparency=1-_G.CloudServices.ESPOpacity
            elseif hl then hl:Destroy() end

            local box=p.Character:FindFirstChild("CSBox")
            if vis and _G.CloudServices.ESPBoxes then
                if not box then
                    box=Instance.new("SelectionBox",p.Character)
                    box.Name="CSBox" box.Adornee=p.Character box.LineThickness=0.03
                end
                box.Color3=Color3.new(1,1,1) box.Transparency=1-_G.CloudServices.ESPOpacity
            elseif box then box:Destroy() end

            local tag=hrp:FindFirstChild("CSTag")
            if vis and _G.CloudServices.ESPNames then
                if not tag then
                    local bb=Instance.new("BillboardGui",hrp) bb.Name="CSTag"
                    bb.AlwaysOnTop=true bb.Size=UDim2.new(0,200,0,44)
                    bb.ExtentsOffset=Vector3.new(0,3,0)
                    local l=Instance.new("TextLabel",bb) l.BackgroundTransparency=1
                    l.Size=UDim2.new(1,0,1,0) l.Font=Enum.Font.GothamBlack l.TextSize=12
                    l.TextStrokeTransparency=0 l.TextStrokeColor3=Color3.new(0,0,0)
                    tag=bb
                end
                local lbl=tag:FindFirstChildOfClass("TextLabel")
                if lbl then
                    local h=p.Character:FindFirstChild("Humanoid")
                    lbl.TextColor3=Color3.new(1,1,1)
                    lbl.Text=p.Name.." ["..math.round(dist).."m]"..
                        (_G.CloudServices.ESPHealth and h and "\n"..math.floor(h.Health).."/"..math.floor(h.MaxHealth) or "")
                end
            elseif tag then tag:Destroy() end
        end
    end
end)

-- ============================================================
--  PLAYERS PAGE
-- ============================================================
local SelP=nil
local spectating=false
local playerSearchQuery = ""

local SearchFrame = Instance.new("Frame", PlayersP)
SearchFrame.Size = UDim2.new(1,0,0,36)
SearchFrame.BackgroundColor3 = Color3.fromRGB(14,14,18)
SearchFrame.BackgroundTransparency = 0.1
SearchFrame.BorderSizePixel = 0
SearchFrame.ZIndex = 5
Instance.new("UICorner",SearchFrame).CornerRadius = UDim.new(0,8)
local SearchStroke = Instance.new("UIStroke",SearchFrame)
SearchStroke.Color = Color3.fromRGB(120,0,200) SearchStroke.Thickness = 1 SearchStroke.Transparency = 0.4

local SearchIcon = Instance.new("TextLabel",SearchFrame)
SearchIcon.Size = UDim2.new(0,28,1,0) SearchIcon.Position = UDim2.new(0,4,0,0)
SearchIcon.BackgroundTransparency = 1 SearchIcon.Text = "🔍"
SearchIcon.TextSize = 13 SearchIcon.ZIndex = 6 SearchIcon.Font = Enum.Font.Gotham
SearchIcon.TextColor3 = Color3.fromRGB(160,80,255)

local SearchBox = Instance.new("TextBox",SearchFrame)
SearchBox.Size = UDim2.new(1,-36,1,0) SearchBox.Position = UDim2.new(0,30,0,0)
SearchBox.BackgroundTransparency = 1 SearchBox.Font = Enum.Font.Gotham
SearchBox.TextColor3 = Color3.new(1,1,1) SearchBox.TextSize = 12
SearchBox.PlaceholderText = L("search_player")
SearchBox.PlaceholderColor3 = Color3.fromRGB(90,60,110)
SearchBox.Text = "" SearchBox.ClearTextOnFocus = false
SearchBox.ZIndex = 6

SearchBox.Focused:Connect(function()
    TweenSvc:Create(SearchStroke,TweenInfo.new(0.15),{Color=Color3.fromRGB(180,0,255),Transparency=0}):Play()
end)
SearchBox.FocusLost:Connect(function()
    TweenSvc:Create(SearchStroke,TweenInfo.new(0.15),{Color=Color3.fromRGB(120,0,200),Transparency=0.4}):Play()
end)

local function RefreshPlayers()
    for _,v in pairs(PlayersP:GetChildren()) do if v:IsA("Frame") and v.Name=="PE" then v:Destroy() end end
    local query = playerSearchQuery:lower()
    for _,p in pairs(Players:GetPlayers()) do
        if p==LP then continue end
        if query ~= "" and not p.Name:lower():find(query,1,true) and not p.DisplayName:lower():find(query,1,true) then
            continue
        end
        local E=Instance.new("Frame",PlayersP)
        E.Name="PE" E.Size=UDim2.new(1,0,0,40)
        E.BackgroundColor3=Color3.fromRGB(12,12,16) E.BackgroundTransparency=0.2
        E.BorderSizePixel=0 E.ZIndex=4
        Instance.new("UICorner",E).CornerRadius=UDim.new(0,7)
        local ES=Instance.new("UIStroke",E) ES.Color=Color3.fromRGB(36,36,44) ES.Thickness=1
        local EL=Instance.new("TextLabel",E)
        EL.Position=UDim2.new(0,10,0,0) EL.Size=UDim2.new(1,-14,1,0)
        EL.BackgroundTransparency=1 EL.Font=Enum.Font.GothamBold
        EL.Text=p.DisplayName.."  (@"..p.Name..")"
        EL.TextColor3=Color3.fromRGB(182,182,195) EL.TextSize=12
        EL.TextXAlignment=Enum.TextXAlignment.Left EL.ZIndex=5
        local EB=Instance.new("TextButton",E)
        EB.Size=UDim2.new(1,0,1,0) EB.BackgroundTransparency=1 EB.Text="" EB.ZIndex=6
        EB.MouseEnter:Connect(function()
            if SelP~=p then TweenSvc:Create(E,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(22,10,32)}):Play() end
        end)
        EB.MouseLeave:Connect(function()
            if SelP~=p then TweenSvc:Create(E,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(12,12,16)}):Play() end
        end)
        EB.MouseButton1Click:Connect(function()
            SelP=p
            for _,e in pairs(PlayersP:GetChildren()) do
                if e:IsA("Frame") and e.Name=="PE" then
                    local s=e:FindFirstChildOfClass("UIStroke")
                    local l=e:FindFirstChildOfClass("TextLabel")
                    TweenSvc:Create(e,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(12,12,16)}):Play()
                    if s then TweenSvc:Create(s,TweenInfo.new(0.12),{Color=Color3.fromRGB(36,36,44)}):Play() end
                    if l then TweenSvc:Create(l,TweenInfo.new(0.12),{TextColor3=Color3.fromRGB(182,182,195)}):Play() end
                end
            end
            TweenSvc:Create(E,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(30,5,45)}):Play()
            TweenSvc:Create(ES,TweenInfo.new(0.15),{Color=Color3.fromRGB(160,0,255)}):Play()
            TweenSvc:Create(EL,TweenInfo.new(0.15),{TextColor3=Color3.fromRGB(220,150,255)}):Play()
            Notif(L("n_selected",p.Name),2)
        end)
    end
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    playerSearchQuery = SearchBox.Text
    RefreshPlayers()
end)

Sec(PlayersP,"s_actions")

local _G_InvisOn = false
Toggle(PlayersP,"invisible",function(v)
    _G_InvisOn = v
    local char = LP.Character or LP.CharacterAdded:Wait()
    if not char then return end
    local function ApplyInvis(character)
        for _,part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("MeshPart") or part:IsA("SpecialMesh") or part:IsA("Decal") then
                if part.Name ~= "HumanoidRootPart" then
                    if v then
                        part:SetAttribute("_CSVisib", part.Transparency)
                        TweenSvc:Create(part,TweenInfo.new(0.4),{Transparency=1}):Play()
                    else
                        local orig = part:GetAttribute("_CSVisib")
                        TweenSvc:Create(part,TweenInfo.new(0.4),{Transparency=orig or 0}):Play()
                    end
                end
            end
            if part:IsA("Accessory") then
                local handle = part:FindFirstChild("Handle")
                if handle then
                    if v then
                        handle:SetAttribute("_CSVisib", handle.Transparency)
                        TweenSvc:Create(handle,TweenInfo.new(0.4),{Transparency=1}):Play()
                    else
                        local orig = handle:GetAttribute("_CSVisib")
                        TweenSvc:Create(handle,TweenInfo.new(0.4),{Transparency=orig or 0}):Play()
                    end
                end
            end
        end
    end
    ApplyInvis(char)
    LP.CharacterAdded:Connect(function(newChar)
        task.wait(0.5)
        if _G_InvisOn then ApplyInvis(newChar) end
    end)
end)

Btn(PlayersP,"refresh",RefreshPlayers)

-- FLING
local flinging=false
local flingOldPos=nil
Btn(PlayersP,"fling",function()
    if not SelP or not SelP.Character then Notif(L("n_no_sel"),2) return end
    flinging=not flinging
    if not flinging then return end

    local char=LP.Character if not char then return end
    local hrp=char:FindFirstChild("HumanoidRootPart")
    local hum=char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end

    if not flingOldPos or hrp.Velocity.Magnitude<50 then
        flingOldPos=hrp.CFrame
    end

    local OrgDestroyHeight=WS.FallenPartsDestroyHeight

    task.spawn(function()
        local TChar=SelP.Character
        local THum=TChar and TChar:FindFirstChildWhichIsA("Humanoid")
        local TRoot=THum and THum.RootPart
        local THead=TChar and TChar:FindFirstChild("Head")

        if not TRoot then flinging=false return end

        Cam.CameraSubject=THead or TRoot

        WS.FallenPartsDestroyHeight=0/0

        local BV=Instance.new("BodyVelocity",hrp)
        BV.Velocity=Vector3.new(9e8,9e8,9e8) BV.MaxForce=Vector3.new(1/0,1/0,1/0)
        hum:SetStateEnabled(Enum.HumanoidStateType.Seated,false)

        local BasePart=THead or TRoot
        local TimeToWait=2
        local t0=tick()
        local Angle=0

        repeat
            if not hrp or not THum then break end
            if BasePart.Velocity.Magnitude<50 then
                Angle=Angle+100
                hrp.CFrame=CFrame.new(BasePart.Position)*CFrame.new(0,1.5,0)*CFrame.Angles(math.rad(Angle),0,0)
                char:SetPrimaryPartCFrame(hrp.CFrame)
                hrp.Velocity=Vector3.new(9e7,9e7*10,9e7)
                hrp.RotVelocity=Vector3.new(9e8,9e8,9e8)
            else
                hrp.CFrame=CFrame.new(BasePart.Position)*CFrame.new(0,1.5,THum.WalkSpeed)*CFrame.Angles(math.rad(90),0,0)
                char:SetPrimaryPartCFrame(hrp.CFrame)
                hrp.Velocity=Vector3.new(9e7,9e7*10,9e7)
                hrp.RotVelocity=Vector3.new(9e8,9e8,9e8)
            end
            task.wait()
        until BasePart.Velocity.Magnitude>500
            or BasePart.Parent~=SelP.Character
            or SelP.Parent~=Players
            or THum.Health<=0
            or hum.Health<=0
            or tick()>t0+TimeToWait

        BV:Destroy()
        hum:SetStateEnabled(Enum.HumanoidStateType.Seated,true)
        Cam.CameraSubject=hum

        for _=1,6 do
            if hrp then
                hrp.CFrame=flingOldPos*CFrame.new(0,0.5,0)
                char:SetPrimaryPartCFrame(flingOldPos*CFrame.new(0,0.5,0))
                hum:ChangeState("GettingUp")
                for _,x in pairs(char:GetChildren()) do
                    if x:IsA("BasePart") then x.Velocity=Vector3.new() x.RotVelocity=Vector3.new() end
                end
            end
            task.wait()
        end

        WS.FallenPartsDestroyHeight=OrgDestroyHeight
        flinging=false
    end)
end)

Btn(PlayersP,"tp_to",function()
    if SelP and SelP.Character and LP.Character then
        LP.Character:MoveTo(SelP.Character.HumanoidRootPart.Position+Vector3.new(2,0,0))
        Notif(L("n_tp",SelP.Name),2)
    else Notif(L("n_no_sel"),2) end
end)
Btn(PlayersP,"spectate",function()
    if SelP and SelP.Character then
        spectating=not spectating
        Cam.CameraSubject=spectating and SelP.Character.Humanoid or LP.Character.Humanoid
        Notif(spectating and L("n_spec",SelP.Name) or L("n_unspec"),2)
    else Notif(L("n_no_sel"),2) end
end)
Btn(PlayersP,"bring",function()
    if SelP and SelP.Character and LP.Character then
        local h=LP.Character:FindFirstChild("HumanoidRootPart")
        if h then SelP.Character:MoveTo(h.Position+Vector3.new(3,0,0)) Notif(L("n_bring",SelP.Name),2) end
    else Notif(L("n_no_sel"),2) end
end)
Btn(PlayersP,"copy_name",function()
    if SelP then pcall(function() setclipboard(SelP.Name) end) Notif(L("n_copy",SelP.Name),2)
    else Notif(L("n_no_sel"),2) end
end)
RefreshPlayers()

-- ============================================================
--  WORLD PAGE
-- ============================================================
Sec(WorldP,"s_tools")
Btn(WorldP,"give_tools",function()
    local n=0
    local function Scan(obj)
        for _,v in pairs(obj:GetChildren()) do
            if v:IsA("Tool") or v:IsA("HopperBin") then v:Clone().Parent=LP.Backpack n+=1 end
            Scan(v)
        end
    end
    Scan(WS) Scan(RepStorage)
    pcall(function() Scan(game:GetService("StarterPack")) end)
    Notif(L("n_tools",n),4)
end)

Sec(WorldP,"s_world_ctrl")
Btn(WorldP,"freeze",function()
    local n=0
    for _,v in pairs(WS:GetDescendants()) do
        if v:IsA("BasePart") and not(LP.Character and v:IsDescendantOf(LP.Character)) then
            v.Anchored=true n+=1
        end
    end Notif(L("n_frozen",n),3)
end)
Btn(WorldP,"unfreeze",function()
    local n=0
    for _,v in pairs(WS:GetDescendants()) do if v:IsA("BasePart") then v.Anchored=false n+=1 end end
    Notif(L("n_unfrozen",n),3)
end)
Btn(WorldP,"light_world",function()
    _G.CloudServices.LightAll=not _G.CloudServices.LightAll
    for _,v in pairs(WS:GetDescendants()) do
        if v:IsA("BasePart") then
            if _G.CloudServices.LightAll then
                local sl=v:FindFirstChild("CSLight") or Instance.new("SurfaceLight",v)
                sl.Name="CSLight" sl.Brightness=5 sl.Range=20
            else local sl=v:FindFirstChild("CSLight") if sl then sl:Destroy() end end
        end
    end
    Notif(_G.CloudServices.LightAll and L("n_lit") or L("n_unlit"),2)
end)
Btn(WorldP,"night_mode",function()
    _G.CloudServices.NightMode=not _G.CloudServices.NightMode
    if _G.CloudServices.NightMode then
        Lighting.ClockTime=0 Lighting.Brightness=0.3 Lighting.FogEnd=300 Lighting.FogColor=Color3.fromRGB(4,4,12)
    else Lighting.ClockTime=14 Lighting.Brightness=1 Lighting.FogEnd=100000 end
    Notif(_G.CloudServices.NightMode and L("n_night") or L("n_day"),2)
end)
Btn(WorldP,"del_npcs",function()
    local n=0
    for _,v in pairs(WS:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(v) then
            v:Destroy() n+=1
        end
    end Notif(L("n_npcs",n),3)
end)

Sec(WorldP,"s_position")
local savedPos=nil
Btn(WorldP,"save_pos",function()
    if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        savedPos=LP.Character.HumanoidRootPart.CFrame Notif(L("n_save"),2)
    end
end)
Btn(WorldP,"load_pos",function()
    if savedPos and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.CFrame=savedPos Notif(L("n_load"),2)
    else Notif(L("n_no_save"),2) end
end)

Sec(WorldP,"s_actions")
local delPick=false
Toggle(WorldP,"del_click",function(v) delPick=v end)
Mouse.Button1Down:Connect(function()
    if delPick then
        local t=Mouse.Target
        if t and not(LP.Character and t:IsDescendantOf(LP.Character)) then t:Destroy() end
    end
end)

-- ============================================================
--  MISC PAGE
-- ============================================================
Sec(MiscP,"s_move_tricks")
Toggle(MiscP,"spin",     function(v) _G.CloudServices.SpinBot   =v end)
Toggle(MiscP,"click_tp", function(v) _G.CloudServices.ClickTP   =v end)
Sec(MiscP,"s_automation")
Toggle(MiscP,"auto_click",function(v) _G.CloudServices.AutoClicker=v end)
Toggle(MiscP,"anti_afk",  function(v)
    _G.CloudServices.AntiAFK=v
    if v then task.spawn(function()
        while _G.CloudServices.AntiAFK do task.wait(55)
            if _G.CloudServices.AntiAFK then
                local vu=game:GetService("VirtualUser")
                vu:Button2Down(Vector2.new(0,0),Cam.CFrame) task.wait(0.1) vu:Button2Up(Vector2.new(0,0),Cam.CFrame)
            end
        end
    end) end
end)
Sec(MiscP,"s_chat")
Toggle(MiscP,"chat_spam",function(v)
    _G.CloudServices.ChatSpam=v
    if v then task.spawn(function()
        while _G.CloudServices.ChatSpam do task.wait(_G.CloudServices.ChatDelay)
            if _G.CloudServices.ChatSpam then
                pcall(function()
                    RepStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(_G.CloudServices.ChatMsg,"All")
                end)
            end
        end
    end) end
end)
Sec(MiscP,"s_ui_sec")
Toggle(MiscP,"hide_gui",function(v)
    _G.CloudServices.HideGuis=v
    for _,g in pairs(LP.PlayerGui:GetChildren()) do
        if g~=SG and g:IsA("ScreenGui") then g.Enabled=not v end
    end
end)

UIS.InputBegan:Connect(function(i)
    if _G.CloudServices.ClickTP and i.UserInputType==Enum.UserInputType.MouseButton1
    and UIS:IsKeyDown(Enum.KeyCode.LeftControl) and LP.Character then
        LP.Character:MoveTo(Mouse.Hit.p)
    end
end)
task.spawn(function()
    while true do task.wait()
        if _G.CloudServices.AutoClicker then pcall(function() mouse1click() end) end
    end
end)

-- ============================================================
--  SETTINGS PAGE
-- ============================================================
Sec(SettP,"s_appearance")
Toggle(SettP,"particles",function(v) _G.CloudServices.Particles=v end,true)
Sec(SettP,"s_lang_sec")
Drop(SettP,"language",{"spanish","english"},function(v)
    _G.CloudServices.Lang=(v=="spanish" and "ES" or "EN")
    UpdateLang() Notif(L("n_lang"),2)
end)
Sec(SettP,"s_server")
Btn(SettP,"rejoin",function()
    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,LP)
end)
Btn(SettP,"destroy_ui",function()
    SG:Destroy() pcall(function() FOVCircle:Remove() end)
end)

-- ============================================================
--  DRAG
-- ============================================================
local drag,dragSt,dragOrig
TB.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 then
        drag=true dragSt=i.Position dragOrig=MF.Position
    end
end)
UIS.InputChanged:Connect(function(i)
    if drag and i.UserInputType==Enum.UserInputType.MouseMovement then
        local d=i.Position-dragSt
        MF.Position=UDim2.new(dragOrig.X.Scale,dragOrig.X.Offset+d.X,dragOrig.Y.Scale,dragOrig.Y.Offset+d.Y)
    end
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end
end)

-- Animated scan line
local ScanLine = Instance.new("Frame",MF)
ScanLine.Size = UDim2.new(1,0,0,2)
ScanLine.Position = UDim2.new(0,0,0,0)
ScanLine.BackgroundColor3 = Color3.fromRGB(200,100,255)
ScanLine.BackgroundTransparency = 0.55
ScanLine.BorderSizePixel = 0
ScanLine.ZIndex = 10
local ScanGrad = Instance.new("UIGradient",ScanLine)
ScanGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,0,0)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(200,80,255)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(200,80,255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0,0,0)),
})
task.spawn(function()
    while MF and MF.Parent do
        TweenSvc:Create(ScanLine,TweenInfo.new(2.2,Enum.EasingStyle.Linear),{Position=UDim2.new(0,0,1.05,0)}):Play()
        task.wait(2.3)
        ScanLine.Position = UDim2.new(0,0,-0.02,0)
    end
end)

-- ============================================================
--  INSERT TOGGLE
-- ============================================================
local menuVis=true
UIS.InputBegan:Connect(function(i,g)
    if not g and i.KeyCode==Enum.KeyCode.Insert then
        menuVis=not menuVis
        MF.Visible=true
        TweenSvc:Create(MF,TweenInfo.new(0.26,Enum.EasingStyle.Quart),{
            Size=menuVis and UDim2.new(0,860,0,640) or UDim2.new(0,860,0,0),
            BackgroundTransparency=menuVis and 0.14 or 1
        }):Play()
        if not menuVis then task.delay(0.28,function() MF.Visible=false end) end
    end
end)

-- ============================================================
--  OPEN FIRST TAB
-- ============================================================
do
    local first=TabScroll:FindFirstChildOfClass("TextButton")
    if first then first:SimulateClick() end
end

-- ============================================================
--  INIT
-- ============================================================
UpdateLang()
StartParticles()
task.delay(0.7,function() Notif(L("n_loaded"),4) end)
print("CLOUD SERVICES V13 // BLACK STORM // GLASS | INSERT to toggle")
print("NAME BUBBLE SYSTEM: 10 styles available! Shows your name for ALL players!")