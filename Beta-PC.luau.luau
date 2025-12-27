--[[
PC SCRİPT
core gui theme: Blue
Made BY HilalWare.Lua
--]]
-- core gui
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

-- Renkler
local TARGET_COLOR = Color3.fromRGB(8, 0, 138)
local COLOR1 = Color3.fromRGB(4, 9, 60)
local COLOR2 = Color3.fromRGB(4, 8, 48)
local COLOR3 = Color3.fromRGB(0, 0, 127)
local COLOR4 = Color3.fromRGB(0, 127, 0)
local COLOR5 = Color3.fromRGB(255, 170, 255)
local COLOR6 = Color3.fromRGB(0, 0, 40)
local COLOR7 = Color3.fromRGB(170, 0, 0)
local COLOR8 = Color3.fromRGB(0, 170, 0)
local COLOR9 = Color3.fromRGB(192, 248, 9)
local COLOR10 = Color3.fromRGB(2, 2, 50)
local COLOR11 = Color3.fromRGB(0, 0, 63)
local COLOR12 = Color3.fromRGB(170, 255, 0)
local COLOR13 = Color3.fromRGB(9, 1, 48)
local COLOR14 = Color3.fromRGB(0, 8, 98)
local COLOR15 = Color3.fromRGB(7, 13, 77)--
local COLOR16 = Color3.fromRGB(195, 221, 14)
local COLOR17 = Color3.fromRGB(190, 248, 0)
local COLOR18 = Color3.fromRGB(255, 0, 0)
local COLOR19 = Color3.fromRGB(248, 0, 0)
local COLOR20 = Color3.fromRGB(232, 248, 9)
local COLOR21 = Color3.fromRGB(213, 255, 18)
local COLOR22 = Color3.fromRGB(255, 217, 0)
local COLOR23 = Color3.fromRGB(49, 255, 0)
local COLOR24 = Color3.fromRGB(0, 117, 237)
local COLOR25 = Color3.fromRGB(233, 0, 0)
local COLOR26 = Color3.fromRGB(0, 0, 70)
local COLOR27 = Color3.fromRGB(0, 170, 127)
local COLOR28 = Color3.fromRGB(0, 0, 50)

-- Güvenli renklendirme fonksiyonu
local function safeSetColor(object, property, color)
    if object and object[property] then
        pcall(function()
            object[property] = color
        end)
    end
end

-- Derin arama fonksiyonu
local function findDeepChild(parent, name)
    if not parent then return nil end
    local queue = {parent}
    while #queue > 0 do
        local current = table.remove(queue, 1)
        if current.Name == name then
            return current
        end
        for _, child in pairs(current:GetChildren()) do
            table.insert(queue, child)
        end
    end
    return nil
end

