setElementData(localPlayer,'WarpStat','يمكنك الإنتقال')
function isVehicleUpgraded(theVehicle, upgrade)
	if not (isElement(theVehicle) and getElementType(theVehicle) == "vehicle") then return end
	if not (upgrade and type(upgrade) == "number") then return end
	for slot=0, 16 do
		local upgradeSlot = getVehicleUpgradeOnSlot(theVehicle, slot)
		if (upgradeSlot) and (upgradeSlot == upgrade) then
			return true
		end
	end
	return false
end
local actual_block = nil
ani_all = {}


function xmlToTable(xmlFile, index)
	local xml = getResourceConfig(xmlFile)
	if not xml then
		return false
	end
	local result
	if index then
		result = dumpXMLToTable(xmlFindChild(xml, "group", index), "anim")
	else
		result = dumpXMLToTable(xml, "group")
	end
	
	xmlUnloadFile(xml)
	return result
end
function removeHex (s)
    return s:gsub ("#%x%x%x%x%x%x", "") or false
end
function dumpXMLToTable(parentNode, key)
	local results = {}
	local i = 0
	local groupNode = xmlFindChild(parentNode, key, i)
	while groupNode do
		local group = {'group', name=xmlNodeGetAttribute(groupNode, 'name'), index=i}
		table.insert(results, group)
		i = i + 1
		groupNode = xmlFindChild(parentNode, key, i)
	end
	return results
end
 screenW, screenH = guiGetScreenSize()
 function centerWindow(center_window)
    local screenW, screenH = guiGetScreenSize()
    local windowW, windowH = dgsGetSize(center_window, false)
    local x, y = (screenW - windowW) / 2, (screenH - windowH) / 2
    dgsSetPosition(center_window, x, y, false)
end

loadstring(exports.dgs:dgsImportFunction())()
myElement = false
myObject = false
stat = false
nums = 0
Gno6 = {
[1] = { "1" , 1074  },
[2] = { "2", 1075  },
[3] = { "3", 1076  } ,
[4] = { "4", 1077 },
[5] = { "5", 1078 },
[6] = { "6",1079},
[7] = { "7",1080},
[8] = { "8", 1081 },
[9] = { "9",1082 },
[10] = { "10",1083},
[11] = { "11",1084 },   
[12] = { "12",1085},
[13] = { "13",1096},
[14] = { "14",1097}, 
[15] = { "15",1098},
}
--dgsLocateObjectPreviewResource("object_preview") 
local screenW, screenH = guiGetScreenSize()
wnds = dgsCreateWindow(screenW - 575 - 10, (screenH - 421) / 2, 602, 350, "rims Control - تحكم بالجنوط .", false)
dgsWindowSetSizable(wnds, false)
local font00_6rb = dgsCreateFont("MyFont.ttf", 15)
dgsSetFont(wnds, font00_6rb)
dgsSetAlpha(wnds,1.00)
dgsWindowSetCloseButtonEnabled(wnds, false)
dgsSetVisible ( wnds , false )
num = dgsCreateLabel(290, 207, 35, 52, "0", false, wnds)
local font0_6rb = dgsCreateFont("MyFont.ttf", 25)
dgsSetFont(num, font0_6rb)
go = dgsCreateButton(328, 212, 60, 47, ">>", false, wnds)
--dgsSetFont(go, "default-bold-small")
back = dgsCreateButton(204, 212, 60, 47, "<<", false, wnds)
--dgsSetFont(back, "default-bold-small")
-- 173, 53, 247, 135
--img = dgsCreateImage(173, 53, 247, 135, _, false, wnd)
control = dgsCreateButton(205, 271, 169, 34, "وضع الجنط", false, wnds)
local font1_6rb = dgsCreateFont("MyFont.ttf", 15)
dgsSetFont(control, font1_6rb)


