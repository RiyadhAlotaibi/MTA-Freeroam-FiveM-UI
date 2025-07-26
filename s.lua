function warp ( p, to )
	local x, y, z, r, dim, int
	if type ( to ) == "table" then
		x, y, z = unpack ( to )
		r, dim, int = 0, 0, 0
	else
		x, y, z = getElementPosition ( to )
		_, _, r = getElementRotation ( to )
		dim = getElementDimension ( to )
		int = getElementInterior ( to )
	end
	local target = getPedOccupiedVehicle ( p ) or p
	x = x - math.sin ( math.rad ( r ) ) * 2
	y = y + math.cos ( math.rad ( r ) ) * 2
	setTimer ( setElementPosition, 1000, 1, target, x, y, z + 1 )
	fadeCamera ( p, false, 1, 0, 0, 0 )
	setElementDimension ( target, dim )
	setElementInterior ( target, int )
	setTimer ( fadeCamera, 1000, 1, p, true, 1 )
end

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
addEvent("stopanim",true)
addEventHandler("stopanim",getRootElement(),function ( ) 
	setPedAnimation (client)
end)
addEvent("AnimationSet",true)
addEventHandler("AnimationSet",getRootElement(), 
	function (block, ani)
		if(source)then
			if(block)then
			setPedAnimation(source,block,ani,-1,true ,false ,false,false)
			else
				setPedAnimation(source)
			end
		end
	end)
	
addCommandHandler("anim",
	function (gracz, block, ani)
		if(block and ani)then
			triggerEvent("AnimationSet",gracz, tostring(block),tostring(ani), true)
		else
			triggerEvent("AnimationSet",gracz)
		end
	end)
	
addEvent('kys', true)
addEventHandler('kys', root , function ( )
	if not isPedDead ( client ) then
	killPed ( client )
	end
end)
addEvent('fixveh', true)
addEventHandler('fixveh', root , function ( )
	if  isPedInVehicle ( client ) then
	fixVehicle ( getPedOccupiedVehicle ( client ) )
	outputChatBox("#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: تم إصلاح السياره بنجاح", 255, 0, 0, true)
	end
end)
addEvent('giveWeapon', true)
addEventHandler('giveWeapon', root , function ( wea )
	giveWeapon ( client , wea )
end)

addEvent('teleport', true)
addEventHandler('teleport', root , function ( Playername )
	local Player = getPlayerFromName ( Playername )
	print(Playername)
		if ( Player ) then
		
		if ( Player ~= client ) then
		
			if ( getElementData ( Player , 'WarpStat' ) == 'يمكنك الإنتقال' ) then
				if ( isElement ( Player ) and isPedInVehicle ( Player ) ) then
					local vehicle = getPedOccupiedVehicle ( Player )
					local seats = getVehicleMaxPassengers ( vehicle ) + 1
					local i = 0
					while ( i < seats ) do
						if ( not getVehicleOccupant ( vehicle, i ) ) then
							setTimer ( warpPedIntoVehicle, 1000, 1, client, vehicle, i )
							fadeCamera ( client, false, 1, 0, 0, 0 )
							setTimer ( fadeCamera, 1000, 1, client, true, 1 )
							setElementData ( client , 'HajwalahWarp', nil )
							break
						end
						i = i + 1
					end
					if ( i >= seats ) then
						warp ( client, Player )
						outputChatBox('* تم نقلك بجانب سيارة اللاعب لأن السيارة فل .',client,255,0,0,true)
						outputConsole ( "Player's vehicle is full ("..getVehicleName ( vehicle ).." - Seats: "..seats..")", source )
					end
				else
					warp ( client, Player )
				
				end
			else
			outputChatBox('* هذا اللاعب قام بتفعيل خاصية منع الانتقال', client , 255 , 0 ,0 , true )
			end
		else
	outputChatBox('* لا يمكنك الإنتقال إلى نفسك', client , 255 , 0 , 0 , true )
		end
		else
		outputChatBox('* هذا اللاعب غير موجود', client , 255 , 0 , 0 , true )
		end
end)
addEvent('SkinC', true)
addEventHandler('SkinC', root , function ( Skin )
		if ( Skin ) then
		
		setElementModel ( client , tonumber ( Skin ) )
		
	outputChatBox('#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: تم التغيير بنجاح ', client , 0 ,255,0 , true )
		
		end
end)
Veh = {}
addEvent('SpawnCar', true)
addEventHandler('SpawnCar', root, function (Car)
    if (Veh[client]) then
        destroyElement(Veh[client])
        Veh[client] = nil
    end

    local x, y, z = getElementPosition(client)
    
    

    Veh[client] = createVehicle(tonumber(Car), x, y, z)
    warpPedIntoVehicle(client, Veh[client])
end)

addEventHandler('onPlayerQuit', root, function()
    if (Veh[source]) then
        destroyElement(Veh[source])
        Veh[source] = nil
    end
end)

addEvent('updateColor',true)
addEventHandler("updateColor", root, function(r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4)
    local playerVehicle = getPedOccupiedVehicle(client)
    if playerVehicle and isElement(playerVehicle) then
        setVehicleColor(playerVehicle, r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4)
        setElementData(playerVehicle, "vehicleColor", {r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4}, true)
    end
end)
addEvent("cOpen", true)
addEventHandler("cOpen", root, function()
    triggerClientEvent(source, "cOpen", source)
end)
addEvent("gColor", true)
addEventHandler("gColor", root, function(r, g, b)
    local playerVehicle = getPedOccupiedVehicle(client)
    if playerVehicle and isElement(playerVehicle) then
        setVehicleColor(playerVehicle, r, g, b)
        setElementData(playerVehicle, "vehicleColor", {r, g, b}, true)
    end
end)
addEvent("Hyd", true)
addEventHandler("Hyd", root, function(type)
	if ( type == "on" ) then
		outputChatBox('#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: لقد قمت بتركيب الهيدروليك ', client , 0 ,255,0 , true )

	addVehicleUpgrade ( getPedOccupiedVehicle ( client ), 1087 )
	else
	removeVehicleUpgrade( getPedOccupiedVehicle ( client ) , 1087)
		outputChatBox('#ffffff* #FFFFFF[ #a00000Root System #FFFFFF]: تم حذف الهيدروليك ', client , 0 ,255,0 , true )
end
end)

addEvent('setUpg',true)
addEventHandler('setUpg', root , function (upg)
	print(upg)
	local veh = getPedOccupiedVehicle ( client )
	addVehicleUpgrade ( veh , tonumber(upg) )
end)


addEventHandler("onPlayerJoin",root, 
function () 
    bindKey(source,"c","down",fix) 
end) 
  
addEventHandler("onResourceStart",resourceRoot, 
function () 
    for index, player in ipairs(getElementsByType("player")) do 
        bindKey(player,"c","down",fix) 
		
    end 
end) 
  
function fix (playerSource) 
    local vehicle = getPedOccupiedVehicle (playerSource) 
    if (vehicle and getVehicleController ( vehicle ) == playerSource) then 
        fixVehicle (vehicle) 
        local rX, rY, rZ = getElementRotation(vehicle)
					setElementRotation(vehicle, 0, 0, (rX > 90 and rX < 270) and (rZ + 180) or rZ)

    end 
end 
addCommandHandler ("fix" , fix) 

addEvent("giveJetPack", true)
addEventHandler("giveJetPack", root, function()
    givePedJetPack(source)
end)

addEvent("removeJetPack", true)
addEventHandler("removeJetPack", root, function()
    removePedJetPack(source)
end)