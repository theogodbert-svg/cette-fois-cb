--========================================================--
--        ROBLOX STUDIO - ESP + AIM LOCK + HEALTH BAR
--        LocalScript
--        StarterPlayer > StarterPlayerScripts
--========================================================--

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = workspace.CurrentCamera

--========================================================--
-- CONFIGURATION
--========================================================--

local Settings = {

    -- ESP activé automatiquement
    ESPBox = true,
    ESPLine = true,
    ESPHealthBar = true,

    -- Aim Lock désactivé au démarrage
    AimLock = false,

    -- FOV
    ShowFOV = true,
    FOVRadius = 150,

    -- Vitesse des couleurs
    RainbowSpeed = 0.4
}

--========================================================--
-- SUPPRESSION ANCIENNE INTERFACE
--========================================================--

local OldGui = PlayerGui:FindFirstChild(
    "ESP_AimLock_GUI"
)

if OldGui then
    OldGui:Destroy()
end

--========================================================--
-- GUI PRINCIPALE
--========================================================--

local ScreenGui = Instance.new(
    "ScreenGui"
)

ScreenGui.Name =
    "ESP_AimLock_GUI"

ScreenGui.ResetOnSpawn =
    false

ScreenGui.IgnoreGuiInset =
    true

ScreenGui.Parent =
    PlayerGui

--========================================================--
-- COULEUR ARC-EN-CIEL
--========================================================--

local function GetRainbowColor()

    return Color3.fromHSV(

        (tick() * Settings.RainbowSpeed) % 1,

        1,

        1

    )

end

--========================================================--
-- FOV CIRCLE
--========================================================--

local FOVCircle = Instance.new(
    "Frame"
)

FOVCircle.Name =
    "FOVCircle"

FOVCircle.Size =
    UDim2.fromOffset(

        Settings.FOVRadius * 2,

        Settings.FOVRadius * 2

    )

FOVCircle.AnchorPoint =
    Vector2.new(
        0.5,
        0.5
    )

FOVCircle.Position =
    UDim2.fromScale(
        0.5,
        0.5
    )

FOVCircle.BackgroundTransparency =
    1

FOVCircle.Visible =
    Settings.ShowFOV

FOVCircle.Parent =
    ScreenGui

local FOVCorner =
    Instance.new(
        "UICorner"
    )

FOVCorner.CornerRadius =
    UDim.new(
        1,
        0
    )

FOVCorner.Parent =
    FOVCircle

local FOVStroke =
    Instance.new(
        "UIStroke"
    )

FOVStroke.Thickness =
    2

FOVStroke.Parent =
    FOVCircle

--========================================================--
-- MENU PRINCIPAL
--========================================================--

local Main = Instance.new(
    "Frame"
)

Main.Name =
    "Main"

Main.Size =
    UDim2.fromOffset(
        360,
        430
    )

Main.Position =
    UDim2.fromScale(
        0.5,
        0.5
    )

Main.AnchorPoint =
    Vector2.new(
        0.5,
        0.5
    )

Main.BackgroundColor3 =
    Color3.fromRGB(
        25,
        25,
        30
    )

Main.BorderSizePixel =
    0

Main.Visible =
    true

Main.Parent =
    ScreenGui

local MainCorner =
    Instance.new(
        "UICorner"
    )

MainCorner.CornerRadius =
    UDim.new(
        0,
        12
    )

MainCorner.Parent =
    Main

local MainStroke =
    Instance.new(
        "UIStroke"
    )

MainStroke.Thickness =
    2

MainStroke.Parent =
    Main

--========================================================--
-- BARRE DU TITRE
--========================================================--

local TitleBar =
    Instance.new(
        "Frame"
    )

TitleBar.Size =
    UDim2.new(
        1,
        0,
        0,
        55
    )

TitleBar.BackgroundTransparency =
    1

TitleBar.Parent =
    Main

local Title =
    Instance.new(
        "TextLabel"
    )

Title.Size =
    UDim2.new(
        1,
        -20,
        1,
        0
    )

Title.Position =
    UDim2.fromOffset(
        10,
        0
    )