Check = {}
GUIEditor = {
    checkbox = {},
    button = {},
    label = {}
}
addEventHandler("onClientResourceStart", resourceRoot,
    function()
local font0_MyFont = dgsCreateFont("xfont.ttf", 16)
local font3_MyFont = dgsCreateFont("MyFont.ttf", 8)
local font1_MyFont = dgsCreateFont("xfont.ttf", 14)

        wnd = dgsCreateWindow(10, (screenH - 485) / 2, 401, 750, "الـفري روم", false)
        dgsWindowSetSizable(wnd, false)
        dgsSetAlpha(wnd, 1.00)
		dgsSetVisible ( wnd , false )
		centerWindow(wnd, 2, 2)
		dgsSetFont(wnd, font0_MyFont)

		dgsWindowSetCloseButtonEnabled(wnd, false)
        GUIEditor.button[1] = dgsCreateButton(15, 131, 171, 35, " إنتحار ", false, wnd)
        dgsSetFont(GUIEditor.button[1], font0_MyFont)
        dgsSetProperty(GUIEditor.button[1], "NormalTextColour", "FFFFFEFE")
		Animation = dgsCreateButton(90, 80, 190, 35, " الحركات ", false, wnd)
        dgsSetFont(Animation, font0_MyFont)
        dgsSetProperty(Animation, "NormalTextColour", "FFFFFEFE")
        GUIEditor.button[2] = dgsCreateButton(204, 131, 171, 35, "أسلحة", false, wnd)
        dgsSetFont(GUIEditor.button[2], font0_MyFont)
        dgsSetProperty(GUIEditor.button[2], "NormalTextColour", "FFFFFEFE")
        GUIEditor.label[3] = dgsCreateLabel(120, 34, 125, 17, "في حالة وجود مشاكل ابلغنا بالدسكورد", false, wnd)
        dgsSetFont(GUIEditor.label[3], font1_MyFont)
        GUIEditor.label[7] = dgsCreateLabel(133, 300, 125, 17, "الاصلاح + الانقلاب حرف C", false, wnd)
        dgsSetFont(GUIEditor.label[7], font1_MyFont)
        GUIEditor.button[3] = dgsCreateButton(15, 189, 171, 35, " الإنتقالات", false, wnd)
        dgsSetFont(GUIEditor.button[3], font0_MyFont)
        dgsSetProperty(GUIEditor.button[3], "NormalTextColour", "FFFFFEFE")
        GUIEditor.button[4] = dgsCreateButton(10, 323, 171, 35, " سيارات", false, wnd)
        dgsSetFont(GUIEditor.button[4], font0_MyFont)
        dgsSetProperty(GUIEditor.button[4], "NormalTextColour", "FFFFFEFE")
        GUIEditor.button[5] = dgsCreateButton(210, 323, 171, 35, "وضع ألوان", false, wnd)
        dgsSetFont(GUIEditor.button[5], font0_MyFont)
        dgsSetProperty(GUIEditor.button[5], "NormalTextColour", "FFFFFEFE")
        GUIEditor.button[6] = dgsCreateButton(204, 189, 171, 35, " شخصيات السيرفر", false, wnd)
        dgsSetFont(GUIEditor.button[6], font0_MyFont)
        dgsSetProperty(GUIEditor.button[6], "NormalTextColour", "FFFFFEFE")
        GUIEditor.button[7] = dgsCreateButton(210, 379, 171, 35, "تغير الجنوط", false, wnd)
        dgsSetFont(GUIEditor.button[7], font0_MyFont)
        dgsSetProperty(GUIEditor.button[7], "NormalTextColour", "FFFFFEFE")
        GUIEditor.button[8] = dgsCreateButton(10, 379, 171, 35, "تشغيل الهيدروليك", false, wnd)
        dgsSetFont(GUIEditor.button[8], font0_MyFont)
        dgsSetProperty(GUIEditor.button[8], "NormalTextColour", "FFFFFEFE")
        --GUIEditor.label[8] = dgsCreateLabel(326, 456, 70, 17, "منع الانتقال", false, wnd)
		MN3_t9adm = dgsCreateCheckBox(300, 490, 15, 15, "منع التصادم", false, false, wnd)
        dgsSetFont(MN3_t9adm, font0_MyFont)
        MN3_warp = dgsCreateCheckBox(300, 460, 15, 15, "منع الانتقال", false, false, wnd)   
        dgsSetFont(MN3_warp, font0_MyFont)
		Car_view = dgsCreateCheckBox(300, 430, 15, 15, "عرض السيارات", false, false, wnd)
        dgsSetFont(Car_view, font0_MyFont)
		High = dgsCreateRadioButton(10, 430, 15, 15, "جهازي قوي", false,wnd)
        dgsSetFont(High, font0_MyFont)
        Mid = dgsCreateRadioButton(10, 460, 15, 15, "جهازي متوسط", false,wnd)   
        dgsSetFont(Mid, font0_MyFont)
        Low = dgsCreateRadioButton(10, 490, 15, 15, "جهازي ضعيف", false,wnd)
        dgsSetFont(Low, font0_MyFont)
        xtr = dgsCreateImage(100, 400, 150, 150, "root.png", false,wnd)
        GUIEditor.button[511] = dgsCreateButton(120, 680, 150, 35, " خصائص الخطوط", false, wnd)
        dgsSetFont(GUIEditor.button[511], font0_MyFont)
        dgsSetProperty(GUIEditor.button[511], "NormalTextColour", "FFFFFEFE")
		wnd2 = dgsCreateWindow((screenW - 430) / 2, (screenH - 342) / 2, 430, 360, " أدوات وأسلحة ", false)
		dgsWindowSetSizable(wnd2, false)
		dgsSetFont(wnd2,font3_MyFont)
		dgsSetAlpha(wnd2, 1.00)
		dgsSetVisible ( wnd2, false )
		dgsWindowSetCloseButtonEnabled(wnd2, false)
		gridlist = dgsCreateGridList(9, 27, 411, 266, false, wnd2)
		dgsGridListAddColumn(gridlist, "Weapon's ", 0.9)
		TakeWeapon = dgsCreateButton(141, 300, 167, 32, "أخذ السلاح", false, wnd2)
		dgsSetFont(TakeWeapon, font0_MyFont)
		windows = dgsCreateWindow(screenW - 344 - 10, (screenH - 421) / 2, 344, 460, "Cars / Skins / Sims ", false)
		dgsSetVisible ( windows, false )
		dgsSetFont(gridlist, font3_MyFont)
		dgsSetFont(windows, font3_MyFont)
		dgsWindowSetSizable(windows, false)
		dgsWindowSetCloseButtonEnabled(wnd2, false)
		wndgrid = dgsCreateGridList(12, 26, 322, 333, false, windows)
		dgsSetFont(wndgrid, font3_MyFont)
		dgsGridListAddColumn(wndgrid, "List:", 0.9)
		spawnit = dgsCreateButton(88, 368, 176, 34, "تطبيق", false, windows)
		dgsSetVisible ( spawnit , false )
		dgsSetFont(spawnit, font0_MyFont)
		telewnd = dgsCreateWindow(813, 290, 383, 460, "Teleport to player ", false)
		dgsWindowSetSizable(telewnd, false)
		dgsSetAlpha(telewnd, 1.00)
		dgsSetFont(telewnd, font3_MyFont)
		dgsSetVisible ( telewnd , false )
		dgsWindowSetCloseButtonEnabled(telewnd, false)
		Telegridlist = dgsCreateGridList(10, 27, 363, 375, false, telewnd)
		dgsGridListAddColumn(Telegridlist, "اللاعب :", 0.5)
		dgsGridListAddColumn(Telegridlist, "حالة الإنتقال", 0.5)
		 dgsSetFont(Telegridlist,font3_MyFont)
		telep = dgsCreateButton(104, 405, 166, 26, "الانتقال", false, telewnd)
		dgsSetFont(telep, font0_MyFont)
		for i =1,8 do
		dgsSetAlpha(GUIEditor.button[i],0.8)
		Check[GUIEditor.button[i]] = false
		dgsWindowSetCloseButtonEnabled(telewnd, false) -- هذا السطر يقوم بإزالة زر "X"
dgsWindowSetCloseButtonEnabled(wnd2, false) -- هذا السطر يقوم بإزالة زر "X"
dgsWindowSetCloseButtonEnabled(windows, false) -- هذا السطر يقوم بإزالة زر "X"

		end
    end
)



