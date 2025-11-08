--[[
    Script de Servidor: RobloxStudioUI.lua
    Ubicación sugerida: ServerScriptService

    Este script crea una interfaz de usuario (UI) que imita la apariencia de Roblox Studio,
    siguiendo la estructura y los colores de la imagen proporcionada.
    
    NOTA IMPORTANTE: La interactividad (clics en botones, etc.) debe ser manejada por LocalScripts
    dentro de los elementos de la UI, ya que los ServerScripts no pueden manejar la entrada del jugador
    directamente en la interfaz. Por ahora, solo se crea la estructura visual.
--]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local Players = game:GetService("Players")

-- ====================================================================================================
-- 1. CONFIGURACIÓN DE ESTILOS Y COLORES (Basado en la imagen de Roblox Studio)
-- ====================================================================================================

local STYLES = {
    -- Colores
    BackgroundColor = Color3.fromRGB(240, 240, 240), -- Fondo general de la UI (gris claro, para el fondo de los paneles)
    ToolbarColor = Color3.fromRGB(255, 255, 255), -- Color de la barra de herramientas (blanco)
    ButtonColor = Color3.fromRGB(240, 240, 240), -- Color de los botones inactivos (gris claro)
    AccentColor = Color3.fromRGB(0, 120, 215), -- Color de acento (azul para el botón "Select")
    TextColor = Color3.fromRGB(0, 0, 0), -- Color del texto (negro)
    
    -- Tamaños y Posiciones
    ToolbarHeight = 36, -- Altura de la barra de herramientas superior en píxeles
    PanelWidth = 250, -- Ancho del panel lateral en píxeles
    
    -- Fuentes
    Font = Enum.Font.SourceSansBold,
}

-- ====================================================================================================
-- 2. FUNCIÓN DE AYUDA PARA CREAR ELEMENTOS DE UI
-- ====================================================================================================

local function createUIElement(className, properties, parent)
    local element = Instance.new(className)
    for prop, value in pairs(properties) do
        element[prop] = value
    end
    if parent then
        element.Parent = parent
    end
    return element
end

-- ====================================================================================================
-- 3. CREACIÓN DE LA ESTRUCTURA PRINCIPAL (ScreenGui)
-- ====================================================================================================

local studioGui = createUIElement("ScreenGui", {
    Name = "StudioUI_Replica",
    IgnoreGuiInset = true, -- Ignora la barra superior de Roblox para ocupar toda la pantalla
})

-- ====================================================================================================
-- 4. CREACIÓN DE LA BARRA DE HERRAMIENTAS SUPERIOR
-- ====================================================================================================

local topToolbar = createUIElement("Frame", {
    Name = "TopToolbar",
    Size = UDim2.new(1, 0, 0, STYLES.ToolbarHeight), -- Ancho completo, altura fija
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = STYLES.ToolbarColor,
    BorderSizePixel = 0,
}, studioGui)

-- Contenedor para los botones de la izquierda (FILE, SPLASH, Back to Growing Up)
local tabContainer = createUIElement("Frame", {
    Name = "TabContainer",
    Size = UDim2.new(0, 350, 1, 0), -- Ancho fijo para las pestañas
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = STYLES.ToolbarColor,
    BorderSizePixel = 0,
}, topToolbar)

-- Layout para las pestañas
local tabListLayout = createUIElement("UIListLayout", {
    Name = "TabListLayout",
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    Padding = UDim.new(0, 1), -- Espacio de 1px entre pestañas
}, tabContainer)

-- Función para crear una pestaña
local function createTab(name, isSelected)
    local tab = createUIElement("TextButton", {
        Name = name .. "Tab",
        Text = name,
        Size = UDim2.new(0, 100, 1, 0),
        BackgroundColor3 = STYLES.ToolbarColor,
        TextColor3 = STYLES.TextColor,
        Font = STYLES.Font,
        TextSize = 14,
        BorderSizePixel = 1,
        BorderColor3 = Color3.fromRGB(180, 180, 180),
    }, tabContainer)
    
    if isSelected then
        -- Simular la pestaña activa con un borde inferior
        tab.BorderColor3 = Color3.fromRGB(0, 0, 0)
        tab.BorderSizePixel = 0
        local bottomLine = createUIElement("Frame", {
            Name = "ActiveLine",
            Size = UDim2.new(1, 0, 0, 2),
            Position = UDim2.new(0, 0, 1, -2),
            BackgroundColor3 = STYLES.AccentColor,
            BorderSizePixel = 0,
        }, tab)
    end
    
    return tab
end

createTab("FILE", false)
createTab("SPLASH", true) -- Simular la pestaña activa
createTab("Back to Growing Up", false)

-- Contenedor para los botones de herramientas (Select, Move, Scale, etc.)
local toolContainer = createUIElement("Frame", {
    Name = "ToolContainer",
    Size = UDim2.new(1, -tabContainer.Size.X.Offset, 1, 0), -- Ocupa el espacio restante
    Position = UDim2.new(0, tabContainer.Size.X.Offset, 0, 0),
    BackgroundColor3 = STYLES.ToolbarColor,
    BorderSizePixel = 0,
}, topToolbar)

-- Layout para las herramientas
local toolListLayout = createUIElement("UIListLayout", {
    Name = "ToolListLayout",
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    Padding = UDim.new(0, 1),
    VerticalAlignment = Enum.VerticalAlignment.Center,
}, toolContainer)

-- Función para crear un botón de herramienta
local function createToolButton(name, iconId, isSelected)
    local buttonFrame = createUIElement("Frame", {
        Name = name .. "Frame",
        Size = UDim2.new(0, 50, 1, 0), -- Ajustado para mejor visualización de texto
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, toolContainer)
    
    local button = createUIElement("ImageButton", {
        Name = name .. "Button",
        Image = "rbxassetid://" .. iconId, -- Usar un ID de asset de Roblox para el icono
        BackgroundTransparency = 1,
        Size = UDim2.new(0.8, 0, 0.8, 0),
        Position = UDim2.new(0.1, 0, 0.1, -10), -- Mover hacia arriba para dejar espacio al texto
        ImageColor3 = isSelected and STYLES.AccentColor or STYLES.TextColor,
        ScaleType = Enum.ScaleType.Fit,
    }, buttonFrame)
    
    local label = createUIElement("TextLabel", {
        Name = name .. "Label",
        Text = name,
        Size = UDim2.new(1, 0, 0, 10),
        Position = UDim2.new(0, 0, 1, -10),
        BackgroundTransparency = 1,
        TextColor3 = STYLES.TextColor,
        Font = STYLES.Font,
        TextSize = 10,
    }, buttonFrame)
    
    if isSelected then
        -- Simular el botón seleccionado con un fondo
        buttonFrame.BackgroundColor3 = STYLES.ButtonColor
        buttonFrame.BorderSizePixel = 1
        buttonFrame.BorderColor3 = Color3.fromRGB(180, 180, 180)
    end
    
    return buttonFrame
end

-- NOTA: Los Asset IDs son placeholders. En un proyecto real, se usarían IDs de iconos reales.
-- Usando un ID de icono de Roblox que se parece a un cursor (Select)
local ICON_SELECT = "256560334" 
local ICON_MOVE = "256560334" 
local ICON_SCALE = "256560334" 
local ICON_ROTATE = "256560334" 
local ICON_PLAY = "256560334" 
local ICON_TOOLBOX = "256560334" 
local ICON_PART = "256560334" 

createToolButton("Select", ICON_SELECT, true) -- Botón "Select" seleccionado
createToolButton("Move", ICON_MOVE, false)
createToolButton("Scale", ICON_SCALE, false)
createToolButton("Rotate", ICON_ROTATE, false)
createToolButton("Play", ICON_PLAY, false)
createToolButton("Toolbox", ICON_TOOLBOX, false)
createToolButton("Part", ICON_PART, false)
createToolButton("Insert", ICON_PART, false) -- "Part Insert" en la imagen

-- Botones de acción (Rotate, Move) con campos de texto
local function createActionGroup(label1, value1, label2, value2)
    local groupFrame = createUIElement("Frame", {
        Name = label1 .. "Group",
        Size = UDim2.new(0, 70, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, toolContainer)
    
    local listLayout = createUIElement("UIListLayout", {
        Name = "ListLayout",
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0, 2),
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, groupFrame)
    
    local function createInput(label, value)
        local inputFrame = createUIElement("Frame", {
            Name = label .. "InputFrame",
            Size = UDim2.new(1, 0, 0, 16),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, groupFrame)
        
        local input = createUIElement("TextBox", {
            Name = label .. "Input",
            Text = tostring(value),
            Size = UDim2.new(0, 25, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = STYLES.ButtonColor,
            TextColor3 = STYLES.TextColor,
            Font = STYLES.Font,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Center,
        }, inputFrame)
        
        local labelText = createUIElement("TextLabel", {
            Name = label .. "Label",
            Text = label,
            Size = UDim2.new(1, -25, 1, 0),
            Position = UDim2.new(0, 25, 0, 0),
            BackgroundTransparency = 1,
            TextColor3 = STYLES.TextColor,
            Font = STYLES.Font,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, inputFrame)
    end
    
    createInput(label1, value1)
    createInput(label2, value2)
    
    return groupFrame
end

createActionGroup("Rotate", 5, "Move", 1)

-- ====================================================================================================
-- 5. CREACIÓN DEL PANEL LATERAL DERECHO (Explorer y Properties)
-- ====================================================================================================

local rightPanel = createUIElement("Frame", {
    Name = "RightPanel",
    Size = UDim2.new(0, STYLES.PanelWidth, 1, -STYLES.ToolbarHeight), -- Ancho fijo, altura restante
    Position = UDim2.new(1, -STYLES.PanelWidth, 0, STYLES.ToolbarHeight), -- Anclado a la derecha, debajo de la barra superior
    BackgroundColor3 = STYLES.ToolbarColor,
    BorderSizePixel = 1,
    BorderColor3 = Color3.fromRGB(180, 180, 180),
}, studioGui)

-- Simulación de la barra de arrastre para redimensionar (Drag to resize)
local dragBar = createUIElement("TextLabel", {
    Name = "DragToResize",
    Text = "Drag to resize",
    Size = UDim2.new(0, 10, 0.5, 0), -- Barra delgada
    Position = UDim2.new(1, -STYLES.PanelWidth - 10, 0.25, STYLES.ToolbarHeight), -- A la izquierda del panel
    BackgroundColor3 = Color3.fromRGB(200, 200, 200),
    TextColor3 = Color3.fromRGB(0, 0, 0),
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center,
    Rotation = 90, -- Rotar el texto para que se lea verticalmente
    BorderSizePixel = 0,
}, studioGui)

-- Contenedor principal para Explorer y Properties
local panelListLayout = createUIElement("UIListLayout", {
    Name = "PanelListLayout",
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    Padding = UDim.new(0, 1),
}, rightPanel)

-- Función para crear un panel (Explorer o Properties)
local function createPanel(name, heightScale)
    local panelFrame = createUIElement("Frame", {
        Name = name .. "Panel",
        Size = UDim2.new(1, 0, heightScale, 0), -- Altura escalable
        BackgroundColor3 = STYLES.ButtonColor,
        BorderSizePixel = 1,
        BorderColor3 = Color3.fromRGB(180, 180, 180),
    }, rightPanel)
    
    -- Título del panel
    local titleBar = createUIElement("TextLabel", {
        Name = "TitleBar",
        Text = name,
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Color3.fromRGB(220, 220, 220),
        TextColor3 = STYLES.TextColor,
        Font = STYLES.Font,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = false,
        Text = "  " .. name, -- Añadir espacio para simular el padding
    }, panelFrame)
    
    -- Contenido del panel (simulación de la lista)
    local contentFrame = createUIElement("Frame", {
        Name = "Content",
        Size = UDim2.new(1, 0, 1, -20),
        Position = UDim2.new(0, 0, 0, 20),
        BackgroundColor3 = STYLES.ToolbarColor,
        BorderSizePixel = 0,
    }, panelFrame)
    
    return panelFrame
end

-- Crear el panel Explorer (ocupa 60% de la altura)
local explorerPanel = createPanel("Explorer", 0.6)

-- Simular algunos elementos del Explorer
local explorerContent = explorerPanel:FindFirstChild("Content")
local explorerListLayout = createUIElement("UIListLayout", {
    Name = "ExplorerListLayout",
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    Padding = UDim.new(0, 0),
}, explorerContent)

local function createExplorerItem(name, iconId)
    local itemFrame = createUIElement("Frame", {
        Name = name .. "Item",
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }, explorerContent)
    
    local icon = createUIElement("ImageLabel", {
        Name = "Icon",
        Image = "rbxassetid://" .. iconId,
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(0, 4, 0, 2),
        BackgroundTransparency = 1,
    }, itemFrame)
    
    local label = createUIElement("TextLabel", {
        Name = "Label",
        Text = name,
        Size = UDim2.new(1, -24, 1, 0),
        Position = UDim2.new(0, 24, 0, 0),
        BackgroundTransparency = 1,
        TextColor3 = STYLES.TextColor,
        Font = STYLES.Font,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, itemFrame)
end

-- Placeholders para los iconos del Explorer
local ICON_PLAYERS = "256560334"
local ICON_LIGHTING = "256560334"
local ICON_REPLICATED = "256560334"
local ICON_SERVER = "256560334"

createExplorerItem("Players", ICON_PLAYERS)
createExplorerItem("Lighting", ICON_LIGHTING)
createExplorerItem("ReplicatedFirst", ICON_REPLICATED)
createExplorerItem("ReplicatedStorage", ICON_REPLICATED)
createExplorerItem("ServerScriptService", ICON_SERVER)
createExplorerItem("ServerStorage", ICON_SERVER)

-- Crear el panel Properties (ocupa 40% de la altura)
local propertiesPanel = createPanel("Properties", 0.4)

-- NOTA: El UIListLayout ya maneja la distribución vertical de Explorer y Properties.

-- ====================================================================================================
-- 6. APLICAR LA UI A TODOS LOS JUGADORES
-- ====================================================================================================

-- El script ya inserta la ScreenGui en StarterGui, lo que la hace visible para todos los jugadores.
-- Para que el script funcione, debe estar en ServerScriptService.

studioGui.Parent = StarterGui

print("UI de réplica de Roblox Studio creada y colocada en StarterGui.")