Title.BackgroundTransparency =
    1

Title.Text =
    "ESP  •  AIM LOCK"

Title.TextColor3 =
    Color3.new(
        1,
        1,
        1
    )

Title.TextSize =
    21

Title.Font =
    Enum.Font.GothamBold

Title.TextXAlignment =
    Enum.TextXAlignment.Left

Title.Parent =
    TitleBar

--========================================================--
-- BOUTON DE SECTION
--========================================================--

local function CreateSectionButton(
    Parent,
    Text,
    Position
)

    local Button =
        Instance.new(
            "TextButton"
        )

    Button.Size =
        UDim2.new(
            1,
            -30,
            0,
            42
        )

    Button.Position =
        Position

    Button.BackgroundColor3 =
        Color3.fromRGB(
            45,
            45,
            55
        )

    Button.BorderSizePixel =
        0

    Button.Text =
        Text

    Button.TextColor3 =
        Color3.new(
            1,
            1,
            1
        )

    Button.TextSize =
        15

    Button.Font =
        Enum.Font.GothamBold

    Button.Parent =
        Parent

    local Corner =
        Instance.new(
            "UICorner"
        )

    Corner.CornerRadius =
        UDim.new(
            0,
            7
        )

    Corner.Parent =
        Button

    return Button

end

--========================================================--
-- SECTION ESP
--========================================================--

local ESPHeader =
    CreateSectionButton(

        Main,

        "ESP     ▼",

        UDim2.fromOffset(
            15,
            70
        )

    )

local ESPFrame =
    Instance.new(
        "Frame"
    )

ESPFrame.Size =
    UDim2.new(
        1,
        -30,
        0,
        105
    )

ESPFrame.Position =
    UDim2.fromOffset(
        15,
        120
    )

ESPFrame.BackgroundColor3 =
    Color3.fromRGB(
        35,
        35,
        43
    )

ESPFrame.BorderSizePixel =
    0

ESPFrame.Parent =
    Main

local ESPFrameCorner =
    Instance.new(
        "UICorner"
    )

ESPFrameCorner.CornerRadius =
    UDim.new(
        0,
        7
    )

ESPFrameCorner.Parent =
    ESPFrame

--========================================================--
-- CHECKBOX
--========================================================--

local function CreateCheckbox(

    Parent,

    Text,

    Position,

    InitialValue,

    Callback

)

    local Button =
        Instance.new(
            "TextButton"
        )

    Button.Size =
        UDim2.new(
            1,
            -20,
            0,
            40
        )

    Button.Position =
        Position

    Button.BackgroundTransparency =
        1

    Button.Text =
        ""

    Button.Parent =
        Parent

    local Box =
        Instance.new(
            "Frame"
        )

    Box.Size =
        UDim2.fromOffset(
            22,
            22
        )

    Box.Position =
        UDim2.fromOffset(
            0,
            9
        )

    Box.BackgroundColor3 =

        InitialValue

        and Color3.fromRGB(
            0,
            255,
            150
        )

        or Color3.fromRGB(
            60,
            60,
            70
        )

    Box.BorderSizePixel =
        0

    Box.Parent =
        Button

    local BoxCorner =
        Instance.new(
            "UICorner"
        )

    BoxCorner.CornerRadius =
        UDim.new(
            0,
            5
        )

    BoxCorner.Parent =
        Box

    local Check =
        Instance.new(
            "TextLabel"
        )

    Check.Size =
        UDim2.fromScale(
            1,
            1
        )

    Check.BackgroundTransparency =
        1

    Check.Text =

        InitialValue
        and "✓"
        or ""

    Check.TextColor3 =
        Color3.new(
            1,
            1,
            1
        )

    Check.TextSize =
        16

    Check.Font =
        Enum.Font.GothamBold

    Check.Parent =
        Box

    local Label =
        Instance.new(
            "TextLabel"
        )

    Label.Size =
        UDim2.new(
            1,
            -35,
            1,
            0
        )

    Label.Position =
        UDim2.fromOffset(
            35,
            0
        )

    Label.BackgroundTransparency =
        1

    Label.Text =
        Text

    Label.TextColor3 =
        Color3.new(
            1,
            1,
            1
        )

    Label.TextSize =
        14

    Label.Font =
        Enum.Font.Gotham

    Label.TextXAlignment =
        Enum.TextXAlignment.Left

    Label.Parent =
        Button

    local Enabled =
        InitialValue

    Button.MouseButton1Click:Connect(

        function()

            Enabled =
                not Enabled

            if Enabled then

                Box.BackgroundColor3 =
                    Color3.fromRGB(
                        0,
                        255,
                        150
                    )

                Check.Text =
                    "✓"

            else

                Box.BackgroundColor3 =
                    Color3.fromRGB(
                        60,
                        60,
                        70
                    )

                Check.Text =
                    ""

            end

            Callback(
                Enabled
            )

        end

    )