addEventHandler("onClientResourceStart", resourceRoot, function()
    local font0_MyFont = dgsCreateFont("xfont.ttf", 16)

    -- دالة لتغيير لون المكونات المطلوبة فقط
    local function changeAllComponentsColor(r, g, b, alpha)
        local allWindows = getElementsByType("dgs-dxwindow")
        local allButtons = getElementsByType("dgs-dxbutton")
        local allGridLists = getElementsByType("dgs-dxgridlist")
        local allScrollBars = getElementsByType("dgs-dxscrollbar")

        for _, window in ipairs(allWindows) do
            dgsSetProperty(window, "color", tocolor(r, g, b, alpha))
            dgsSetProperty(window, "titleColor", tocolor(r, g, b, alpha))
        end

        for _, button in ipairs(allButtons) do
            dgsSetProperty(button, "color", tocolor(r * 0.7, g * 0.7, b * 0.7, alpha))
        end

        for _, gridList in ipairs(allGridLists) do
            dgsSetProperty(gridList, "bgColor", tocolor(r * 0.5, g * 0.5, b * 0.5, alpha))
            dgsSetProperty(gridList, "columnColor", tocolor(r * 0.5, g * 0.5, b * 0.5, alpha))
        end

        for _, scrollBar in ipairs(allScrollBars) do
            dgsSetProperty(scrollBar, "thumbColor", tocolor(r * 0.8, g * 0.8, b * 0.8, alpha))
        end
    end

    local gradientWidth, gradientHeight = 200, 30  
    local gradientX = (1900 - gradientWidth) / 2 
    local gradientY = 750  
    local transparencyY = gradientY + gradientHeight + 50  

    local minAlpha = 150  
    local maxAlpha = 255 

    local cursorPosition = gradientWidth / 2
    local transparencyPosition = gradientWidth / 2
    local isDraggingColor = false
    local isDraggingTransparency = false

    local currentR, currentG, currentB = 255, 255, 255  

local gradientX, gradientY, transparencyY

addEventHandler("onClientRender", root, function()
    if dgsGetVisible(wnd) then
        local wndPosX, wndPosY = dgsGetPosition(wnd, false)
        
        gradientX = wndPosX + 100 
        gradientY = wndPosY + 570 
        transparencyY = gradientY + gradientHeight + 50  

        dxDrawRectangle(gradientX, gradientY, gradientWidth, gradientHeight, tocolor(0, 0, 0, 180)) 
        for x = 0, gradientWidth - 1 do
            local phase = x / gradientWidth
            local r = 255 * (1 - phase)
            local g = 255 * phase
            local b = 255 * (0.5 - math.abs(phase - 0.5)) * 2
            dxDrawRectangle(gradientX + x, gradientY, 1, gradientHeight, tocolor(r, g, b, 255))
        end

        dxDrawRectangle(gradientX, transparencyY, gradientWidth, gradientHeight, tocolor(0, 0, 0, 255)) 

        for x = 0, gradientWidth - 1 do
            local alpha = math.min(255 * (x / gradientWidth), maxAlpha) 
            dxDrawRectangle(gradientX + x, transparencyY, 1, gradientHeight, tocolor(255, 255, 255, alpha))
        end

        dxDrawText("تغيير ألوان اللوحات", gradientX, gradientY - 20, gradientX + gradientWidth, gradientY, tocolor(255, 255, 255), 1, font0_MyFont, "center", "center")
        dxDrawText("تغيير الشفافية", gradientX, transparencyY - 20, gradientX + gradientWidth, transparencyY, tocolor(255, 255, 255), 1, font0_MyFont, "center", "center")

        dxDrawRectangle(gradientX + cursorPosition - 4, gradientY, 4, gradientHeight, tocolor(255, 255, 255, 255))  
        dxDrawRectangle(gradientX + transparencyPosition - 2, transparencyY, 2, gradientHeight, tocolor(255, 255, 255, 255)) 
    end
end)


    addEventHandler("onClientClick", root, function(button, state)
        if button == "left" then
            if state == "down" then
                local mx, my = getCursorPosition()
                mx, my = mx * screenW, my * screenH 
                if mx >= gradientX and mx <= gradientX + gradientWidth and my >= gradientY and my <= gradientY + gradientHeight then
                    isDraggingColor = true
                    cursorPosition = mx - gradientX
                    local phase = cursorPosition / gradientWidth
                    currentR = 255 * (1 - phase)
                    currentG = 255 * phase
                    currentB = 255 * (0.5 - math.abs(phase - 0.5)) * 2
                    changeAllComponentsColor(currentR, currentG, currentB, 255)  
                end

                if mx >= gradientX and mx <= gradientX + gradientWidth and my >= transparencyY and my <= transparencyY + gradientHeight then
                    isDraggingTransparency = true
                    transparencyPosition = mx - gradientX
                    local alpha = math.max(minAlpha, math.min(255 * (transparencyPosition / gradientWidth), maxAlpha))  
                    changeAllComponentsColor(currentR, currentG, currentB, alpha)  
                end
            elseif state == "up" then
                isDraggingColor = false
                isDraggingTransparency = false
            end
        end
    end)

    addEventHandler("onClientCursorMove", root, function(_, _, mx, my)
        mx, my = mx * screenW, my * screenH  

        if isDraggingColor and getKeyState("mouse1") then
            if mx >= gradientX and mx <= gradientX + gradientWidth then
                cursorPosition = mx - gradientX
                local phase = cursorPosition / gradientWidth
                currentR = 255 * (1 - phase)
                currentG = 255 * phase
                currentB = 255 * (0.5 - math.abs(phase - 0.5)) * 2
                changeAllComponentsColor(currentR, currentG, currentB, 255)  
            end
        end

        if isDraggingTransparency and getKeyState("mouse1") then
            if mx >= gradientX and mx <= gradientX + gradientWidth then
                transparencyPosition = mx - gradientX
                local alpha = math.max(minAlpha, math.min(255 * (transparencyPosition / gradientWidth), maxAlpha))  
                changeAllComponentsColor(currentR, currentG, currentB, alpha)  
            end
        end
    end)
end)