-- Rapor bölümlerini düzelt
local function fixReportSections()
    pcall(function()
        -- ChatLineReportRoot
        local chatLineReportRoot = CoreGui:FindFirstChild("ChatLineReportRoot")
        if chatLineReportRoot then
            -- StyleProvider'ı bul
            local styleProvider = chatLineReportRoot:FindFirstChild("StyleProvider") or chatLineReportRoot
            
            if styleProvider then
                -- ReportStepHandler'ı bul
                local reportStepHandler = styleProvider:FindFirstChild("ChatLineReportStepHandler") or
                                         findDeepChild(styleProvider, "ChatLineReportStepHandler")
                
                if reportStepHandler then
                    -- Frame'i bul
                    local frame = reportStepHandler:FindFirstChild("Frame") or reportStepHandler
                    
                    if frame then
                        -- ChatLineReportStep'i bul
                        local chatLineReportStep = frame:FindFirstChild("ChatLineReportStep") or
                                                  findDeepChild(frame, "ChatLineReportStep")
                        
                        if chatLineReportStep then
                            -- ImageColor3 veya BackgroundColor3 ayarla
                            if chatLineReportStep:IsA("ImageLabel") or chatLineReportStep:IsA("ImageButton") then
                                chatLineReportStep.ImageColor3 = COLOR13
                            else
                                safeSetColor(chatLineReportStep, "BackgroundColor3", COLOR13)
                            end
                            
                            -- İçindeki text'i ara ve renklendir
                            for _, descendant in pairs(chatLineReportStep:GetDescendants()) do
                                if descendant:IsA("TextLabel") or descendant:IsA("TextBox") then
                                    if descendant:IsA("TextBox") then
                                        descendant.TextColor3 = COLOR12
                                        descendant.PlaceholderColor3 = COLOR12
                                    else
                                        descendant.TextColor3 = COLOR12
                                    end
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end
        
        -- Settings menüsündeki rapor bölümü
        local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
        if RobloxGui then
            local settingsShield = RobloxGui:FindFirstChild("SettingsClippingShield")
            if settingsShield then
                settingsShield = settingsShield:FindFirstChild("SettingsShield")
                if settingsShield then
                    local menuContainer = settingsShield:FindFirstChild("MenuContainer")
                    if menuContainer then
                        local page = menuContainer:FindFirstChild("Page")
                        if page then
                            local pageViewClipper = page:FindFirstChild("PageViewClipper")
                            if pageViewClipper then
                                local pageView = pageViewClipper:FindFirstChild("PageView")
                                if pageView then
                                    local pageViewInnerFrame = pageView:FindFirstChild("PageViewInnerFrame")
                                    if pageViewInnerFrame then
                                        -- Rapor menüsünü ara
                                        local reportMenu = findDeepChild(pageViewInnerFrame, "ReportAbuseMenuNewContainerPage") or
                                                         findDeepChild(pageViewInnerFrame, "ReportAbuseMenu")
                                        
                                        if reportMenu then
                                            -- TextBox'ı ara
                                            local textBox = findDeepChild(reportMenu, "AbuseReportsText")
                                            if not textBox then
                                                textBox = findDeepChild(reportMenu, "TextBox")
                                            end
                                            
                                            if textBox and textBox:IsA("TextBox") then
                                                textBox.TextColor3 = COLOR8
                                                textBox.PlaceholderColor3 = COLOR7
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
end

-- Ana renklendirme döngüsü
coroutine.wrap(function()
    while true do
        task.wait(0.03)
        
        -- TopBar renklendirme
        pcall(function()
            local topBarApp = CoreGui:FindFirstChild("TopBarApp")
            if topBarApp then
                topBarApp = topBarApp:FindFirstChild("TopBarApp")
                if topBarApp then
                    -- MenuIconHolder
                    local menuIconHolder = topBarApp:FindFirstChild("MenuIconHolder")
                    if menuIconHolder then
                        local triggerPoint = menuIconHolder:FindFirstChild("TriggerPoint")
                        if triggerPoint then
                            local iconHitArea = triggerPoint:FindFirstChild("IconHitArea")
                            if iconHitArea then
                                iconHitArea.BackgroundColor3 = TARGET_COLOR
                            end
                        end
                    end
                    
                    -- UnibarLeftFrame
                    local unibarLeftFrame = topBarApp:FindFirstChild("UnibarLeftFrame")
                    if unibarLeftFrame then
                        local unibarMenu = unibarLeftFrame:FindFirstChild("UnibarMenu")
                        if unibarMenu then
                            -- ["2"]["2"]
                            local item2 = unibarMenu:FindFirstChild("2")
                            if item2 then
                                item2 = item2:FindFirstChild("2")
                                if item2 then
                                    item2.BackgroundColor3 = TARGET_COLOR
                                end
                            end
                            
                            -- SubMenuHost.nine_dot
                            local subMenuHost = unibarMenu:FindFirstChild("SubMenuHost")
                            if subMenuHost then
                                local nineDot = subMenuHost:FindFirstChild("nine_dot")
                                if nineDot then
                                    nineDot.BackgroundColor3 = TARGET_COLOR
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- InExperienceAppChatModal
        pcall(function()
            local chatModal = CoreGui:FindFirstChild("InExperienceAppChatModal")
            if chatModal then
                local imageButton = chatModal:FindFirstChild("ImageButton")
                if imageButton then
                    imageButton.BackgroundColor3 = COLOR1
                    imageButton.BackgroundTransparency = 0.4
                end
            end
        end)
        
        -- PlayerMenuScreen
        pcall(function()
            local playerMenuScreen = CoreGui:FindFirstChild("PlayerMenuScreen")
            if playerMenuScreen then
                local playerMenu = playerMenuScreen:FindFirstChild("PlayerMenu")
                if playerMenu then
                    local clippingFrame = playerMenu:FindFirstChild("ClippingFrame")
                    if clippingFrame then
                        local scrollingFrame = clippingFrame:FindFirstChild("ScrollingFrame")
                        if scrollingFrame then
                            local cell1 = scrollingFrame:FindFirstChild("cell 1")
                            if cell1 then
                                local cell = cell1:FindFirstChild("Cell")
                                if cell then
                                    local background = cell:FindFirstChild("Background")
                                    if background then
                                        -- BottomContainer
                                        local bottomContainer = background:FindFirstChild("BottomContainer")
                                        if bottomContainer then
                                            local content = bottomContainer:FindFirstChild("Content")
                                            if content then
                                                content.BackgroundColor3 = COLOR2
                                            end
                                        end
                                        
                                        -- TopContainer
                                        local topContainer = background:FindFirstChild("TopContainer")
                                        if topContainer then
                                            local content = topContainer:FindFirstChild("Content")
                                            if content then
                                                content.BackgroundColor3 = COLOR2
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- PlayerList
        pcall(function()
            local playerList = CoreGui:FindFirstChild("PlayerList")
            if playerList then
                local children = playerList:FindFirstChild("Children")
                if children then
                    local offsetFrame = children:FindFirstChild("OffsetFrame")
                    if offsetFrame then
                        local playerScrollList = offsetFrame:FindFirstChild("PlayerScrollList")
                        if playerScrollList then
                            local sizeOffsetFrame = playerScrollList:FindFirstChild("SizeOffsetFrame")
                            if sizeOffsetFrame then
                                -- TopRoundedRect.DismissIconFrame
                                local topRoundedRect = sizeOffsetFrame:FindFirstChild("TopRoundedRect")
                                if topRoundedRect then
                                    local dismissIconFrame = topRoundedRect:FindFirstChild("DismissIconFrame")
                                    if dismissIconFrame then
                                        dismissIconFrame.BackgroundColor3 = COLOR3
                                        
                                        -- DismissButton.imageLabel
                                        local dismissButton = dismissIconFrame:FindFirstChild("DismissButton")
                                        if dismissButton then
                                            local imageLabel = dismissButton:FindFirstChild("imageLabel")
                                            if imageLabel then
                                                imageLabel.TextColor3 = COLOR9
                                            end
                                        end
                                    end
                                end
                                
                                -- ScrollingFrameContainer
                                local scrollingFrameContainer = sizeOffsetFrame:FindFirstChild("ScrollingFrameContainer")
                                if scrollingFrameContainer then
                                    scrollingFrameContainer.BackgroundColor3 = COLOR3
                                end
                                
                                -- BottomRoundedRect["1"]
                                local bottomRoundedRect = sizeOffsetFrame:FindFirstChild("BottomRoundedRect")
                                if bottomRoundedRect then
                                    local rect1 = bottomRoundedRect:FindFirstChild("1")
                                    if rect1 then
                                        rect1.BackgroundColor3 = COLOR3
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- ExperienceChat
        pcall(function()
            local experienceChat = CoreGui:FindFirstChild("ExperienceChat")
            if experienceChat then
                local appLayout = experienceChat:FindFirstChild("appLayout")
                if appLayout then
                    -- topBorder
                    local topBorder = appLayout:FindFirstChild("topBorder")
                    if topBorder then
                        topBorder.ImageColor3 = COLOR11
                    end
                    
                    -- bottomBorder
                    local bottomBorder = appLayout:FindFirstChild("bottomBorder")
                    if bottomBorder then
                        bottomBorder.ImageColor3 = COLOR11
                    end
                    
                    -- chatWindow
                    local chatWindow = appLayout:FindFirstChild("chatWindow")
                    if chatWindow then
                        chatWindow.BackgroundColor3 = COLOR11
                        
                        -- TopBanner.DotMenu.imageLabel
                        local topBanner = chatWindow:FindFirstChild("TopBanner")
                        if topBanner then
                            local dotMenu = topBanner:FindFirstChild("DotMenu")
                            if dotMenu then
                                local imageLabel = dotMenu:FindFirstChild("imageLabel")
                                if imageLabel then
                                    imageLabel.TextColor3 = COLOR12
                                end
                            end
                        end
                    end
                    
                    -- chatInputBar
                    local chatInputBar = appLayout:FindFirstChild("chatInputBar")
                    if chatInputBar then
                        chatInputBar.BackgroundColor3 = COLOR11
                        
                        local background = chatInputBar:FindFirstChild("Background")
                        if background then
                            local container = background:FindFirstChild("Container")
                            if container then
                                -- TextContainer.TextBoxContainer.TextBox
                                local textContainer = container:FindFirstChild("TextContainer")
                                if textContainer then
                                    local textBoxContainer = textContainer:FindFirstChild("TextBoxContainer")
                                    if textBoxContainer then
                                        local textBox = textBoxContainer:FindFirstChild("TextBox")
                                        if textBox then
                                            textBox.TextColor3 = COLOR12
                                            textBox.PlaceholderColor3 = COLOR12
                                        end
                                    end
                                end
                                
                                -- SendButton.SendIcon
                                local sendButton = container:FindFirstChild("SendButton")
                                if sendButton then
                                    local sendIcon = sendButton:FindFirstChild("SendIcon")
                                    if sendIcon then
                                        sendIcon.TextColor3 = COLOR12
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- Rapor bölümlerini düzelt
        fixReportSections()
        
        -- Settings menüsü
        pcall(function()
            local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
            if RobloxGui then
                local settingsClippingShield = RobloxGui:FindFirstChild("SettingsClippingShield")
                if settingsClippingShield then
                    -- DarkenBackground
                    local darkenBackground = settingsClippingShield:FindFirstChild("DarkenBackground")
                    if darkenBackground then
                        darkenBackground.BackgroundColor3 = COLOR3
                    end
                    
                    local settingsShield = settingsClippingShield:FindFirstChild("SettingsShield")
                    if settingsShield then
                        -- VersionContainer
                        local versionContainer = settingsShield:FindFirstChild("VersionContainer")
                        if versionContainer then
                            versionContainer.Visible = true
                            
                            local overridesLabel = versionContainer:FindFirstChild("OverridesPlayerScriptsLabel")
                            if overridesLabel then
                                overridesLabel.Visible = true
                            end
                            
                            local envLabel = versionContainer:FindFirstChild("EnvironmentLabel")
                            if envLabel then
                                envLabel.Visible = true
                            end
                        end
                        
                        -- MenuContainer
                        local menuContainer = settingsShield:FindFirstChild("MenuContainer")
                        if menuContainer then
                            menuContainer.BackgroundColor3 = COLOR10
                            
                            local page = menuContainer:FindFirstChild("Page")
                            if page then
                                -- HubBar
                                local hubBar = page:FindFirstChild("HubBar")
                                if hubBar then
                                    -- "Made BY HilalWare" text
                                    for _, child in pairs(hubBar:GetChildren()) do
                                        if child:IsA("TextLabel") then
                                            if child.Name ~= "Title" then
                                                child.Text = "Made BY HilalWare"
                                                child.Visible = true
                                                break
                                            end
                                        end
                                    end
                                    
                                    -- TabHeaderContainer
                                    local tabHeaderContainer = hubBar:FindFirstChild("TabHeaderContainer")
                                    if tabHeaderContainer then
                                        local hubBarContainer = tabHeaderContainer:FindFirstChild("HubBarContainer")
                                        if hubBarContainer then
                                            -- PlayersTab
                                            local playersTab = hubBarContainer:FindFirstChild("PlayersTab")
                                            if playersTab then
                                                local tabSelection = playersTab:FindFirstChild("TabSelection")
                                                if tabSelection then
                                                    tabSelection.BackgroundColor3 = COLOR4
                                                end
                                                
                                                local tabLabel = playersTab:FindFirstChild("TabLabel")
                                                if tabLabel then
                                                    local title = tabLabel:FindFirstChild("Title")
                                                    if title then
                                                        title.TextColor3 = COLOR3
                                                    end
                                                    
                                                    local icon = tabLabel:FindFirstChild("Icon")
                                                    if icon then
                                                        icon.TextColor3 = COLOR3
                                                    end
                                                end
                                            end
                                            
                                            -- GameSettingsTab
                                            local gameSettingsTab = hubBarContainer:FindFirstChild("GameSettingsTab")
                                            if gameSettingsTab then
                                                local tabSelection = gameSettingsTab:FindFirstChild("TabSelection")
                                                if tabSelection then
                                                    tabSelection.BackgroundColor3 = COLOR5
                                                end
                                                
                                                local tabLabel = gameSettingsTab:FindFirstChild("TabLabel")
                                                if tabLabel then
                                                    local title = tabLabel:FindFirstChild("Title")
                                                    if title then
                                                        title.TextColor3 = COLOR5
                                                    end
                                                    
                                                    local icon = tabLabel:FindFirstChild("Icon")
                                                    if icon then
                                                        icon.TextColor3 = COLOR5
                                                    end
                                                end
                                            end
                                            
                                            -- ReportAbuseTab
                                            local reportAbuseTab = hubBarContainer:FindFirstChild("ReportAbuseTab")
                                            if reportAbuseTab then
                                                local tabSelection = reportAbuseTab:FindFirstChild("TabSelection")
                                                if tabSelection then
                                                    tabSelection.BackgroundColor3 = COLOR7
                                                end
                                                
                                                local tabLabel = reportAbuseTab:FindFirstChild("TabLabel")
                                                if tabLabel then
                                                    local title = tabLabel:FindFirstChild("Title")
                                                    if title then
                                                        title.TextColor3 = COLOR7
                                                    end
                                                    
                                                    local icon = tabLabel:FindFirstChild("Icon")
                                                    if icon then
                                                        icon.TextColor3 = COLOR7
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                                
                                -- PageViewClipper
                                local pageViewClipper = page:FindFirstChild("PageViewClipper")
                                if pageViewClipper then
                                    local pageView = pageViewClipper:FindFirstChild("PageView")
                                    if pageView then
                                        local pageViewInnerFrame = pageView:FindFirstChild("PageViewInnerFrame")
                                        if pageViewInnerFrame then
                                            -- Players
                                            local players = pageViewInnerFrame:FindFirstChild("Players")
                                            if players then
                                                -- PlayerLabel'lar
                                                for _, child in pairs(players:GetChildren()) do
                                                    if string.find(child.Name, "PlayerLabel") then
                                                        child.BackgroundColor3 = COLOR6
                                                        
                                                        local displayNameLabel = child:FindFirstChild("DisplayNameLabel")
                                                        if displayNameLabel then
                                                            displayNameLabel.TextColor3 = COLOR7
                                                        end
                                                        
                                                        local nameLabel = child:FindFirstChild("NameLabel")
                                                        if nameLabel then
                                                            nameLabel.TextColor3 = COLOR8
                                                        end
                                                    end
                                                end
                                                
                                                -- ImageButton
                                                local imageButton = players:FindFirstChild("ImageButton")
                                                if imageButton then
                                                    imageButton.BackgroundColor3 = COLOR26
                                                    
                                                    local icon = imageButton:FindFirstChild("Icon")
                                                    if icon then
                                                        icon.TextColor3 = COLOR27
                                                    end
                                                    
                                                    local textLabel = imageButton:FindFirstChild("TextLabel")
                                                    if textLabel then
                                                        textLabel.TextColor3 = COLOR12
                                                    end
                                                end
                                            end
                                            
                                            -- Page (settings sayfası)
                                            local pageFrame = pageViewInnerFrame:FindFirstChild("Page")
                                            if pageFrame then
                                                -- VolumeFrame
                                                local volumeFrame = pageFrame:FindFirstChild("VolumeFrame")
                                                if volumeFrame then
                                                    local volumeLabel = volumeFrame:FindFirstChild("VolumeLabel")
                                                    if volumeLabel then
                                                        volumeLabel.TextColor3 = COLOR12
                                                    end
                                                    
                                                    local slider = volumeFrame:FindFirstChild("Slider")
                                                    if slider then
                                                        local stepsContainer = slider:FindFirstChild("StepsContainer")
                                                        if stepsContainer then
                                                            -- Step2'den Step10'a kadar
                                                            for i = 2, 10 do
                                                                local step = stepsContainer:FindFirstChild("Step" .. i)
                                                                if step then
                                                                    local hue = (i * 20) % 360
                                                                    step.BackgroundColor3 = Color3.fromHSV(hue/360, 1, 1)
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                                
                                                -- Tüm ImageLabel ve TextLabel öğeleri
                                                for _, descendant in pairs(pageFrame:GetDescendants()) do
                                                    if descendant:IsA("ImageLabel") then
                                                        descendant.BackgroundColor3 = COLOR28
                                                    elseif descendant:IsA("TextLabel") then
                                                        descendant.TextColor3 = COLOR12
                                                    elseif descendant.Name == "RightButton" or descendant.Name == "LeftButton" then
                                                        if descendant:IsA("TextButton") then
                                                            descendant.TextColor3 = COLOR12
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- GameInvite
        pcall(function()
            local gameInvite = CoreGui:FindFirstChild("GameInvite")
            if gameInvite then
                local gameInviteModal = gameInvite:FindFirstChild("GameInviteModal")
                if gameInviteModal then
                    local modalWindowContainer = gameInviteModal:FindFirstChild("ModalWindowContainer")
                    if modalWindowContainer then
                        modalWindowContainer.BackgroundColor3 = COLOR3
                        
                        local gameInviteModalContainer = modalWindowContainer:FindFirstChild("GameInviteModalContainer")
                        if gameInviteModalContainer then
                            if gameInviteModalContainer:IsA("ImageLabel") or gameInviteModalContainer:IsA("ImageButton") then
                                gameInviteModalContainer.ImageColor3 = COLOR15
                            else
                                gameInviteModalContainer.BackgroundColor3 = COLOR15
                            end
                            
                            local gameInviteContent = gameInviteModalContainer:FindFirstChild("GameInviteContent")
                            if gameInviteContent then
                                -- TitleContainer
                                local titleContainer = gameInviteContent:FindFirstChild("TitleContainer")
                                if titleContainer then
                                    local gameInviteTitle = titleContainer:FindFirstChild("GameInviteTitle")
                                    if gameInviteTitle then
                                        local title = gameInviteTitle:FindFirstChild("Title")
                                        if title then
                                            title.TextColor3 = COLOR17
                                        end
                                        
                                        local rightActionContainer = gameInviteTitle:FindFirstChild("RightActionContainer")
                                        if rightActionContainer then
                                            local shareGameInviteLink = rightActionContainer:FindFirstChild("ShareGameInviteLink")
                                            if shareGameInviteLink then
                                                local linkButton = shareGameInviteLink:FindFirstChild("LinkButton")
                                                if linkButton then
                                                    local textLabel = linkButton:FindFirstChild("textLabel")
                                                    if textLabel then
                                                        textLabel.TextColor3 = COLOR18
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                                
                                -- SearchBox
                                local searchBox = gameInviteContent:FindFirstChild("SearchBox")
                                if searchBox then
                                    local friendsMenuSearch = searchBox:FindFirstChild("FriendsMenuSearch")
                                    if friendsMenuSearch then
                                        local searchIcon = friendsMenuSearch:FindFirstChild("SearchIcon")
                                        if searchIcon then
                                            searchIcon.TextColor3 = COLOR17
                                        end
                                    end
                                end
                                
                                -- FriendsList
                                local friendsList = gameInviteContent:FindFirstChild("FriendsList")
                                if friendsList then
                                    local mainCanvas = friendsList:FindFirstChild("MainCanvas")
                                    if mainCanvas then
                                        -- InviteLink
                                        local inviteLink = mainCanvas:FindFirstChild("InviteLink")
                                        if inviteLink then
                                            local popoverAnchor = inviteLink:FindFirstChild("PopoverAnchor")
                                            if popoverAnchor then
                                                local labelText = popoverAnchor:FindFirstChild("LabelText")
                                                if labelText then
                                                    labelText.TextColor3 = COLOR16
                                                end
                                            end
                                        end
                                        
                                        -- User list
                                        for _, child in pairs(mainCanvas:GetChildren()) do
                                            if string.find(child.Name, "User-") then
                                                child.BackgroundColor3 = COLOR15
                                                
                                                local userInfo = child:FindFirstChild("UserInfo")
                                                if userInfo then
                                                    local displayName = userInfo:FindFirstChild("DisplayName")
                                                    if displayName then
                                                        displayName.TextColor3 = COLOR19
                                                    end
                                                    
                                                    local userContextContainer = userInfo:FindFirstChild("UserContextContainer")
                                                    if userContextContainer then
                                                        local userContext = userContextContainer:FindFirstChild("UserContext")
                                                        if userContext then
                                                            userContext.TextColor3 = COLOR20
                                                        end
                                                    end
                                                end
                                                
                                                local inviteButton = child:FindFirstChild("InviteButton")
                                                if inviteButton then
                                                    local buttonContent = inviteButton:FindFirstChild("ButtonContent")
                                                    if buttonContent then
                                                        local buttonMiddleContent = buttonContent:FindFirstChild("ButtonMiddleContent")
                                                        if buttonMiddleContent then
                                                            local text = buttonMiddleContent:FindFirstChild("Text")
                                                            if text then
                                                                text.TextColor3 = COLOR20
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- EmotesMenu
        pcall(function()
            local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
            if RobloxGui then
                local emotesMenu = RobloxGui:FindFirstChild("EmotesMenu")
                if emotesMenu then
                    local children = emotesMenu:FindFirstChild("Children")
                    if children then
                        local main = children:FindFirstChild("Main")
                        if main then
                            local emotesWheel = main:FindFirstChild("EmotesWheel")
                            if emotesWheel then
                                local back = emotesWheel:FindFirstChild("Back")
                                if back then
                                    local background = back:FindFirstChild("Background")
                                    if background then
                                        -- BackgroundCircleOverlay
                                        local backgroundCircleOverlay = background:FindFirstChild("BackgroundCircleOverlay")
                                        if backgroundCircleOverlay then
                                            backgroundCircleOverlay.BackgroundColor3 = COLOR3
                                        end
                                        
                                        -- Selection.SelectionEffect.SelectedLine
                                        local selection = background:FindFirstChild("Selection")
                                        if selection then
                                            local selectionEffect = selection:FindFirstChild("SelectionEffect")
                                            if selectionEffect then
                                                local selectedLine = selectionEffect:FindFirstChild("SelectedLine")
                                                if selectedLine then
                                                    selectedLine.ImageColor3 = COLOR21
                                                end
                                            end
                                        end
                                        
                                        -- BackgroundText.MiddleText
                                        local backgroundText = background:FindFirstChild("BackgroundText")
                                        if backgroundText then
                                            local middleText = backgroundText:FindFirstChild("MiddleText")
                                            if middleText then
                                                middleText.TextColor3 = COLOR22
                                            end
                                        end
                                        
                                        -- BackgroundGradient.SelectionGradient.SelectedGradient
                                        local backgroundGradient = background:FindFirstChild("BackgroundGradient")
                                        if backgroundGradient then
                                            local selectionGradient = backgroundGradient:FindFirstChild("SelectionGradient")
                                            if selectionGradient then
                                                local selectedGradient = selectionGradient:FindFirstChild("SelectedGradient")
                                                if selectedGradient then
                                                    selectedGradient.ImageColor3 = COLOR23
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- Backpack
        pcall(function()
            local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
            if RobloxGui then
                local backpack = RobloxGui:FindFirstChild("Backpack")
                if backpack then
                    -- Inventory
                    local inventory = backpack:FindFirstChild("Inventory")
                    if inventory then
                        inventory.BackgroundColor3 = COLOR3
                        
                        local search = inventory:FindFirstChild("Search")
                        if search then
                            search.BackgroundColor3 = COLOR24
                            
                            local textBox = search:FindFirstChild("TextBox")
                            if textBox then
                                textBox.TextColor3 = COLOR24
                                textBox.PlaceholderColor3 = COLOR24
                            end
                            
                            local xButton = search:FindFirstChild("X")
                            if xButton then
                                xButton.TextColor3 = COLOR25
                            end
                        end
                    end
                    
                    -- Hotbar
                    local hotbar = backpack:FindFirstChild("Hotbar")
                    if hotbar then
                        for slotNum = 0, 9 do
                            local slotName = tostring(slotNum)
                            local slot = hotbar:FindFirstChild(slotName)
                            
                            -- "0" slot için özel kontrol
                            if slotNum == 0 and not slot then
                                slot = hotbar:FindFirstChild("0")
                            end
                            
                            if slot then
                                slot.BackgroundColor3 = COLOR3
                                
                                -- UI Corner ekle
                                if not slot:FindFirstChildOfClass("UICorner") then
                                    local corner = Instance.new("UICorner")
                                    corner.CornerRadius = UDim.new(0, 4)
                                    corner.Parent = slot
                                end
                                
                                local icon = slot:FindFirstChild("Icon")
                                local toolName = slot:FindFirstChild("ToolName")
                                local equipped = slot:FindFirstChild("Equipped")
                                
                                if equipped then
                                    for _, child in pairs(equipped:GetDescendants()) do
                                        if child:IsA("Frame") or child:IsA("ImageLabel") then
                                            child.BackgroundColor3 = COLOR24
                                        end
                                    end
                                elseif icon and toolName then
                                    slot.BackgroundColor3 = Color3.fromRGB(0, 0, 100)
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- CapturesCoreUI
        pcall(function()
            local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
            if RobloxGui then
                local capturesCoreUI = RobloxGui:FindFirstChild("CapturesCoreUI")
                if capturesCoreUI then
                    local captureControlsView = capturesCoreUI:FindFirstChild("CaptureControlsView")
                    if captureControlsView then
                        local paddedContainer = captureControlsView:FindFirstChild("PaddedContainer")
                        if paddedContainer then
                            local captureControls = paddedContainer:FindFirstChild("CaptureControls")
                            if captureControls then
                                captureControls.BackgroundColor3 = COLOR3
                                
                                -- ScreenshotCTA
                                local screenshotCTA = captureControls:FindFirstChild("ScreenshotCTA")
                                if screenshotCTA then
                                    local anchor = screenshotCTA:FindFirstChild("Anchor")
                                    if anchor then
                                        local firstChild = anchor:FindFirstChild("1")
                                        if firstChild and firstChild:IsA("TextLabel") then
                                            firstChild.TextColor3 = COLOR12
                                        end
                                    end
                                end
                                
                                -- VideoCaptureStartCTA
                                local videoCaptureStartCTA = captureControls:FindFirstChild("VideoCaptureStartCTA")
                                if videoCaptureStartCTA then
                                    local anchor = videoCaptureStartCTA:FindFirstChild("Anchor")
                                    if anchor then
                                        local icon = anchor:FindFirstChild("Icon")
                                        if icon then
                                            icon.TextColor3 = COLOR12
                                        end
                                    end
                                end
                                
                                -- VideoCaptureActiveView
                                local videoCaptureActiveView = captureControls:FindFirstChild("VideoCaptureActiveView")
                                if videoCaptureActiveView then
                                    local videoCaptureStopCTA = videoCaptureActiveView:FindFirstChild("VideoCaptureStopCTA")
                                    if videoCaptureStopCTA then
                                        local videoCaptureStopIcon = videoCaptureStopCTA:FindFirstChild("VideoCaptureStopIcon")
                                        if videoCaptureStopIcon then
                                            videoCaptureStopIcon.ImageColor3 = COLOR12
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        
        -- Selfie View
        pcall(function()
            local selfieView = CoreGui:FindFirstChild("WindowHost:selfie_view")
            if selfieView then
                local windowFrame = selfieView:FindFirstChild("WindowFrame")
                if windowFrame then
                    local windowWrapper = windowFrame:FindFirstChild("WindowWrapper")
                    if windowWrapper then
                        local selfieViewFrame = windowWrapper:FindFirstChild("SelfieViewFrame")
                        if selfieViewFrame then
                            selfieViewFrame.BackgroundColor3 = COLOR3
                        end
                    end
                end
            end
        end)
        
        -- Music Entrypoint
        pcall(function()
            local musicEntrypoint = CoreGui:FindFirstChild("WindowHost:music_entrypoint")
            if musicEntrypoint then
                local windowFrame = musicEntrypoint:FindFirstChild("WindowFrame")
                if windowFrame then
                    local windowWrapper = windowFrame:FindFirstChild("WindowWrapper")
                    if windowWrapper then
                        local integration = windowWrapper:FindFirstChild("Integration")
                        if integration then
                            local chromeWindowWrapper = integration:FindFirstChild("ChromeWindowWrapper")
                            if chromeWindowWrapper then
                                local windowFrame2 = chromeWindowWrapper:FindFirstChild("WindowFrame")
                                if windowFrame2 then
                                    windowFrame2.BackgroundColor3 = COLOR3
                                    
                                    local content = windowFrame2:FindFirstChild("Content")
                                    if content then
                                        local body = content:FindFirstChild("Body")
                                        if body then
                                            local body2 = body:FindFirstChild("Body")
                                            if body2 then
                                                local invalidAudio = body2:FindFirstChild("InvalidAudio")
                                                if invalidAudio then
                                                    local alert = invalidAudio:FindFirstChild("Alert")
                                                    if alert then
                                                        alert.TextColor3 = COLOR12
                                                    end
                                                    
                                                    local icon = invalidAudio:FindFirstChild("Icon")
                                                    if icon then
                                                        local baseIcon = icon:FindFirstChild("BaseIcon")
                                                        if baseIcon then
                                                            baseIcon.ImageColor3 = COLOR12
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)()

-- Bubble Chat renklendirme
coroutine.wrap(function()
    while true do
        task.wait(0.1)
        pcall(function()
            local experienceChat = CoreGui:FindFirstChild("ExperienceChat")
            if experienceChat then
                local bubbleChat = experienceChat:FindFirstChild("bubbleChat")
                if bubbleChat then
                    for _, bubbleChatFrame in pairs(bubbleChat:GetChildren()) do
                        if bubbleChatFrame:IsA("Frame") and string.find(bubbleChatFrame.Name, "BubbleChat_") then
                            local bubbleList = bubbleChatFrame:FindFirstChild("BubbleChatList")
                            if bubbleList then
                                -- Mevcut baloncukları renklendir
                                for _, bubble in pairs(bubbleList:GetChildren()) do
                                    if string.find(bubble.Name, "Bubble") then
                                        local caret = bubble:FindFirstChild("Caret")
                                        if caret then
                                            caret.BackgroundColor3 = COLOR14
                                        end
                                        
                                        local chatBubbleFrame = bubble:FindFirstChild("ChatBubbleFrame")
                                        if chatBubbleFrame then
                                            chatBubbleFrame.BackgroundColor3 = COLOR14
                                            
                                            local text = chatBubbleFrame:FindFirstChild("Text")
                                            if text then
                                                text.TextColor3 = COLOR12
                                            end
                                        end
                                    end
                                end
                                
                                -- Yeni baloncuklar için listener
                                bubbleList.ChildAdded:Connect(function(child)
                                    if string.find(child.Name, "Bubble") then
                                        task.wait(0.1)
                                        local caret = child:FindFirstChild("Caret")
                                        if caret then
                                            caret.BackgroundColor3 = COLOR14
                                        end
                                        
                                        local chatBubbleFrame = child:FindFirstChild("ChatBubbleFrame")
                                        if chatBubbleFrame then
                                            chatBubbleFrame.BackgroundColor3 = COLOR14
                                            
                                            local text = chatBubbleFrame:FindFirstChild("Text")
                                            if text then
                                                text.TextColor3 = COLOR12
                                            end
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end
        end)
    end
end)()

-- PlayerList oyuncu isimleri renklendirme
coroutine.wrap(function()
    while true do
        task.wait(0.5)
        pcall(function()
            local playerList = CoreGui:FindFirstChild("PlayerList")
            if playerList then
                local children = playerList:FindFirstChild("Children")
                if children then
                    local offsetFrame = children:FindFirstChild("OffsetFrame")
                    if offsetFrame then
                        local playerScrollList = offsetFrame:FindFirstChild("PlayerScrollList")
                        if playerScrollList then
                            local sizeOffsetFrame = playerScrollList:FindFirstChild("SizeOffsetFrame")
                            if sizeOffsetFrame then
                                local scrollingFrameContainer = sizeOffsetFrame:FindFirstChild("ScrollingFrameContainer")
                                if scrollingFrameContainer then
                                    local scrollingFrameClippingFrame = scrollingFrameContainer:FindFirstChild("ScrollingFrameClippingFrame")
                                    if scrollingFrameClippingFrame then
                                        local scrollingFrame = scrollingFrameClippingFrame:FindFirstChild("ScrollingFrame")
                                        if scrollingFrame then
                                            local offsetUndoFrame = scrollingFrame:FindFirstChild("OffsetUndoFrame")
                                            if offsetUndoFrame then
                                                local neutralTeam = offsetUndoFrame:FindFirstChild("TeamList_Neutral")
                                                if neutralTeam then
                                                    for _, child in pairs(neutralTeam:GetChildren()) do
                                                        if string.find(child.Name, "PlayerEntry_") then
                                                            local playerEntryContentFrame = child:FindFirstChild("PlayerEntryContentFrame")
                                                            if playerEntryContentFrame then
                                                                local overlayFrame = playerEntryContentFrame:FindFirstChild("OverlayFrame")
                                                                if overlayFrame then
                                                                    local nameFrame = overlayFrame:FindFirstChild("NameFrame")
                                                                    if nameFrame then
                                                                        local playerName = nameFrame:FindFirstChild("PlayerName")
                                                                        if playerName then
                                                                            local playerText = playerName:FindFirstChild("PlayerName")
                                                                            if playerText then
                                                                                playerText.TextColor3 = COLOR12
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)()

-- GameInvite User list ChildAdded listener
coroutine.wrap(function()
    while true do
        task.wait(0.5)
        pcall(function()
            local gameInvite = CoreGui:FindFirstChild("GameInvite")
            if gameInvite then
                local gameInviteModal = gameInvite:FindFirstChild("GameInviteModal")
                if gameInviteModal then
                    local modalWindowContainer = gameInviteModal:FindFirstChild("ModalWindowContainer")
                    if modalWindowContainer then
                        local gameInviteModalContainer = modalWindowContainer:FindFirstChild("GameInviteModalContainer")
                        if gameInviteModalContainer then
                            local gameInviteContent = gameInviteModalContainer:FindFirstChild("GameInviteContent")
                            if gameInviteContent then
                                local friendsList = gameInviteContent:FindFirstChild("FriendsList")
                                if friendsList then
                                    local mainCanvas = friendsList:FindFirstChild("MainCanvas")
                                    if mainCanvas then
                                        -- Mevcut user'ları renklendir
                                        for _, child in pairs(mainCanvas:GetChildren()) do
                                            if string.find(child.Name, "User-") then
                                                child.BackgroundColor3 = COLOR15
                                                
                                                local userInfo = child:FindFirstChild("UserInfo")
                                                if userInfo then
                                                    local displayName = userInfo:FindFirstChild("DisplayName")
                                                    if displayName then
                                                        displayName.TextColor3 = COLOR19
                                                    end
                                                    
                                                    local userContextContainer = userInfo:FindFirstChild("UserContextContainer")
                                                    if userContextContainer then
                                                        local userContext = userContextContainer:FindFirstChild("UserContext")
                                                        if userContext then
                                                            userContext.TextColor3 = COLOR20
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)()

-- Settings Players list ChildAdded listener
coroutine.wrap(function()
    while true do
        task.wait(0.5)
        pcall(function()
            local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
            if RobloxGui then
                local settingsClippingShield = RobloxGui:FindFirstChild("SettingsClippingShield")
                if settingsClippingShield then
                    local settingsShield = settingsClippingShield:FindFirstChild("SettingsShield")
                    if settingsShield then
                        local menuContainer = settingsShield:FindFirstChild("MenuContainer")
                        if menuContainer then
                            local page = menuContainer:FindFirstChild("Page")
                            if page then
                                local pageViewClipper = page:FindFirstChild("PageViewClipper")
                                if pageViewClipper then
                                    local pageView = pageViewClipper:FindFirstChild("PageView")
                                    if pageView then
                                        local pageViewInnerFrame = pageView:FindFirstChild("PageViewInnerFrame")
                                        if pageViewInnerFrame then
                                            local players = pageViewInnerFrame:FindFirstChild("Players")
                                            if players then
                                                -- Yeni oyuncular için listener
                                                players.ChildAdded:Connect(function(child)
                                                    task.wait(0.1)
                                                    if string.find(child.Name, "PlayerLabel") then
                                                        child.BackgroundColor3 = COLOR6
                                                        local displayNameLabel = child:FindFirstChild("DisplayNameLabel")
                                                        if displayNameLabel then
                                                            displayNameLabel.TextColor3 = COLOR7
                                                        end
                                                        local nameLabel = child:FindFirstChild("NameLabel")
                                                        if nameLabel then
                                                            nameLabel.TextColor3 = COLOR8
                                                        end
                                                    end
                                                end)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)()

-- Backpack Hotbar ChildAdded listener
coroutine.wrap(function()
    while true do
        task.wait(0.5)
        pcall(function()
            local RobloxGui = CoreGui:FindFirstChild("RobloxGui")
            if RobloxGui then
                local backpack = RobloxGui:FindFirstChild("Backpack")
                if backpack then
                    local hotbar = backpack:FindFirstChild("Hotbar")
                    if hotbar then
                        -- Yeni slotlar için listener
                        hotbar.ChildAdded:Connect(function(child)
                            task.wait(0.1)
                            local slotNum = tonumber(child.Name)
                            if slotNum or child.Name == "0" then
                                child.BackgroundColor3 = COLOR3
                                
                                if not child:FindFirstChildOfClass("UICorner") then
                                    local corner = Instance.new("UICorner")
                                    corner.CornerRadius = UDim.new(0, 4)
                                    corner.Parent = child
                                end
                                
                                local icon = child:FindFirstChild("Icon")
                                local toolName = child:FindFirstChild("ToolName")
                                local equipped = child:FindFirstChild("Equipped")
                                
                                if equipped then
                                    for _, subChild in pairs(equipped:GetDescendants()) do
                                        if subChild:IsA("Frame") or subChild:IsA("ImageLabel") then
                                            subChild.BackgroundColor3 = COLOR24
                                        end
                                    end
                                elseif icon and toolName then
                                    child.BackgroundColor3 = Color3.fromRGB(0, 0, 100)
                                end
                            end
                        end)
                    end
                end
            end
        end)
    end
end)()

-- Ana döngü
while true do
    task.wait(2)
    -- Rapor bölümlerini periyodik olarak kontrol et
    fixReportSections()
end