end

--========================================================--
-- ESP BOX ACTIVÉ PAR DÉFAUT
--========================================================--

CreateCheckbox(

    ESPFrame,

    "ESP BOX",

    UDim2.fromOffset(
        10,
        5
    ),

    true,

    function(Value)

        Settings.ESPBox =
            Value

    end

)

--========================================================--
-- ESP LINE ACTIVÉ PAR DÉFAUT
--========================================================--

CreateCheckbox(

    ESPFrame,

    "LIGNE",

    UDim2.fromOffset(
        10,
        55
    ),

    true,

    function(Value)

        Settings.ESPLine =
            Value

    end

)

--========================================================--
-- AIM LOCK
--========================================================--

local AimHeader =
    CreateSectionButton(

        Main,

        "AIM LOCK     ▼",

        UDim2.fromOffset(
            15,
            240
        )

    )

local AimFrame =
    Instance.new(
        "Frame"
    )

AimFrame.Size =
    UDim2.new(
        1,
        -30,
        0,
        145
    )

AimFrame.Position =
    UDim2.fromOffset(
        15,
        290
    )

AimFrame.BackgroundColor3 =
    Color3.fromRGB(
        35,
        35,
        43
    )

AimFrame.BorderSizePixel =
    0

AimFrame.Parent =
    Main

local AimCorner =
    Instance.new(
        "UICorner"
    )

AimCorner.CornerRadius =
    UDim.new(
        0,
        7
    )

AimCorner.Parent =
    AimFrame

--========================================================--
-- AIM LOCK CHECKBOX
--========================================================--

CreateCheckbox(

    AimFrame,

    "AIM LOCK",

    UDim2.fromOffset(
        10,
        5
    ),

    false,

    function(Value)

        Settings.AimLock =
            Value

    end

)

--========================================================--
-- FOV CHECKBOX
--========================================================--

CreateCheckbox(

    AimFrame,

    "AFFICHER LE FOV",

    UDim2.fromOffset(
        10,
        50
    ),

    true,

    function(Value)

        Settings.ShowFOV =
            Value

        FOVCircle.Visible =
            Value

    end

)

--========================================================--
-- FOV LABEL
--========================================================--

local FOVLabel =
    Instance.new(
        "TextLabel"
    )

FOVLabel.Size =
    UDim2.new(
        1,
        -20,
        0,
        25
    )

FOVLabel.Position =
    UDim2.fromOffset(
        10,
        100
    )

FOVLabel.BackgroundTransparency =
    1

FOVLabel.Text =
    "Taille du FOV : "
    .. Settings.FOVRadius

FOVLabel.TextColor3 =
    Color3.new(
        1,
        1,
        1
    )

FOVLabel.TextSize =
    13

FOVLabel.Font =
    Enum.Font.Gotham

FOVLabel.TextXAlignment =
    Enum.TextXAlignment.Left

FOVLabel.Parent =
    AimFrame

--========================================================--
-- SLIDER FOV
--========================================================--

local Slider =
    Instance.new(
        "TextButton"
    )

Slider.Size =
    UDim2.new(
        1,
        -20,
        0,
        8
    )

Slider.Position =
    UDim2.fromOffset(
        10,
        130
    )