local fonts = {
    ["تيم روت"] = "Fonts/TEAM-ROOT.ttf",
    ["تيم روت 2"] = "Fonts/TEAM-ROOT1.ttf",
    ["خط هستره"] = "Fonts/HstRh1.ttf",
    ["خط هستره 2"] = "Fonts/HstRh2.ttf",
    ["خط هستره 3"] = "Fonts/HstRh3.ttf" , 
    ["خط هستره 4"] = "Fonts/HstRh4.ttf"  ,
    ["خط هستره 5"] = "Fonts/HstRh5.ttf"  ,
    ["خط هستره 6"] = "Fonts/HstRh6.otf"  ,
    ["خط هستره 7"] = "Fonts/HstRh7.otf"  ,
    ["خط هستره 8"] = "Fonts/HstRh8.ttf"  ,
}

local currentFontSize = 16  
local currentFont = fonts["خط هستره 3"]  -- تعيين خط افتراضي
    local font0_MyFont = dgsCreateFont("xfont.ttf", 16)

wndFont = dgsCreateWindow(1200, 200, 400, 400, "خصائص الخطوط", false)  
dgsWindowSetSizable(wndFont, false)
dgsSetVisible(wndFont, false)  
        dgsSetFont(wndFont, font0_MyFont)

fontComboBox = dgsCreateComboBox(20, 50, 200, 40, "اختر الخط", false, wndFont)  
dgsComboBoxAddItem(fontComboBox, "تيم روت")
dgsComboBoxAddItem(fontComboBox, "تيم روت 2")
dgsComboBoxAddItem(fontComboBox, "خط هستره")
dgsComboBoxAddItem(fontComboBox, "خط هستره 2")
dgsComboBoxAddItem(fontComboBox, "خط هستره 3")
dgsComboBoxAddItem(fontComboBox, "خط هستره 4")
dgsComboBoxAddItem(fontComboBox, "خط هستره 5")
dgsComboBoxAddItem(fontComboBox, "خط هستره 6")
dgsComboBoxAddItem(fontComboBox, "خط هستره 7")
dgsComboBoxAddItem(fontComboBox, "خط هستره 8")
        dgsSetFont(fontComboBox, font0_MyFont)

increaseFontSizeButton = dgsCreateButton(230, 50, 60, 40, "+", false, wndFont)  -- تم تكبير الزر "+"
decreaseFontSizeButton = dgsCreateButton(300, 50, 60, 40, "-", false, wndFont)  -- تم تكبير الزر "-"

local checkboxTexts = dgsCreateCheckBox(20, 100, 200, 30, "تغيير النصوص", false, false, wndFont)
local checkboxButtons = dgsCreateCheckBox(20, 140, 200, 30, "تغيير الأزرار", false, false, wndFont)
local checkboxLabels = dgsCreateCheckBox(20, 180, 200, 30, "تغيير العناوين", false, false, wndFont)
        dgsSetFont(checkboxTexts, font0_MyFont)
        dgsSetFont(checkboxButtons, font0_MyFont)
        dgsSetFont(checkboxLabels, font0_MyFont)


local function updateFonts()
    local selectedItem = dgsComboBoxGetSelectedItem(fontComboBox)
    if selectedItem ~= -1 then  -- تحقق من وجود عنصر مختار
        local selectedFontName = dgsComboBoxGetItemText(fontComboBox, selectedItem)
        currentFont = fonts[selectedFontName] or fonts["خط هستره 3"]  -- استخدام خط افتراضي في حال حدوث خطأ
        
        local newFont = dgsCreateFont(currentFont, currentFontSize)

        if dgsCheckBoxGetSelected(checkboxTexts) then
            local allLabels = getElementsByType("dgs-dxlabel")
            for _, label in ipairs(allLabels) do
                dgsSetFont(label, newFont)
            end
        end

        if dgsCheckBoxGetSelected(checkboxButtons) then
            local allButtons = getElementsByType("dgs-dxbutton")
            for _, button in ipairs(allButtons) do
                dgsSetFont(button, newFont)
            end
        end

        if dgsCheckBoxGetSelected(checkboxLabels) then
            local allWindows = getElementsByType("dgs-dxwindow")
            for _, window in ipairs(allWindows) do
                dgsSetFont(window, newFont)
            end
        end
    else
        outputDebugString("لم يتم اختيار أي خط من القائمة")
    end