Slider.BackgroundColor3 =
    Color3.fromRGB(
        70,
        70,
        80
    )

Slider.BorderSizePixel =
    0

Slider.Text =
    ""

Slider.Parent =
    AimFrame

local SliderCorner =
    Instance.new(
        "UICorner"
    )

SliderCorner.CornerRadius =
    UDim.new(
        1,
        0
    )

SliderCorner.Parent =
    Slider

local function UpdateFOV(
    MouseX
)

    local RelativeX =
        math.clamp(

            MouseX
            - Slider.AbsolutePosition.X,

            0,

            Slider.AbsoluteSize.X

        )

    local Percent =
        RelativeX
        / Slider.AbsoluteSize.X

    Settings.FOVRadius =
        math.floor(

            50
            + Percent * 300

        )

    FOVLabel.Text =
        "Taille du FOV : "
        .. Settings.FOVRadius

    FOVCircle.Size =
        UDim2.fromOffset(

            Settings.FOVRadius * 2,

            Settings.FOVRadius * 2

        )

end

Slider.MouseButton1Down:Connect(

    function()

        local MousePosition =
            UserInputService:GetMouseLocation()

        UpdateFOV(
            MousePosition.X
        )

        local Connection

        Connection =
            UserInputService.InputChanged:Connect(

                function(Input)

                    if Input.UserInputType
                        == Enum.UserInputType.MouseMovement then

                        UpdateFOV(
                            Input.Position.X
                        )

                    end

                end

            )

        local EndConnection

        EndConnection =
            UserInputService.InputEnded:Connect(

                function(Input)

                    if Input.UserInputType
                        == Enum.UserInputType.MouseButton1 then

                        Connection:Disconnect()

                        EndConnection:Disconnect()

                    end

                end

            )

    end

)

--========================================================--
-- OUVRIR / FERMER SECTIONS
--========================================================--

local ESPOpen =
    true

ESPHeader.MouseButton1Click:Connect(

    function()

        ESPOpen =
            not ESPOpen

        ESPFrame.Visible =
            ESPOpen

        ESPHeader.Text =

            ESPOpen

            and "ESP     ▼"

            or "ESP     ▶"

    end

)

local AimOpen =
    true

AimHeader.MouseButton1Click:Connect(

    function()

        AimOpen =
            not AimOpen

        AimFrame.Visible =
            AimOpen

        AimHeader.Text =

            AimOpen

            and "AIM LOCK     ▼"

            or "AIM LOCK     ▶"

    end

)

--========================================================--
-- MENU DÉPLAÇABLE
--========================================================--

local Dragging =
    false

local DragStart

local StartPosition

TitleBar.InputBegan:Connect(

    function(Input)

        if Input.UserInputType
            == Enum.UserInputType.MouseButton1 then

            Dragging =
                true

            DragStart =
                Input.Position

            StartPosition =
                Main.Position

        end

    end

)

UserInputService.InputChanged:Connect(

    function(Input)

        if Dragging
            and Input.UserInputType
            == Enum.UserInputType.MouseMovement then

            local Delta =
                Input.Position
                - DragStart

            Main.Position =

                UDim2.new(

                    StartPosition.X.Scale,

                    StartPosition.X.Offset
                    + Delta.X,

                    StartPosition.Y.Scale,

                    StartPosition.Y.Offset
                    + Delta.Y

                )

        end

    end

)

UserInputService.InputEnded:Connect(

    function(Input)

        if Input.UserInputType
            == Enum.UserInputType.MouseButton1 then

            Dragging =
                false

        end

    end

)

--========================================================--
-- RIGHT SHIFT
--========================================================--

UserInputService.InputBegan:Connect(

    function(Input, Processed)

        if Processed then
            return
        end

        if Input.KeyCode
            == Enum.KeyCode.RightShift then

            Main.Visible =
                not Main.Visible

        end

    end

)

--========================================================--
-- CRÉATION ESP
--========================================================--

local ESPObjects =
    {}

local function CreateESP(
    Player
)

    if Player ==
        LocalPlayer then

        return

    end

    --====================================================--
    -- BOX ESP
    --====================================================--

    local Box =
        Instance.new(
            "Frame"
        )

    Box.Name =
        "ESPBox"

    Box.BackgroundTransparency =
        1

    Box.BorderSizePixel =
        0

    Box.Visible =
        false

    Box.Parent =
        ScreenGui

    local BoxStroke =
        Instance.new(
            "UIStroke"
        )

    BoxStroke.Thickness =
        2

    BoxStroke.Parent =
        Box

    --====================================================--
    -- BARRE DE VIE - CONTOUR
    --====================================================--

    local HealthBarBackground =
        Instance.new(
            "Frame"
        )

    HealthBarBackground.Name =
        "HealthBarBackground"

    HealthBarBackground.BackgroundColor3 =
        Color3.fromRGB(
            35,
            35,
            35
        )

    HealthBarBackground.BorderSizePixel =
        0

    HealthBarBackground.Visible =
        false

    HealthBarBackground.Parent =
        ScreenGui

    --====================================================--
    -- BARRE DE VIE - REMPLISSAGE
    --====================================================--

    local HealthBar =
        Instance.new(
            "Frame"
        )

    HealthBar.Name =
        "HealthBar"

    HealthBar.AnchorPoint =
        Vector2.new(
            0,
            1
        )

    HealthBar.Position =
        UDim2.fromScale(
            0,
            1
        )

    HealthBar.Size =
        UDim2.new(
            1,
            0,
            1,
            0
        )

    HealthBar.BorderSizePixel =
        0

    HealthBar.BackgroundColor3 =
        Color3.fromRGB(
            0,
            255,
            0
        )

    HealthBar.Parent =
        HealthBarBackground

    --====================================================--
    -- LIGNE ESP
    --====================================================--

    local Line =
        Instance.new(
            "Frame"
        )

    Line.Name =
        "ESPLine"

    Line.AnchorPoint =
        Vector2.new(
            0,
            0.5
        )

    Line.BorderSizePixel =
        0

    Line.Visible =
        false

    Line.Parent =
        ScreenGui

    --====================================================--
    -- STOCKAGE
    --====================================================--

    ESPObjects[Player] = {

        Box =
            Box,

        BoxStroke =
            BoxStroke,

        HealthBarBackground =
            HealthBarBackground,

        HealthBar =
            HealthBar,

        Line =
            Line

    }

end

--========================================================--
-- JOUEURS DÉJÀ PRÉSENTS
--========================================================--

for _, Player in
    ipairs(
        Players:GetPlayers()
    ) do

    CreateESP(
        Player
    )

end

--========================================================--
-- NOUVEAUX JOUEURS
--========================================================--

Players.PlayerAdded:Connect(

    function(Player)

        CreateESP(
            Player
        )

    end

)

--========================================================--
-- JOUEUR DÉCONNECTÉ
--========================================================--

Players.PlayerRemoving:Connect(

    function(Player)

        local Objects =
            ESPObjects[Player]

        if Objects then

            Objects.Box:Destroy()

            Objects.HealthBarBackground:Destroy()

            Objects.Line:Destroy()

            ESPObjects[Player] =
                nil

        end

    end

)

--========================================================--
-- VÉRIFICATION VISIBILITÉ
--========================================================--

local function IsVisible(

    Character,

    Part

)

    local Origin =
        Camera.CFrame.Position

    local Direction =
        Part.Position
        - Origin

    local Params =
        RaycastParams.new()

    Params.FilterType =
        Enum.RaycastFilterType.Exclude

    Params.FilterDescendantsInstances = {

        LocalPlayer.Character

    }

    local Result =
        workspace:Raycast(

            Origin,

            Direction,

            Params

        )

    if not Result then

        return true

    end

    return Result.Instance:IsDescendantOf(

        Character

    )

end

--========================================================--
-- CIBLE LA PLUS PROCHE
--========================================================--