end
addEventHandler("onDgsMouseClickUp", increaseFontSizeButton, function()
    currentFontSize = currentFontSize + 2
    updateFonts()
end)

addEventHandler("onDgsMouseClickUp", decreaseFontSizeButton, function()
    currentFontSize = math.max(currentFontSize - 2, 8)  -- إزالة " - "
    updateFonts()
end)
addEventHandler("onDgsComboBoxSelect", fontComboBox, function()
    updateFonts()
end)

local hasJetpack = false  

function toggleJetpack()
    if hasJetpack then
        triggerServerEvent("removeJetPack", localPlayer)
        hasJetpack = false
    else
        triggerServerEvent("giveJetPack", localPlayer)
        hasJetpack = true
    end
end

bindKey("j", "down", function()
    toggleJetpack()
end)

addCommandHandler('xOpenGno6Control', function ( )
dgsSetVisible ( wnds , not dgsGetVisible ( wnds ) )
showCursor ( dgsGetVisible ( wnds ) )
if dgsGetVisible ( wnds ) == true then
stat = true 
local veh = getPedOccupiedVehicle ( localPlayer )
myElement = createVehicle (getElementModel ( veh ), 0, 0, 3)
setVehicleColor ( myElement , 255 , 255 , 255 )
myObject = exports.object_preview:createObjectPreview(myElement,0, 0, 90, 0.5, 0.5, 1, 1, true, true, true)
local projPosX, projPosY = dgsGetPosition(wnds,true)
local projSizeX, projSizeY = dgsGetSize(wnds, true)	
exports.object_preview:setProjection(myObject,projPosX , projPosY , projSizeX, projSizeY ,true,true)
exports.object_preview:setAlpha(myObject,255)
else
stat = false
if ( myObject or myElement ) then
exports.object_preview:destroyObjectPreview(myObject)
destroyElement ( myElement )
myElement = false
myObject = false
end
end
end)