local function GetClosestPlayer()

    local ClosestPlayer =
        nil

    local ClosestDistance =
        Settings.FOVRadius

    local ScreenCenter =
        Vector2.new(

            Camera.ViewportSize.X / 2,

            Camera.ViewportSize.Y / 2

        )

    for _, Player in
        ipairs(
            Players:GetPlayers()
        ) do

        if Player
            ~= LocalPlayer then

            local Character =
                Player.Character

            if Character then

                local Humanoid =
                    Character:FindFirstChildOfClass(
                        "Humanoid"
                    )

                local UpperTorso =
                    Character:FindFirstChild(
                        "UpperTorso"
                    )

                if Humanoid
                    and Humanoid.Health > 0
                    and UpperTorso then

                    local Position,
                        OnScreen =

                        Camera:WorldToViewportPoint(

                            UpperTorso.Position

                        )

                    if OnScreen then

                        local Distance =

                            (

                                Vector2.new(

                                    Position.X,

                                    Position.Y

                                )

                                - ScreenCenter

                            ).Magnitude

                        if Distance
                            <= ClosestDistance then

                            if IsVisible(

                                Character,

                                UpperTorso

                            ) then

                                ClosestDistance =
                                    Distance

                                ClosestPlayer =
                                    Player

                            end

                        end

                    end

                end

            end

        end

    end

    return ClosestPlayer

end

--========================================================--
-- BOUCLE PRINCIPALE
--========================================================--

RunService.RenderStepped:Connect(

    function()

        local RainbowColor =
            GetRainbowColor()

        MainStroke.Color =
            RainbowColor

        FOVStroke.Color =
            RainbowColor

        --================================================--
        -- ESP
        --================================================--

        for Player,
            Objects in
            pairs(
                ESPObjects
            ) do

            local Character =
                Player.Character

            if Character then

                local Humanoid =
                    Character:FindFirstChildOfClass(
                        "Humanoid"
                    )

                local Root =
                    Character:FindFirstChild(
                        "HumanoidRootPart"
                    )

                if Humanoid
                    and Humanoid.Health > 0
                    and Root then

                    local Position,
                        OnScreen =

                        Camera:WorldToViewportPoint(

                            Root.Position

                        )

                    if OnScreen then

                        --================================================--
                        -- BOX 2D ADAPTÉE AU JOUEUR
                        --================================================--

                        local MinX =
                            math.huge

                        local MaxX =
                            -math.huge

                        local MinY =
                            math.huge

                        local MaxY =
                            -math.huge

                        local HasVisiblePart =
                            false

                        for _, Part in
                            ipairs(
                                Character:GetChildren()
                            ) do

                            if Part:IsA(
                                "BasePart"
                            ) then

                                local PartPosition,
                                    PartVisible =

                                    Camera:WorldToViewportPoint(

                                        Part.Position

                                    )

                                if PartVisible then

                                    local HalfSize =

                                        Part.Size.Magnitude
                                        / 2

                                    local TopLeft =

                                        Camera:WorldToViewportPoint(

                                            Part.Position

                                            + Vector3.new(

                                                -HalfSize,

                                                HalfSize,

                                                0

                                            )

                                        )

                                    local BottomRight =

                                        Camera:WorldToViewportPoint(

                                            Part.Position

                                            + Vector3.new(

                                                HalfSize,

                                                -HalfSize,

                                                0

                                            )

                                        )

                                    MinX =
                                        math.min(

                                            MinX,

                                            TopLeft.X,

                                            BottomRight.X

                                        )

                                    MaxX =
                                        math.max(

                                            MaxX,

                                            TopLeft.X,

                                            BottomRight.X

                                        )

                                    MinY =
                                        math.min(

                                            MinY,

                                            TopLeft.Y,

                                            BottomRight.Y

                                        )

                                    MaxY =
                                        math.max(

                                            MaxY,

                                            TopLeft.Y,

                                            BottomRight.Y

                                        )

                                    HasVisiblePart =
                                        true

                                end

                            end

                        end

                        if HasVisiblePart then

                            local BoxWidth =
                                MaxX - MinX

                            local BoxHeight =
                                MaxY - MinY

                            -- Marge très petite
                            local Padding =
                                2

                            --================================================--
                            -- BOX
                            --================================================--

                            Objects.Box.Position =

                                UDim2.fromOffset(

                                    MinX
                                    - Padding,

                                    MinY
                                    - Padding

                                )

                            Objects.Box.Size =

                                UDim2.fromOffset(

                                    BoxWidth
                                    + Padding * 2,

                                    BoxHeight
                                    + Padding * 2

                                )

                            Objects.BoxStroke.Color =
                                RainbowColor

                            Objects.Box.Visible =
                                Settings.ESPBox

                            --================================================--
                            -- BARRE DE VIE
                            --================================================--

                            local HealthPercent =

                                math.clamp(

                                    Humanoid.Health
                                    / Humanoid.MaxHealth,

                                    0,

                                    1

                                )

                            -- Largeur de la barre
                            local HealthBarWidth =
                                4

                            -- Espace entre la barre et la box
                            local HealthBarSpacing =
                                5

                            -- Position de la barre
                            Objects.HealthBarBackground.Position =

                                UDim2.fromOffset(

                                    MinX
                                    - Padding
                                    - HealthBarSpacing
                                    - HealthBarWidth,

                                    MinY
                                    - Padding

                                )

                            -- Taille du contour
                            Objects.HealthBarBackground.Size =

                                UDim2.fromOffset(

                                    HealthBarWidth,

                                    BoxHeight
                                    + Padding * 2

                                )

                            -- Mise à jour de la vie
                            Objects.HealthBar.Size =

                                UDim2.new(

                                    1,

                                    0,

                                    HealthPercent,

                                    0

                                )

                            -- Couleur de la barre selon la vie
                            Objects.HealthBar.BackgroundColor3 =

                                Color3.fromRGB(

                                    255
                                    * (1 - HealthPercent),

                                    255
                                    * HealthPercent,

                                    0

                                )

                            Objects.HealthBarBackground.Visible =
                                Settings.ESPHealthBar

                            Objects.HealthBar.Visible =
                                Settings.ESPHealthBar

                        else

                            Objects.Box.Visible =
                                false

                            Objects.HealthBarBackground.Visible =
                                false

                        end

                        --================================================--
                        -- LIGNE ESP
                        --================================================--

                        local Center =

                            Vector2.new(

                                Camera.ViewportSize.X
                                / 2,

                                Camera.ViewportSize.Y

                            )

                        local TargetPosition =

                            Vector2.new(

                                Position.X,

                                Position.Y

                            )

                        local Delta =

                            TargetPosition
                            - Center

                        Objects.Line.Position =

                            UDim2.fromOffset(

                                Center.X,

                                Center.Y

                            )

                        Objects.Line.Size =

                            UDim2.fromOffset(

                                Delta.Magnitude,

                                2

                            )

                        Objects.Line.Rotation =

                            math.deg(

                                math.atan2(

                                    Delta.Y,

                                    Delta.X

                                )

                            )

                        Objects.Line.BackgroundColor3 =
                            RainbowColor

                        Objects.Line.Visible =
                            Settings.ESPLine

                    else

                        Objects.Box.Visible =
                            false

                        Objects.HealthBarBackground.Visible =
                            false

                        Objects.Line.Visible =
                            false

                    end

                else

                    Objects.Box.Visible =
                        false

                    Objects.HealthBarBackground.Visible =
                        false

                    Objects.Line.Visible =
                        false

                end

            else

                Objects.Box.Visible =
                    false

                Objects.HealthBarBackground.Visible =
                    false

                Objects.Line.Visible =
                    false

            end

        end

        --================================================--
        -- AIM LOCK
        --================================================--

        if Settings.AimLock then

            local Target =
                GetClosestPlayer()

            if Target
                and Target.Character then

                local UpperTorso =
                    Target.Character:FindFirstChild(
                        "UpperTorso"
                    )

                if UpperTorso then

                    Camera.CFrame =

                        CFrame.lookAt(

                            Camera.CFrame.Position,

                            UpperTorso.Position

                        )

                end

            end

        end

    end

)