addEventHandler("onDgsRender", root, function()
	if not myElement or not myObject then return end
	if stat == false then return end
	local projPosX, projPosY = dgsGetPosition(wnds,true)
	local projSizeX, projSizeY = dgsGetSize(wnds, true)
    exports.object_preview:setProjection(myObject,projPosX, projPosY , projSizeX, projSizeY, true, true)
	exports.object_preview:setAlpha(myObject,255)
end )
addEventHandler('onDgsMouseClickDown', root , function ( )
	if ( source == go ) then
	if ( nums < #Gno6 ) then 
	nums = nums +1
	dgsSetText ( num , nums )
	end
	if ( nums > 15 ) then nums = 15 dgsSetText ( num , 15 ) outputChatBox('* هذا الحد الأقصى لـ الجنوط .',255,0,0,true)  return  end
	if ( myElement ) then
	addVehicleUpgrade ( myElement , Gno6 [ nums ] [2] )
	end
	--triggerServerEvent('setUpg',localPlayer , Gno6 [ nums ] [2] )
	print(Gno6[ nums ][3])
	elseif ( source == back ) then
	if ( nums > 0 and nums <= #Gno6 ) then 
	nums = nums -1
	dgsSetText ( num , nums )
	if ( nums <= 0 ) then nums = 0 dgsSetText ( num , 0 ) return  end
	--triggerServerEvent('setUpg',localPlayer , Gno6 [ nums ] [2] )
	if ( myElement ) then
	addVehicleUpgrade ( myElement , Gno6 [ nums ] [2] )
	end
	end
	end
end)

addEventHandler('onDgsMouseClickDown', root , function ( )
	if ( source == control ) then
	triggerServerEvent('setUpg',localPlayer , Gno6 [ nums ] [2] )
	end
end)
function applyAnimation(block,ani,loop)
	triggerServerEvent("AnimationSet", getLocalPlayer(), tostring(block), tostring(ani), loop)
end
function ani_animation()
	if source == wndgrid and dgsGetText(windows) == 'Animation' then
	if dgsGridListGetSelectedItem(wndgrid) == -1 then return end
		local tekst = dgsGridListGetItemText(wndgrid, dgsGridListGetSelectedItem(wndgrid), 1)
		if teskt ~= "" then
			if tekst == "..." then
				AnimationAdd(true)
				actual_block = nil
			else
				if dgsGridListGetSelectedItem(wndgrid) == -1 then return end
				if dgsGridListGetItemText(wndgrid, 1, 1) ~= "..." then
					actual_block = tekst
					AnimationAdd(false,tonumber(dgsGridListGetItemData(wndgrid, dgsGridListGetSelectedItem(wndgrid), 1)))
				else
					if tekst == "" then
						applyAnimation()
					else
						applyAnimation(actual_block,tekst,false)
					end
				end
			end
		end
	else
	--	local block = dgsGridListGetItemText(animgrid_fav, dgsGridListGetSelectedItem(animgrid_fav), 1)
	--	local anim = dgsGridListGetItemText(animgrid_fav, dgsGridListGetSelectedItem(animgrid_fav), 2)
	--	if teskt ~= "" then
		--	applyAnimation(block,anim,false)
	--	end
	end
end
addEventHandler("onDgsMouseDoubleClick", root, ani_animation)
function ani_getall()
	for key, node in pairs(xmlToTable("animations.xml")) do
		for index, grupa in pairs(xmlToTable("animations.xml", node.index)) do
			table.insert(ani_all, { ["group"] = node.name, ["anim"] = grupa.name } )
		end
	end
end

function isAnimation(block, name)
	for key, value in pairs(ani_all) do
		if value.group == block and value.anim == name then
			return true
		end
	end
	return false
end
function AnimationAdd(bool,index)
	if dgsGridListClear(wndgrid) then
		if bool then
			for _, grupa in pairs(xmlToTable("animations.xml")) do
				local row = dgsGridListAddRow(wndgrid)
				dgsGridListSetItemText(wndgrid, row, 1, tostring(grupa["name"]), false, false)
				dgsGridListSetItemData(wndgrid, row, 1, tostring(grupa["index"]))
			end
		else
			if index then
				local row = dgsGridListAddRow(wndgrid)
				dgsGridListSetItemText(wndgrid, row, 1, "...", false, false)
				
				for _, grupa in pairs(xmlToTable("animations.xml", index)) do
					local row = dgsGridListAddRow(wndgrid)
					dgsGridListSetItemText(wndgrid, row, 1, tostring(grupa["name"]), false, false)
					dgsGridListSetItemData(wndgrid, row, 1, tostring(grupa["index"]))
				end
			end
		end
	end
end

addEventHandler('onDgsMouseClickDown', root , function ( )
	if ( source == Animation ) then
	dgsSetVisible ( windows , true )
	dgsSetText ( windows , 'Animation' )
	AnimationAdd(true)
	dgsSetVisible ( spawnit , true )
	dgsSetText ( spawnit , 'ايقاف الحركة' )
	end
end)

Hydr = { };
Objects = { }
MyCar = false
 -- screenW * 0.6385, screenH * 0.3889, screenW * 0.1661, screenH * 0.2306
-- myObject =  exports.object_preview:createObjectPreview(myElement,0,0,180,screenW * 0.3514, screenH * 0.1745, screenW * 0.2101, screenH * 0.4219,false,true,true)
bindKey("F1", "down", function ( )
	local Vehc = getPedOccupiedVehicle ( localPlayer )

	dgsSetVisible ( wnd , not dgsGetVisible ( wnd ) )
	showCursor ( dgsGetVisible ( wnd ) )
	dgsSetVisible ( windows , false)
	dgsSetVisible ( wnd2 , false)
	dgsSetVisible ( telewnd , false )
	dgsSetVisible ( wnds , false )
	dgsSetVisible ( wndFont , false )
	if ( dgsGetVisible ( wnd ) == true ) then
	if ( getPedOccupiedVehicle(localPlayer) ~= false ) then
	if ( isVehicleUpgraded ( getPedOccupiedVehicle(localPlayer), 1087 ) ) then
	dgsSetText ( GUIEditor.button[8] , 'ايقاف الهيدروليك' )
	else
	dgsSetText ( GUIEditor.button[8] , 'تشغيل الهيدروليك' )
	end
	end
	end
	if ( myObject or myElement ) then
	exports.object_preview:destroyObjectPreview(myObject)
	destroyElement ( myElement )
	myElement = false
	myObject = false
	end
	exports.object_preview:destroyObjectPreview(Objects[localPlayer])
    destroyElement(MyCar)
	colorPicker.closeSelect(colors)
end)


addEventHandler( "onDgsMouseEnter", root, function(aX, aY)
	if Check[source] == false then
	dgsAlphaTo(source,1,"Linear",1000)
	end
end)
addEventHandler( "onDgsMouseLeave", root, function(aX, aY)
	if Check[source] == false then
	dgsAlphaTo(source,0.8,"Linear",1000)
	end
end)
addEventHandler( "onDgsMouseClickDown", root, function ( )
    if ( source == wndgrid ) then
        local text = dgsGetText(windows)
        local checkBox3State = dgsCheckBoxGetSelected(Car_view)
        if text == 'Server Cars' and checkBox3State then
            local row, sel = dgsGridListGetSelectedItem(wndgrid)
            local ID = dgsGridListGetItemData(wndgrid, row, 1)
            if Objects[localPlayer] then
                exports.object_preview:destroyObjectPreview(myObject)
                destroyElement(MyCar)
            end
            MyCar = createVehicle(tonumber(ID), 0, 0, 1)
            Objects[localPlayer] = exports.object_preview:createObjectPreview(MyCar, 0, 0, 60, screenW * 0.6385, screenH * 0.3889, screenW * 0.1661, screenH * 0.2306, false, true, true)
			
        elseif not checkBox3State then
           -- outputChatBox("* [ Root ] : يجب تفعيل عرض المصغر من خلال الـ CheckBox 3 أولاً.", 255, 0, 0, true)
        end
        end
    
end)

addEventHandler("onDgsRadioButtonChange", root, function()
	if ( source == Low ) then
    local MyComputerLow = dgsRadioButtonGetSelected(Low)
    if MyComputerLow == true then
        setFarClipDistance(200)
        setFogDistance(100)
        setPedsLODDistance(50)
        setVehiclesLODDistance(100)
    end
	elseif ( source == High ) then
    local MyComputerHigh = dgsRadioButtonGetSelected(High)
    if MyComputerHigh == true then
	executeCommandHandler("sDynamicSky")
	executeCommandHandler("______")
	executeCommandHandler("StartWater")
	executeCommandHandler("StartCarShedar")
	executeCommandHandler("StartBloom")
	executeCommandHandler ( "radialblur" )
	executeCommandHandler ( "Start5TotHajwallah" )
--	executeCommandHandler ( "detail" )
	executeCommandHandler("startwets")
	executeCommandHandler("startna5el")
	executeCommandHandler("startghorob")
        setFarClipDistance(1500)
        setFogDistance(1500)
        setPedsLODDistance(1500)
        setVehiclesLODDistance(1500)

    end
	elseif ( source == Mid ) then
    local MyComputerMid = dgsRadioButtonGetSelected(Mid)
    if MyComputerMid == true then
        setFarClipDistance(1000)
        setFogDistance(600)
        setPedsLODDistance(600)
        setVehiclesLODDistance(600)
    end
	end
end)

addEventHandler('onDgsMouseClickDown', root , function ( )
if ( source == spawnit and dgsGetText(spawnit) == 'ايقاف الحركة' ) then
	triggerServerEvent('stopanim',localPlayer)
end
end)



addEventHandler("onDgsMouseClickDown", root, function ()
    if (source == GUIEditor.button[1]) then
        triggerServerEvent('kys', localPlayer)
        dgsSetEnabled(GUIEditor.button[1], false)
        setTimer(function ()
            dgsSetEnabled(GUIEditor.button[1], true)
        end, 10000, 1)
    elseif (source == GUIEditor.button[2]) then
        dgsSetVisible(wnd2, true)
        dgsGridListClear(gridlist)
        for i, v in ipairs(Weapons) do
            local row = dgsGridListAddRow(gridlist)
            dgsGridListSetItemText(gridlist, row, 1, v[1], false, false)
            dgsGridListSetItemData(gridlist, row, 1, v[2])
        end
    elseif (source == TakeWeapon) then
        local row, sel = dgsGridListGetSelectedItem(gridlist)
        if (sel == -1) then
            return
        end
        Weapon = dgsGridListGetItemData(gridlist, row, sel)
        triggerServerEvent("giveWeapon", localPlayer, Weapon)
    elseif (source == GUIEditor.button[3]) then
        dgsSetVisible(telewnd, true)
        dgsGridListClear(Telegridlist)
        for i, v in ipairs(getElementsByType "player") do
            local row = dgsGridListAddRow(Telegridlist)
            dgsGridListSetItemText(Telegridlist, row, 1, getPlayerName(v), false, false)
            dgsGridListSetItemText(Telegridlist, row, 2, getElementData(v, 'WarpStat') or 'يمكنك الإنتقال', false, false)
        end
    elseif (source == telep) then
        local row, sel = dgsGridListGetSelectedItem(Telegridlist)
        if (sel == -1) then
            outputChatBox('* Select first', 255, 0, 0)
            return
        end
        player = dgsGridListGetItemText(Telegridlist, row, 1)
        triggerServerEvent("teleport", localPlayer, player)
    elseif (source == MN3_warp) then
        local check = dgsCheckBoxGetSelected(MN3_warp)
        if (check == true) then
            setElementData(localPlayer, 'WarpStat', 'لا يمكنك الإنتقال')
        else
            setElementData(localPlayer, 'WarpStat', 'يمكنك الإنتقال')
        end
    elseif (source == MN3_t9adm) then
        if (getPedOccupiedVehicle(localPlayer) == false) then
            dgsCheckBoxSetSelected(MN3_t9adm, false)
            outputChatBox("#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: أنت لست سائق المركبة أو غير موجود في مركبة", 255, 0, 0, true)
            return
        end
        local res = dgsCheckBoxGetSelected(MN3_t9adm)
        if (res == true) then
            for i, v in pairs(getElementsByType("vehicle")) do
                setElementCollidableWith(v, getPedOccupiedVehicle(localPlayer), false)
            end
            outputChatBox("#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: تم تشغيل منع التصادم", 255, 0, 0, true)
        else
            outputChatBox("#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: تم إيقاف وضع التصادم", 255, 0, 0, true)
            for i, v in pairs(getElementsByType("vehicle")) do
                setElementCollidableWith(v, getPedOccupiedVehicle(localPlayer), true)
            end
        end
    elseif (source == GUIEditor.button[4]) then
        dgsSetVisible(windows, true)
        dgsSetText(windows, 'Server Cars')
		dgsSetVisible ( spawnit , true )
		dgsSetText ( spawnit , 'تطبيق' )
        dgsGridListClear(wndgrid)
        for i, v in ipairs(cars) do
            local row = dgsGridListAddRow(wndgrid)
            dgsGridListSetItemText(wndgrid, row, 1, v[1], false, false)
            dgsGridListSetItemData(wndgrid, row, 1, v[2])
        end
    elseif (source == spawnit) then
        local Text = dgsGetText(windows)
        if (Text == 'Server Cars') then
            local row, sel = dgsGridListGetSelectedItem(wndgrid)
            local carmodel = dgsGridListGetItemData(wndgrid, row, 1)
            triggerServerEvent('SpawnCar', localPlayer, carmodel)
        elseif (Text == 'Server Skins') then
            local row, sel = dgsGridListGetSelectedItem(wndgrid)
            local skinmodel = dgsGridListGetItemData(wndgrid, row, 1)
            triggerServerEvent('SkinC', localPlayer, skinmodel)
        elseif (Text == 'Server Sims') then
            local row, sel = dgsGridListGetSelectedItem(wndgrid)
            local simsmodel = dgsGridListGetItemData(wndgrid, row, 1)
            triggerServerEvent('addUpg', localPlayer, simsmodel)
        end
    elseif (source == GUIEditor.button[6]) then
        dgsSetVisible(windows, true)
        dgsSetText(windows, 'Server Skins')
        dgsGridListClear(wndgrid)
		dgsSetText ( spawnit , 'تطبيق' )
		dgsSetVisible ( spawnit , true )
        for i, v in ipairs(Skins) do
            local row = dgsGridListAddRow(wndgrid)
            dgsGridListSetItemText(wndgrid, row, 1, v[1], false, false)
            dgsGridListSetItemData(wndgrid, row, 1, v[2])
        end
    elseif (source == GUIEditor.button[7]) then
	if ( getPedOccupiedVehicle( localPlayer ) == false ) then return end
      --  dgsSetVisible(windows, true)
       -- dgsSetText(windows, 'Server Sims')
       -- dgsGridListClear(wndgrid)
       -- for i, v in ipairs(Wheels) do
       --     local row = dgsGridListAddRow(wndgrid)
       --     dgsGridListSetItemText(wndgrid, row, 1, v[1], false, false)
       --     dgsGridListSetItemData(wndgrid, row, 1, v[2])
       -- end
	   executeCommandHandler("xOpenGno6Control")
    elseif (source == GUIEditor.button[5]) then
        triggerServerEvent("cOpen", localPlayer)
    elseif (source == GUIEditor.button[511]) then
        dgsSetVisible(wndFont, true)
    elseif (source == GUIEditor.button[8]) then
        if (getPedOccupiedVehicle(localPlayer) == false) then
            return outputChatBox("#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: أنت لست سائق المركبة أو غير موجود في مركبة", 255, 0, 0, true)
        end
        local text = dgsGetText(GUIEditor.button[8])
        if (text == 'تشغيل الهيدروليك') then
            dgsSetText(GUIEditor.button[8], 'ايقاف الهيدروليك')
            triggerServerEvent('Hyd', localPlayer, "on")
        elseif (text == 'ايقاف الهيدروليك') then
            triggerServerEvent('Hyd', localPlayer, "off")
            dgsSetText(GUIEditor.button[8], 'تشغيل الهيدروليك')
        end
    end
end)

local collisionDisabled = false  -- تخزين حالة منع التصادم

-- دالة لتفعيل أو إيقاف مانع التصادم
function toggleCollision(state)
    local vehicle = getPedOccupiedVehicle(localPlayer)
    if vehicle then
        for _, v in pairs(getElementsByType("vehicle")) do
            setElementCollidableWith(v, vehicle, not state)
        end
        collisionDisabled = state
    end
end

-- عند دخول اللاعب إلى مركبة، تحقق من حالة منع التصادم وطبقها
addEventHandler("onClientVehicleEnter", root, function(vehicle, seat)
    if seat == 0 and collisionDisabled then  -- تحقق من أن اللاعب هو السائق
        toggleCollision(true)
    end
end)

-- عند استدعاء مركبة جديدة، طبق مانع التصادم إذا كان مفعلًا
addEventHandler("onClientVehicleSpawn", root, function(vehicle)
    if collisionDisabled then
        setTimer(function()
            toggleCollision(true)
        end, 100, 1)
    end
end)

-- إضافة حدث لتفعيل أو إيقاف مانع التصادم عند الضغط على الـ CheckBox
addEventHandler("onDgsMouseClickDown", root, function()
    if (source == MN3_t9adm) then
        if not getPedOccupiedVehicle(localPlayer) then
            dgsCheckBoxSetSelected(MN3_t9adm, false)
            outputChatBox("#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: أنت لست سائق المركبة أو غير موجود في مركبة", 255, 0, 0, true)
            return
        end
        local res = dgsCheckBoxGetSelected(MN3_t9adm)
        toggleCollision(res)
    end
end)

function closedColorPicker()
    Vehicle = getPedOccupiedVehicle(localPlayer)
    local r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4 = getVehicleColor(Vehicle, true)
    setVehicleColor(Vehicle, r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4)
    local r, g, b = getVehicleHeadLightColor(Vehicle)
    setVehicleHeadLightColor(Vehicle, r, g, b)
    Vehicle = nil
end


addEvent("cOpen", true)
addEventHandler("cOpen", root, function()
    local playerVehicle = getPedOccupiedVehicle(localPlayer)
    if playerVehicle and getVehicleController(playerVehicle) == localPlayer then
        triggerServerEvent("cOpen", resourceRoot)
        colorPicker.setValue({r, g, b})
        colorPicker.openSelect(colors)
    else
outputChatBox("#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: أنت لست سائق المركبة أو غير موجود في مركبة", 255, 0, 0, true)
    end
end)
function updateColor()
    Vehicle = getPedOccupiedVehicle(localPlayer)
    if (not colorPicker.isSelectOpen) then
        return
    end
    local r, g, b = colorPicker.updateTempColors()
    if (Vehicle and isElement(Vehicle)) then
        local r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4 = getVehicleColor(Vehicle, true)
        if (guiCheckBoxGetSelected(checkColor1)) then
            r1, g1, b1 = r, g, b
        end
        if (guiCheckBoxGetSelected(checkColor2)) then
            r2, g2, b2 = r, g, b
        end
        if (guiCheckBoxGetSelected(checkColor3)) then
            r3, g3, b3 = r, g, b
        end
        if (guiCheckBoxGetSelected(checkColor4)) then
            r4, g4, b4 = r, g, b
        end
        if (guiCheckBoxGetSelected(checkColor5)) then
            setVehicleHeadLightColor(Vehicle, r, g, b)
        end
        triggerServerEvent("updateColor", resourceRoot, r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4)
    end
end
addEventHandler("onClientRender", root, updateColor)

addEvent("closedColorPicker", true)
addEventHandler("closedColorPicker", root, closedColorPicker)

addEvent("cClose", true)
addEventHandler("cClose", root, function()
    colorPicker.closeSelect(colors)
end)
addEventHandler ( "onPlayerQuit", root, 
    function ( ) 
        if Vehicle[source] then 
            if isElement ( Vehicle[source] ) then 
                destroyElement(Vehicle[source]) 
            end 
            Vehicle[source] = nil 
        end 
    end 
) 
