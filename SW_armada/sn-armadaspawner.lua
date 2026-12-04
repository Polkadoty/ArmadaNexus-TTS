-- Bundled by luabundle {"version":"1.6.0"}
local __bundle_require, __bundle_loaded, __bundle_register, __bundle_modules = (function(superRequire)
	local loadingPlaceholder = {[{}] = true}

	local register
	local modules = {}

	local require
	local loaded = {}

	register = function(name, body)
		if not modules[name] then
			modules[name] = body
		end
	end

	require = function(name)
		local loadedModule = loaded[name]

		if loadedModule then
			if loadedModule == loadingPlaceholder then
				return nil
			end
		else
			if not modules[name] then
				if not superRequire then
					local identifier = type(name) == 'string' and '\"' .. name .. '\"' or tostring(name)
					error('Tried to require ' .. identifier .. ', but no such module has been registered')
				else
					return superRequire(name)
				end
			end

			loaded[name] = loadingPlaceholder
			loadedModule = modules[name](require, loaded, register, modules)
			loaded[name] = loadedModule
		end

		return loadedModule
	end

	return require, loaded, register, modules
end)(nil)
__bundle_register("__root", function(require, _LOADED, __bundle_register, __bundle_modules)
-- Bundled by luabundle {"version":"1.6.0"}
local __bundle_require, __bundle_loaded, __bundle_register, __bundle_modules = (function(superRequire)
	local loadingPlaceholder = {[{}] = true}

	local register
	local modules = {}

	local require
	local loaded = {}

	register = function(name, body)
		if not modules[name] then
			modules[name] = body
		end
	end

	require = function(name)
		local loadedModule = loaded[name]

		if loadedModule then
			if loadedModule == loadingPlaceholder then
				return nil
			end
		else
			if not modules[name] then
				if not superRequire then
					local identifier = type(name) == 'string' and '\"' .. name .. '\"' or tostring(name)
					error('Tried to require ' .. identifier .. ', but no such module has been registered')
				else
					return superRequire(name)
				end
			end

			loaded[name] = loadingPlaceholder
			loadedModule = modules[name](require, loaded, register, modules)
			loaded[name] = loadedModule
		end

		return loadedModule
	end

	return require, loaded, register, modules
end)(nil)
__bundle_register("__root", function(require, _LOADED, __bundle_register, __bundle_modules)
----#include TTS_armada/src/Armada_Spawner
----#include ui/fleetSpawner
function onClick_ToggleUI(player, _, idValue)
    isMinimized = UI.getAttribute("armadaDisplay", "height")=="30"
    switchToCloud = UI.getValue("spawnerTitle")=="Armada Fleet Spawner" and idValue=="cloudBtn"
    switchToSpawn = UI.getValue("spawnerTitle")=="Armada Score Reporter" and idValue=="minimizeBtn"
    if isMinimized or switchToCloud or switchToSpawn then
        UI.show("spawnerTitle")
        UI.hide("shipSpawnerPanel")
        UI.hide("upgradeSpawnerPanel")
        UI.show("tabContainer")
        UI.setAttribute("armadaDisplay", "height", "800")
        UI.setAttribute("armadaDisplay", "width", "400")
        if idValue=="minimizeBtn" then
            UI.show("fleetSpawnerPanel")
            UI.hide("gameReporterPanel")
            UI.show("tabContainer")
            UI.setValue("spawnerTitle","Armada Fleet Spawner")
            UI.setAttribute("spawnerTitle","color","white")
            UI.setAttribute("minimizeBtn", "colors", "transparent|#803030|#800000|transparent")
            UI.setAttribute("minimizeBtn", "tooltip", "Minimize")
            UI.setAttribute("cloudBtn", "colors", "transparent|#308030|#308000|transparent")
            UI.setAttribute("cloudBtn", "tooltip", "Show ScoreReporting")
        elseif idValue=="cloudBtn" then
            UI.hide("fleetSpawnerPanel")
            UI.show("gameReporterPanel")
            UI.hide("tabContainer")
            UI.setValue("spawnerTitle","Armada Score Reporter")
            UI.setAttribute("spawnerTitle","color","#FFA040")
            UI.setAttribute("minimizeBtn", "colors", "transparent|#308030|#008000|transparent")
            UI.setAttribute("minimizeBtn", "tooltip", "Show Armada Fleet Spawner")
            UI.setAttribute("cloudBtn", "colors", "transparent|#803030|#800000|transparent")
            UI.setAttribute("cloudBtn", "tooltip", "Minimize")
        end
        UI.setAttribute("shortTitle","alignment","MiddleLeft")
        UI.show("shortTitle")
        -- UI.setAttribute("armadaDisplay","outlineSize","0 0")
        -- UI.setAttribute("armadaDisplay","outline","white")
    else
        UI.hide("spawnerTitle")
        UI.hide("fleetSpawnerPanel")
        UI.hide("shipSpawnerPanel")
        UI.hide("upgradeSpawnerPanel")
        UI.hide("gameReporterPanel")
        UI.hide("tabContainer")
        UI.setAttribute("armadaDisplay", "height", "30")
        UI.setAttribute("armadaDisplay", "width", "0")
        UI.setAttribute("minimizeBtn", "colors", "transparent|#308030|#008000|transparent")
        UI.setAttribute("minimizeBtn", "tooltip", "Show Armada Fleet Spawner")
        UI.setAttribute("cloudBtn", "colors", "transparent|#308030|#800000|transparent")
        UI.setAttribute("cloudBtn", "tooltip", "Show ScoreReporting")
        UI.setAttribute("shortTitle","alignment","MiddleCenter")
        UI.hide("shortTitle")
        -- UI.setAttribute("armadaDisplay","outlineSize","1 1")
        -- UI.setAttribute("armadaDisplay","outline","#303030")
    end
end
function onClick_selectArmadaTab(player, _, idValue)
    if UI.getAttribute("armadaDisplay", "height")=="30" then
        onClick_ToggleUI(player, _, idValue)
    end
    if idValue=="cloudBtn" then
        idValue="gameReporter"
    end
    if idValue=="minimizeBtn" then
        idValue="fleetSpawner"
    end
    local xml = UI.getXmlTable()
    for i=1,#xml do
        if(xml[i].attributes.id == "armadaDisplay") then
            local armadaPanel = xml[i]
            --xml[i].attributes.height = "70"
            --table.removeKey(xml[i].attributes, "offsetXY")
            for j=1,#(armadaPanel.children) do
                if(armadaPanel.children[j].attributes.class == "buttonPanel") then
                    UI.hide(armadaPanel.children[j].attributes.id)
                end
            end
        end
    end
    UI.show(idValue.."Panel")
    --UI.hide("ship7")
    -- updateStatusUI()
end
fleet_pastes = {}
function onEndEdit_updateList(player, value, id)
    fleet_pastes[player.color] = value
end
FLEETS = {}
ALL_TEAMS = "White|Brown|Red|Orange|Yellow|Green|Teal|Blue|Purple|Pink|Grey|Black"
-- function onClick_fleet_private(player, _, idValue)
--     local color = player.color
--     local currentPrivate = UI.getAttribute("Private", "color")
--     if currentPrivate == color then
--         UI.setAttribute("Private", "color","black")
--         UI.setAttribute("Private", "textColor","white")
--         UI.setAttribute("fleetListPaste", "visibility", "")
--         UI.setAttribute("fleetListPasteStandin", "visibility", "Noone")
--     else
--         other_colors = ALL_TEAMS:gsub(color,"")
--         other_colors = other_colors:gsub("||","|")
--         other_colors = other_colors:gsub("^|","")
--         other_colors = other_colors:gsub("|$","")
--         UI.setAttribute("Private", "color", color)
--         UI.setAttribute("fleetListPaste", "visibility", color)
--         UI.setAttribute("fleetListPasteStandin", "visibility", other_colors)
--     end
-- end
function linesToLineobjs(lines)
    -- first_line = true
    line_objs = {}
    for _,line in ipairs(lines) do
        line = string.gsub(line,"\r","")
        if not line:starts "=" then
            -- print("Parsing line: '"..line.."'")
            orig = line
            line = string.strip(line)
            count = string.match(line, "^[%s ]*[•%-·][%s ]+(%d+)%s+x%s+")
            if count==nil then
                count = string.match(line, "^(%d+)%s+")
            end
            -- if count~=nil then
            --     print("Found count: "..tostring(count))
            -- end
            line = replace(line, "^Author:.*","")
            line = replace(line, "^Faction:.*","")
            line = replace(line, "^Commander:.*","")
            line = replace(line, "^Points:.*","")
            line = replace(line, "^Squadrons:.*","")
            line = replace(line, " Objective:",":") -- Shorten "Assault Objective: " to "Assault:"
            line = replace(line, "Assault: ","") -- Remove objective types
            line = replace(line, "Defense: ","") -- Remove objective types
            line = replace(line, "Navigation: ","") -- Remove objective types
            line = replace(line, "%s%+%s%d+%:%s%d+","") -- handle Starhawk-class Mk.II (150 + 84: 234)
            line = replace(line, "[%s ]+%(com%)","") -- remove " (com)" indicator
            line = replace(line, "[%s ]+%(off%)","") -- remove " (off)" indicator
            line = replace(line, "[%s ]+%(wpn%)","") -- remove " (wpn)" indicator
            line = replace(line, "[%s ]+%(rep off%)","") -- remove " (rep off)" indicator
            line = replace(line, "^[%s ]*[•%-·][%s ]+","") -- remove all bullets NOTE: THAT IS NOT A NORMAL SPACE!
            line = replace(line, "%d+%s+x%s+","") -- remove "• 2 x " for squadrons
            line = replace(line,"^%d+[%s ]+","") -- remove "2 " for squadrons
            -- line = replace(line,"^%-%s+","") -- replace by above
            line = replace(line,"[%s ]+%([%s ]*(%d+)[%s ]+points%)$"," (%1)") -- Shorten " ( 5 points)" -> " (5)"
            line = replace(line,"%[[%s ]+flagship[%s ]+%][%s ]+","") -- remove "[ flagship ]" indicato"
            line = replace(line,"%([%s ]*(%d+)[%s ]*%)$","(%1)") -- shorten "( 5 )" to "(5)"
            line = string.strip(line) -- remove leading/training spaces
            line = replace(line," +"," ") -- remove all multiple spaces
            line_nocost = string.gsub(line,"[%s ]+%([%s ]*%d+[%s ]*%)$","") -- create version without trailing cost" (5)"
            cost = string.match(line,"%((%d+)%)$")
            def = nil
            -- print(line)
            -- print(line_nocost)
            if line~=nil then
                def = CARDS[string.lower(line)] or SHIPS[string.lower(line)] or CARDS[string.lower(line_nocost)] or SHIPS[string.lower(line_nocost)]
            end
            if def~=nil then
                cost = def.cost
                parsed = def.name
            end
            table.insert(line_objs, {
                original = orig,
                parsed = line_nocost,
                cost = cost,
                count = count,
                def = def
            })
        end
    end
    return line_objs
end
lastParsed_lineObjs = nil
fleetOffset = 0
owning_color = nil
function onClick_fleet_parseFleet(player, _, idValue)
    fleetOffsets[player.color]=0
    UI.hide("fleetSpawnerInputLayout")
    UI.show("fleetSpawnerInputParsed")
    -- UI.show("fleetSpawnerHelpInner")
    list = fleet_pastes[player.color]
    -- clearSpawnArea(listSpawner)
    if list==nil or #list==0 then
        printToAll("Paste in fleet to spawn",{1,1,0})
        UI.show("fleetSpawnerInputLayout")
        UI.hide("fleetSpawnerInputParsed")
        -- UI.hide("fleetSpawnerHelpInner")
        return
    end
    lines = list:split("\n")
    lineobjs = linesToLineobjs(lines)
    FLEETS[player.color]=line_objs
    lastParsed_lineObjs = line_objs
    owning_color = player.color
    UI.setAttribute("spacingButton","outlineSize","1 1")
    UI.setAttribute("spacingButton","outline",owning_color) --"#"..Color.fromString(color):toHex(false))
    UI.setAttribute("spacingButton","textColor","white")
    updateParsed(player)
    -- layout(fleet, listSpawner.getPosition(), listSpawner.getRotation())
end
function updateParsed(player)
    -- line_objs = FLEETS[player.color]
    line_objs = lastParsed_lineObjs
    offset = fleetOffset--fleetOffsets[player.color] or 0
    -- UI.setAttribute("fleetMasterLayout", "minHeight", (#line_objs)*30)
    -- for i,obj in ipairs(line_objs) do
    -- print(offset)
    for idx=1+offset,36+offset do
        i = idx-offset
        -- print(i)
        obj  = line_objs[idx]
        if obj~=nil then
            -- print("Setting: 'line"..i.."count' to: '"..tostring(obj.count).."'")
            -- print(obj.original.." Cost: "..tostring(obj.cost))
            UI.setAttribute("line"..i.."Name","visibility","")
            UI.hide("line"..i.."icon")
            if obj.def==nil then
                UI.hide("line"..i.."count")
                UI.hide("line"..i.."_indicator")
                UI.setValue("line"..i.."Name", obj.original)
                UI.setAttribute("line"..i.."Name", "color", "red")
                UI.hide("line"..i.."CostOpen")
                UI.hide("line"..i.."Cost")
                UI.hide("line"..i.."CostClose")
                UI.hide("btn_line"..i.."omit")
                if #obj.original>0 then
                    if obj.origdef~=nil then
                        UI.show("btn_line"..i.."add")
                    end
                    UI.show("btn_line"..i.."search")
                else
                    UI.hide("btn_line"..i.."add")
                    UI.hide("btn_line"..i.."search")
                end
            else
                -- print(obj.parsed)
                -- print(tostring(obj.def.type=="Objective").." "..tostring(obj.def.move~=nil).." "..tostring( obj.def.maneuver~=nil))
                if obj.def.type=="Objective" then
                    UI.show("line"..i.."count")
                    UI.setValue("line"..i.."count","O:")
                    UI.hide("line"..i.."_indicator")
                    UI.setAttribute("line"..i.."Name","visibility",owning_color)
                elseif obj.def.move~=nil then
                    UI.show("line"..i.."_indicator")
                    UI.setValue("line"..i.."_indicator","x")
                    UI.show("line"..i.."count")
                    UI.setValue("line"..i.."count", obj.count or 1)
                elseif obj.def.maneuver~=nil then
                    UI.hide("line"..i.."count")
                    UI.hide("line"..i.."_indicator")
                else --must be a card
                    UI.show("line"..i.."icon")
                    UI.setAttribute("line"..i.."icon","image",obj.def.type)
                    UI.hide("line"..i.."count")
                    UI.show("line"..i.."_indicator")
                    UI.setValue("line"..i.."_indicator"," ")
                end
                UI.setValue("line"..i.."Name", obj.parsed)
                UI.setAttribute("line"..i.."Name", "color", "white")
                if obj.cost==nil then
                    UI.hide("line"..i.."CostOpen")
                    UI.hide("line"..i.."Cost")
                    UI.hide("line"..i.."CostClose")
                else
                    UI.show("line"..i.."CostOpen")
                    UI.show("line"..i.."Cost")
                    UI.setValue("line"..i.."Cost", obj.cost)
                    UI.show("line"..i.."CostClose")
                end
                UI.show("btn_line"..i.."omit")
                UI.hide("btn_line"..i.."add")
                UI.hide("btn_line"..i.."search")
            end
        else

            UI.hide("line"..i.."icon")
            UI.hide("btn_line"..i.."search")
            UI.hide("line"..i.."count")
            UI.hide("line"..i.."_indicator")
            UI.setValue("line"..i.."Name", " ")
            UI.hide("line"..i.."CostOpen")
            UI.hide("line"..i.."Cost")
            UI.hide("line"..i.."CostClose")
            UI.hide("btn_line"..i.."omit")
            UI.hide("btn_line"..i.."add")
        end
    end
    updateScrollButtons(player)
end
function onClick_fleet_backToInput(player, _, idValue)

    UI.show("fleetSpawnerInputLayout")
    UI.hide("fleetSpawnerInputParsed")
    -- UI.hide("fleetSpawnerHelpInner")
end
function onClick_fleet_clear(player, _, idValue)
    listSpawner = findObjectByName("List Spawner ("..player.color..")")
    if listSpawner~=nil then
        clearSpawnArea(listSpawner)
    else
        printToColor("Player Color is invalid: "..player.color, player.color, "Red")
    end
end
function onClick_fleet_spawn(player, _, idValue)

    -- fleet = createSpawningStructure(FLEETS[player.color])
    FLEETS[player.color] = lastParsed_lineObjs
    fleet = createSpawningStructure(lastParsed_lineObjs) --Use visible, NOT last parsed for player
    listSpawner = findObjectByName("List Spawner ("..player.color..")")

    width = layout(player, fleet, listSpawner.getPosition(), listSpawner.getRotation(),0,false) --testrun
    -- print(width)
    base_x = 55-width/2
    spawnDataCard(fleet, vector.add(listSpawner.getPosition(),vector.rotate({base_x-3,0,0.7}, listSpawner.getRotation()[2])), listSpawner.getRotation(),FLEETS[player.color][1].original)
    -- print(base_x)
    layout(player, fleet, listSpawner.getPosition(), listSpawner.getRotation(),base_x,true)
    -- updateFleetCostDisplay(player.color)
    -- Wait.time(|| updateAllScores(),2,0)
end
function Action_fleet_spawn(datacard, color, alt_click)
    if alt_click then
        return
    end
    onClick_fleet_clear({color=color}, _, nil)
    list = datacard.getDescription()
    lines = list:split("\n")
    lineobjs = linesToLineobjs(lines)
    FLEETS[color] = lineobjs
    fleet = createSpawningStructure(lineobjs)
    listSpawner = findObjectByName("List Spawner ("..color..")")
    width = layout(player, fleet, listSpawner.getPosition(), listSpawner.getRotation(),0,false) --testrun
    base_x = 55-width/2
    layout(player, fleet, listSpawner.getPosition(), listSpawner.getRotation(),base_x,true)
    clonedatacard = datacard
    if datacard.getLock() then
        clonedatacard = datacard.clone({
            position = datacard.getPosition()
        })
    end
    clonedatacard.setPositionSmooth(vector.add(listSpawner.getPosition(),vector.rotate({base_x-3,0,0.7}, listSpawner.getRotation()[2])), false, false)
    clonedatacard.setRotationSmooth(listSpawner.getRotation() + Vector(0,180,0), false, false)
    clonedatacard.setLock(false)
    -- Wait.time(|| updateAllScores(),2,0)
    -- Wait.frames(|| updateFleetCostDisplay(color), 10)
end
function GetShipSquadronCardsForColor(color)
    listSpawner = findObjectByName("List Spawner ("..color..")")
    cards = T(getAllObjects()):Where(|o| o.tag=="Card"):Where(|c| inFleetSpawnArea(listSpawner, c)):OrderBy(|c| listSpawner.positionToLocal(c.getPosition())[1] - listSpawner.positionToLocal(c.getPosition())[3]/100)
        :Where(|c| c.getName())
    return cards
end
function GetFleetForColor(color)
    listSpawner = findObjectByName("List Spawner ("..color..")")
    list = T(getAllObjects()):Where(|o| o.tag=="Card" and inFleetSpawnArea(listSpawner, o)):OrderBy(|c| listSpawner.positionToLocal(c.getPosition())[1] - listSpawner.positionToLocal(c.getPosition())[3]/100):Select(|c| c.getName())
    lineobjs = linesToLineobjs(list)
    return createSpawningStructure(lineobjs)
end
function Action_store_fleet(obj, color, alt_click)
    if alt_click then
        return
    end
    listSpawner = findObjectByName("List Spawner ("..color..")")
    list = T(getAllObjects()):Where(|o| o.tag=="Card"):Where(|c| inFleetSpawnArea(listSpawner, c)):OrderBy(|c| listSpawner.positionToLocal(c.getPosition())[1] - listSpawner.positionToLocal(c.getPosition())[3]/100):Select(|c| c.getName())
    lineobjs = linesToLineobjs(list)
    fleet = createSpawningStructure(lineobjs)
    datacardNames = T(getAllObjects()):Where(|c| isDatacard(c) and inFleetSpawnArea(listSpawner, c)):Select(|d| d.getName())

    if #datacardNames>0 then
        obj.setName(datacardNames[1])
        broadcastToColor("Inherited Fleet name from existing datacard...\n"..datacardNames[1],color,{0,1,1})
    else
        obj.setName("Right Click and change Name in Name Field")
    end
    obj.setDescription(fleetToString(fleet))
    broadcastToColor("Stored Fleet to Datacard!", color, {0,1,0})
    -- for _,card in ipairs(list) do
    --     print (card.getName())
    -- end
    faction = nil
    if #fleet.ships > 0 then
        faction = fleet.ships[1].def.faction
    end

    if faction=="Empire" then
        obj.setColorTint({52/255,52/255,52/255})
    elseif faction=="Republic" then
        obj.setColorTint({78/255,0,0})
    elseif faction=="Separatist" then
        obj.setColorTint({23/255,51/255,142/255})
    end

    Global.call('drawDatacardButtons',obj)
end
function fleetToString(fleet)
    if fleet==nil then return "" end
    faction = nil
    commander = nil
    totalPoints = 0
    local str = "\n"
    for _,obj in ipairs(fleet.objectives) do
        str = str..obj.def.category..": "..obj.def.name.."\n"
    end
    str = str.."\n"
    for _,ship in ipairs(fleet.ships) do
        str = str..ship.def.name.." ("..ship.def.cost
        -- if ship.upgradeCost>0 then
        --     str = str.." + "..ship.upgradeCost..": "..(ship.def.cost+ship.upgradeCost)
        -- end
        str = str..")\n"
        for _,def in ipairs(ship.upgrades) do
            str = str.." - "..def.name.." ("..def.cost..")\n"
            if def.type=="Commander" then
                commander = def.name
            end
        end
        str = str.."= "..(ship.def.cost+ship.upgradeCost).." Points\n"
        str = str.."\n"
        faction = ship.def.faction
        totalPoints = totalPoints+ship.def.cost+ship.upgradeCost
    end
    if commander~=nil then
        str = "Commander: "..commander.."\n"..str
    end
    if faction~=nil then
        str = "Faction: "..faction.."\n"..str
    end
    if #fleet.squads>0 then
        squadronCost = 0
        squadronStr = ""
        for _,squad in ipairs(fleet.squads) do
            if squad.count~=nil and squad.count>1 then
                squadronStr = squadronStr.." - "..squad.count.." x "..squad.def.name.." ("..(squad.def.cost*squad.count)..")\n"
            else
                squadronStr = squadronStr.." - "..squad.def.name.." ("..squad.def.cost..")\n"
            end
            squadronCost = squadronCost+squad.def.cost*(squad.count or 1)
        end
        -- str = str.."Squadrons ("..squadronCost.."): \n"
        str = str.."Squadrons: \n"
        str = str..squadronStr
        str = str.."= "..squadronCost.." Points\n"
        totalPoints = totalPoints+squadronCost
    end
    str = str.."\nTotal Points: "..totalPoints
    return str
end
function spawnDataCard(fleet, pos, rot, name)
    faction = nil
    if #fleet.ships > 0 then
        faction = fleet.ships[1].def.faction
    end
    local obj_parameters = {}
    obj_parameters.type = 'Custom_Model'
    obj_parameters.position = pos
    obj_parameters.rotation = vector.add(rot,{0,180,0})
    obj_parameters.scale = {1, 1, 1}


    local datacard = spawnObject(obj_parameters)
    local custom = {}
    -- custom.image = "http://i.imgur.com/EUi3Wog.png"
    -- custom.stackable = true
    custom.mesh = "https://pastebin.com/raw/SfxVnnbz" --ASSETS_ROOT.."misc/datacard.obj"
    custom.diffuse = ASSETS_ROOT.."misc/datacard_diffuse.png"
    custom.type = 0 --generic
    custom.material = 3 --cardboard
    datacard.setCustomObject(custom)

    if faction=="Empire" then
        datacard.setColorTint({52/255,52/255,52/255})
    elseif faction=="Republic" then
        datacard.setColorTint({78/255,0,0})
    elseif faction=="Separatist" then
        datacard.setColorTint({23/255,51/255,142/255})
    end
    datacard.setName(name)
    datacard.setDescription(fleetToString(fleet))
end
function findObjectByName(name)
    for i,obj in ipairs(getAllObjects()) do
        if obj.getName()==name then return obj end
    end
end
function onClick_fleet_OmitLine(player, _, idValue)
    i = tonumber(idValue:match("line(%d+)omit"))
    idx = i +  fleetOffset -- fleetOffsets[player.color] or 0
    line_objs = lastParsed_lineObjs --FLEETS[player.color]
    if line_objs[idx].origdef == nil then
        line_objs[idx].origdef = line_objs[idx].def
    end
    line_objs[idx].def = nil
    updateParsed(player)
end
function onClick_fleet_AddLine(player, _, idValue)
    i = tonumber(idValue:match("line(%d+)add"))
    line_objs = lastParsed_lineObjs
    -- idx = i + fleetOffsets[player.color] or 0
    idx = i + fleetOffset
    line_objs[idx].def = line_objs[idx].origdef
    updateParsed(player)
end
function onClick_fleet_SearchLine(player, _, idValue)
    line_objs = lastParsed_lineObjs
    i = tonumber(idValue:match("line(%d+)search"))
    -- idx = i + fleetOffsets[player.color] or 0
    idx = i + fleetOffset
    if line_objs[idx].origdef == nil then
        line_objs[idx].origdef = line_objs[idx].def
    end

    bestKey = fuzzyStringSearch(line_objs[idx].original)
    printToColor("The best I can find is: '"..tostring(bestKey).."'",player.color,"Teal")
    def = SHIPS[bestKey]
    if def == nil then
        def = CARDS[bestKey]
    end
    line_objs[idx].def = def
    line_objs[idx].parsed = def.name
    line_objs[idx].cost = def.cost
    updateParsed(player)
end
fleetOffsets = {}
function onClick_fleet_scrollDown(player, _, idValue)
    -- fleetOffsets[player.color] = math.min(34,(fleetOffsets[player.color] or 0)+5)
    -- maxOffset = math.max(#FLEETS[player.color]-36,0)
    -- fleetOffsets[player.color] = math.min(maxOffset, fleetOffsets[player.color])

    fleetOffset = math.min(34,(fleetOffset)+5)
    maxOffset = math.max(#lastParsed_lineObjs-36,0)
    fleetOffset = math.min(maxOffset, fleetOffset)
    updateParsed(player)
    updateScrollButtons(player)
end
function onClick_fleet_scrollUp(player, _, idValue)
    -- fleetOffsets[player.color] = math.max(0,(fleetOffsets[player.color] or 0)-5)
    fleetOffset = math.max(0,fleetOffset-5)
    updateParsed(player)
    updateScrollButtons(player)
end
function updateScrollButtons(player)
    -- if fleetOffsets[player.color]==nil or fleetOffsets[player.color]==0 then
    if fleetOffset==0 then
        UI.setAttribute("parseScrollUp", "iconColor", "#404040")
        -- UI.setAttribute("parseScrollDown", "colors", "transparent|transparent|transparents|transparent")
        -- UI.setAttribute("parseScrollUp", "interactable", "false")
    else
        UI.setAttribute("parseScrollUp", "iconColor", "#FFFFFF")
        -- UI.setAttribute("parseScrollDown", "colors", "transparent|#808080|#404040|transparent")
        -- UI.setAttribute("parseScrollUp", "interactable", "true")
    end

    -- maxOffset = math.max(#FLEETS[player.color]-36,0)
    -- if fleetOffsets[player.color]==maxOffset then
    maxOffset = math.max(#lastParsed_lineObjs-36,0)
    if fleetOffset==maxOffset then
        UI.setAttribute("parseScrollDown", "iconColor", "#404040")
    else
        UI.setAttribute("parseScrollDown", "iconColor", "#FFFFFF")
    end
end
function onClick_toggle_commandPopup(player, _, idValue)
    local active = UI.getAttribute("commandPopup","active")
    if active==nil or active=="true" then
        UI.hide("commandPopup")
    else
        UI.show("commandPopup")
    end
end
VICTORY_TOKEN_VALUE = 0
DOUBLE_OBJECTIVE_SHIP = false
HALF_SCORE_DAMAGED_SHIP = false
MOST_VICTORY_75 = false
function onClick_toggle_victoryToken(player, _, idValue)
    local active = UI.getAttribute("victoryTokenPopup","active")
    if active==nil or active=="true" then
        UI.hide("victoryTokenPopup")
    else
        UI.show("victoryTokenPopup")
    end
end
VICTORY_BUTTONS = {
    "Victory_10","Victory_15","Victory_20","Victory_25","Victory_30","Victory_40","Victory_50","Victory_IntelSweep","Victory_MostWanted","Victory_OpeningSalvo"
}
function onClick_select_victoryToken(player, _, idValue)
    for _,id in ipairs(VICTORY_BUTTONS) do
        UI.setAttribute(id,"color", "black")
        UI.setAttribute(id,"textColor", "white")
        UI.setAttribute(idValue,"fontStyle", "Normal")
    end
    UI.setAttribute(idValue,"color", "#FFFF80")
    UI.setAttribute(idValue,"textColor", "black")
    UI.setAttribute(idValue,"fontStyle", "Bold")
    idValue = idValue:gsub("Victory_","")
    points = tonumber(idValue)
    if points~=nil then
        VICTORY_TOKEN_VALUE = points
    else
        VICTORY_TOKEN_VALUE = 0
    end
    DOUBLE_OBJECTIVE_SHIP = idValue=="MostWanted"
    HALF_SCORE_DAMAGED_SHIP = idValue=="OpeningSalvo"
    MOST_VICTORY_75 = idValue=="IntelSweep"
end
function onClick_show_helpPage(player, _, idValue)
    for i=0,10 do
        UI.hide("helpPage"..i)
        UI.setAttribute("helpPage"..i.."btn","class","pagination")
        UI.setAttribute("helpPage"..i.."btn","color","black")
        UI.setAttribute("helpPage"..i.."btn","textColor","white")
    end
    UI.show(idValue:gsub("btn",""))
    UI.setAttribute(idValue,"class","paginationActive")
    UI.setAttribute(idValue,"color","yellow")
    UI.setAttribute(idValue,"textColor","black")

end
function onClick_dismiss_fleetHelp(plauer, _, idValue)
    UI.hide("fleetSpawnerHelpOuter")
end
spacing = "Compact"
function onClick_fleet_togglespacing(player, _, idValue)
    if spacing=="Compact" then
        spacing="S p a r s e"
    else
        spacing="Compact"
    end
    UI.setAttribute("spacingButton","text",spacing)
    UI.setAttribute("spacingButton","textColor","White")
end
----#include gameReporter

local Http = require("ge_tts/Http")
Http.setProxyUrl('https://ttsarmada.herokuapp.com/forward')
FIREBASE_COLLECTION = 'games'
--FIREBASE_COLLECTION = 'games_vassal'
--FIREBASE_COLLECTION = 'games_vassal_fantasy'

FIRST_FLEET = nil
SECOND_FLEET = nil
function onClick_selectGameReporterTab(player, _, idValue)
    onClick_ToggleUI(player, _, idValue)

    onClick_refreshObjective()
    --Autocalculate Scores?
    updateAllScores()
    for i, color in ipairs(Player.getColors()) do
        UI.hide(color.."1")
        UI.hide(color.."2")
    end
    for color, fleet in pairs(FLEETS) do
        if fleet~=nil then
            UI.show(color.."1")
            UI.show(color.."2")
        end
    end
    --Autocalculate Players
    autoSelectFirstSecondPlayer()
    updateScore()
end
function onClick_selectReportingTab(player, _, idValue)
    UI.show("scoreTabBody")
    UI.show("submitScore")
    UI.hide("resultTabBody")
end
standingOffset = 0
function onClick_standings_scrollUp(player, _, idValue)
    if standingOffset>0 then
        standingOffset = standingOffset - 10
    end
    updateStandingsScrollButtons()
    updateRankings()
end
function onClick_standings_scrollDown(player, _, idValue)
    if standingOffset+10<#rankings then
        standingOffset = standingOffset + 10
    end
    updateStandingsScrollButtons()
    updateRankings()
end
function updateStandingsScrollButtons()
    if standingOffset==0 then
        UI.setAttribute("parseStandingScrollUp", "iconColor", "#404040")
    else
        UI.setAttribute("parseStandingScrollUp", "iconColor", "#FFFFFF")
    end
    if standingOffset+10<#standings then
        UI.setAttribute("parseStandingScrollDown", "iconColor", "#404040")
    else
        UI.setAttribute("parseStandingScrollDown", "iconColor", "#FFFFFF")
    end
end
standings = nil
function onClick_selectStandingsTab(player, _, idValue)
    UI.show("resultTabBody")
    UI.hide("scoreTabBody")
    UI.hide("submitScore")
    if standings == nil then
        standings = {}
        -- result_api = "https://firestore.googleapis.com/v1/projects/ttsarmada/databases/(default)/documents/players/Kelorn"
        -- WebRequest.get(result_api, self, "loadResults")
        ranking_api = "https://firestore.googleapis.com/v1/projects/ttsarmada/databases/(default)/documents/index/ranked"
        WebRequest.get(ranking_api, self, "loadRanked")
    end
    onClick_loadMyStandings(player, _, idValue)
end
function onClick_loadMyStandings(player, _, idValue)
    UI.setValue("myresultName", player.steam_name)
    UI.setValue("myrankedresultName", player.steam_name)
    UI.setValue("myresultGames",0)
    UI.setValue("myrankedresultELO",1000)
    UI.setValue("myrankedresultWins",0)
    UI.setValue("myrankedresultGames",0)
    UI.setValue("myrankedresultRate",0)
    UI.setValue("myrankedresultRanking","")

    if results[player.steam_name]==nil then
        result_api = "https://firestore.googleapis.com/v1/projects/ttsarmada/databases/(default)/documents/players/"..player.steam_name
        -- print(result_api)
        WebRequest.get(result_api, self, "loadResults")
    else
        updateRankings()
    end
end
rankings = {}
function loadRanked(res)
    if res.is_error then
        printToAll(res.error,{1,0,0})
    else
        ranked = JSON.decode(res.text)
        for i,value in ipairs(ranked['fields']['players']['arrayValue']['values']) do
            name = value['stringValue']
            rankings[i] = name
            if results[name]==nil then
                result_api = "https://firestore.googleapis.com/v1/projects/ttsarmada/databases/(default)/documents/players/"..name
                -- print(result_api)
                WebRequest.get(result_api, self, "loadResults")
            end
        end
        updateStandingsScrollButtons()
    end
end
results = {}
function loadResults(res)
    if res.is_error then
        printToAll(res.error,{1,0,0})
    else
        standings = JSON.decode(res.text)

        result = {
            name = standings['fields']['steamname']['stringValue'],
            elo = tonumber(standings['fields']['ranked_elo']['integerValue']),
            unranked_elo = tonumber(standings['fields']['hidden_elo']['integerValue']),
            winrate = 0,
            unranked_winrate = 0
        }
        result.wins = tonumber(standings['fields']['ranked_won']['integerValue'])
        result.games = tonumber(standings['fields']['ranked_played']['integerValue'])
        result.unranked_wins = tonumber(standings['fields']['games_won']['integerValue'])
        result.unranked_games = tonumber(standings['fields']['games_played']['integerValue'])
        if result.games>0 then
            result.winrate = math.floor(100*result.wins/result.games)
        end
        if result.unranked_games>0 then
            result.unranked_winrate = math.floor(100*result.unranked_wins/result.unranked_games)
        end
        results[result.name] = result
        -- print(res.text)
        updateRankings()
    end
end
function updateRankings()
    local max_games = 1
    local max_wins = 1
    local max_elo = 1000
    local min_elo = 1000
    for _,ranking in pairs(results) do
        if ranking.games>max_games then
            max_games = ranking.games
        end
        if ranking.wins>max_wins then
            max_wins = ranking.wins
        end
        if ranking.elo>max_elo then
            max_elo = ranking.elo
        end
        if ranking.elo<min_elo then
            min_elo = ranking.elo
        end
    end
    for i=1,10 do
        name = rankings[standingOffset+i]
        result = results[name]
        if result~=nil then
            UI.show("resultRow"..i)
            UI.setValue("resultRanking"..i,standingOffset+i)
            UI.setValue("resultName"..i,result.name)
            UI.setValue("resultELO"..i,result.elo)
            UI.setAttribute("resultELO"..i, "color", "rgb(1,1,"..(1-math.pow((result.elo-min_elo)/(max_elo-min_elo),2))..")")
            UI.setValue("resultWins"..i,result.wins)
            UI.setAttribute("resultWins"..i, "color", "rgb("..(0.3+0.7*(1-math.pow(result.wins/max_wins,2)))..",1,"..(0.3+0.7*(1-math.pow(result.wins/max_wins,2)))..")")
            UI.setValue("resultGames"..i,result.games)
            UI.setAttribute("resultGames"..i, "color", "rgb("..(0.3+0.7*(1-math.pow(result.games/max_games,2)))..","..(0.3+0.7*(1-math.pow(result.games/max_games,2)))..",1)")
            UI.setValue("resultRate"..i,result.winrate)
            UI.setAttribute("resultRate"..i, "color", "rgb("..math.min(2*(1-result.winrate/100),1)..","..math.min(2*(result.winrate/100),1)..",0)")
        else
            UI.hide("resultRow"..i)
        end
    end
    name = UI.getValue("myresultName")
    result = results[name]
    if result~=nil then
        -- UI.setValue("myresultELO",result.unranked_elo)
        -- UI.setAttribute("myresultELO", "color", "rgb(1,1,"..(1-math.pow((result.unranked_elo-min_elo)/(max_elo-min_elo),2))..")")
        -- UI.setValue("myresultWins",result.unranked_wins)
        -- UI.setAttribute("myresultWins", "color", "rgb("..(0.3+0.7*(1-math.pow(result.unranked_wins/max_wins,2)))..",1,"..(0.3+0.7*(1-math.pow(result.unranked_wins/max_wins,2)))..")")
        UI.setValue("myresultGames",result.unranked_games)
        UI.setAttribute("myresultGames", "color", "rgb("..(0.3+0.7*(1-math.pow(result.unranked_games/max_games,2)))..","..(0.3+0.7*(1-math.pow(result.unranked_games/max_games,2)))..",1)")
        -- UI.setValue("myresultRate",result.unranked_winrate)
        -- UI.setAttribute("myresultRate", "color", "rgb("..math.min(2*(1-result.unranked_winrate/100),1)..","..math.min(2*(result.unranked_winrate/100),1)..",0)")


        UI.setValue("myrankedresultELO",result.elo)
        UI.setAttribute("myrankedresultELO", "color", "rgb(1,1,"..(1-math.pow((result.elo-min_elo)/(max_elo-min_elo),2))..")")
        UI.setValue("myrankedresultWins",result.wins)
        UI.setAttribute("myrankedresultWins", "color", "rgb("..(0.3+0.7*(1-math.pow(result.wins/max_wins,2)))..",1,"..(0.3+0.7*(1-math.pow(result.wins/max_wins,2)))..")")
        UI.setValue("myrankedresultGames",result.games)
        UI.setAttribute("myrankedresultGames", "color", "rgb("..(0.3+0.7*(1-math.pow(result.games/max_games,2)))..","..(0.3+0.7*(1-math.pow(result.games/max_games,2)))..",1)")
        UI.setValue("myrankedresultRate",result.winrate)
        UI.setAttribute("myrankedresultRate", "color", "rgb("..math.min(2*(1-result.winrate/100),1)..","..math.min(2*(result.winrate/100),1)..",0)")

        if result.games<5 then
            UI.setValue("mynotes","Only "..tostring(5-result.games).." games left for Ranked Placement!")
            UI.setAttribute("mynotes","color", "#FF8080")
        else
            UI.setValue("mynotes","")
            for i,ranked_name in ipairs(rankings) do
                if ranked_name==name then
                    UI.setValue("mynotes","Currently Ranked: #"..tostring(i))
                    UI.setValue("myrankedresultRanking",tostring(i))
                    UI.setAttribute("mynotes","color", "#80FF80")
                end
            end
        end
    end
end
function autoSelectFirstSecondPlayer()
    -- for _,color in ipairs(Player.getColors()) do
    --     if FLEETS[color]~=nil then
    --         if FLEETS[color].secondPlayer then
    --             onClick_selectPlayer(color..2,2)
    --             break
    --         end
    --     end
    -- end
    -- for _,color in ipairs(Player.getColors()) do
    --     if FLEETS[color]~=nil then
    --         if not FLEETS[color].secondPlayer then
    --             onClick_selectPlayer(color..1,1)
    --             break
    --         end
    --     end
    -- end
    FIRST_FLEET = nil
    SECOND_FLEET = nil
    for color, fleet in pairs(FLEETS) do
        if fleet.secondPlayer then
            -- SECOND_FLEET = fleet
            onClick_selectPlayer(color..2,2)
            break
        end
    end
    for color, fleet in pairs(FLEETS) do
        if not fleet.secondPlayer then
            -- FIRST_FLEET = fleet
            onClick_selectPlayer(color..1,1)
            break
        end
    end
end
function onClick_refreshObjective(player, _, idValue)
    local objective = findObjective()
    UI.setValue("activeObjective",objective)
    if objective=="None?" then
        UI.setAttribute("activeObjective","color","#FF4040")
        UI.show("objectiveWarning")
        UI.show("objectiveRefresh")
    else
        UI.setAttribute("activeObjective","color","#80FF00")
        UI.hide("objectiveWarning")
        UI.hide("objectiveRefresh")
    end
end
function flatten(fleet)
    cards = {}
    if fleet == nil then return cards end
    for _,obj in ipairs(fleet.objectives) do
        table.insert(cards,obj.def.category..": "..obj.def.name)
    end
    for _,ship in ipairs(fleet.ships) do
        table.insert(cards,ship.def.name.." ("..ship.def.cost..")")
        for _,def in ipairs(ship.upgrades) do
            table.insert(cards," - "..def.name.." ("..def.cost..")")
        end
    end
    for _,squad in ipairs(fleet.squads) do
        if squad.count~=nil and squad.count>1 then
            table.insert(cards," - "..squad.count.." x "..squad.def.name.." ("..(squad.def.cost*squad.count)..")")
        else
            table.insert(cards," - "..squad.def.name.." ("..squad.def.cost..")")
        end
    end
    cardValues = {}
    for _,str in ipairs(cards) do
        table.insert(cardValues, {stringValue = str})
    end
    return cardValues
end
function onClick_score_submit(player, _, idValue)
    player1 = UI.getValue("Player1name")
    player2 = UI.getValue("Player2name")
    --player1score
    --player2score
    player1points = UI.getValue("Player1points")
    player2points = UI.getValue("Player2points")
    objective = UI.getValue("activeObjective")
    print("Getting fleet for player1: "..UI.getAttribute("Player1name","color"))
    fleet = FLEETS[UI.getAttribute("Player1name","color")]
    FIRST_FLEET = fleet
    player1faction = nil
    if fleet==nil then
        print("No fleet found for Player 1!")
        print("Please ensure players are seated on the correct side of the board, and reclick the appropriate colors for first and second player.")
        print("If all else fails, save the game, and reload, and retry score submission")
        return
    end
    if #fleet.ships > 0 then
        player1faction = fleet.ships[1].def.faction
    end
    player1fleet = flatten(fleet)
    if #player1fleet == 0 then
        print("No fleet found for Player 1!")
        return
    end
    print("Getting fleet for player2: "..UI.getAttribute("Player2name","color"))
    fleet = FLEETS[UI.getAttribute("Player2name","color")]
    SECOND_FLEET = fleet
    player2faction = nil
    if fleet==nil then
        print("No fleet found for Player 2!")
        print("Please ensure players are seated on the correct side of the board, and reclick the appropriate colors for first and second player.")
        print("If all else fails, save the game, and reload, and retry score submission")
        return
    end
    if #fleet.ships > 0 then
        player2faction = fleet.ships[1].def.faction
    end
    player2fleet = flatten(fleet)
    if #player2fleet == 0 then
        print("No fleet found for Player 2!")
        return
    end
    submitted = os.date("!%Y%m%dT%H%M%S").."."..string.format("%03d",math.random (999))
    -- print(submitted)
    broadcastToAll("Posting Game to Cloud.....", {1,1,1})
    url = "https://firestore.googleapis.com/v1/projects/ttsarmada/databases/(default)/documents/"..FIREBASE_COLLECTION
    -- url = "https://ttsarmada.herokuapp.com/databases/(default)/documents/games"
    -- print(FIRST_FLEET.score)
    -- print(SECOND_FLEET.score)
    Http.post(url,{
        ['fields'] = {
            player1 = { stringValue = tostring(player1)},
            player1SteamId = { stringValue = tostring(FIRST_FLEET.steam_id)},
            player1fleet = { arrayValue = { values = player1fleet} },
            player1faction = { stringValue = tostring(player1faction)},
            player1score = { integerValue = player1score or 0},
            player1scoreVerified = { integerValue = FIRST_FLEET.score},
            player1points = { integerValue = player1points or 5},
            objective = { stringValue = tostring(objective)},
            player2 = { stringValue = tostring(player2)},
            player2SteamId = { stringValue = tostring(SECOND_FLEET.steam_id)},
            player2fleet = { arrayValue = { values = player2fleet}},
            player2faction = { stringValue = tostring(player2faction)},
            player2score = { integerValue = player2score or 0},
            player2scoreVerified = { integerValue = SECOND_FLEET.score},
            player2points = { integerValue = player2points or 6},
            submitted = { stringValue = submitted},
            ranked = { booleanValue = RANKED},
            tournamentCode = { stringValue = TOURNAMENT_CODE or ""}
        }
    },{['Content-Type']="application/json"}, handle_score_submit)
end
function API_SET_GAMEREPORTER_COLLECTION(collection_name)
    printToAll("Set Game Reporter Collection to: "..collection_name, {0,1,1})
    FIREBASE_COLLECTION = collection_name
end
function handle_score_submit(resp, error)
    --Resp
    --statusCode
    --body>error>message
    if resp~=nil and resp['statusCode']==400 then
        broadcastToAll("Error with posting game!", {1,0,0})
        broadcastToAll("To fix this error: Save game, reload it, resubmit score. This will cause some objectives to score incorrectly, so double check points.", {0,1,1})
        print(resp['body']['error']['message'])
        return
    end
    -- print("Resp: ")
    -- for k,v in pairs(resp) do
    --     print("  ",k,":",v)
    -- end
    if error~=nil then
        broadcastToAll("Error: "..tostring(error), {1,0,0})
        broadcastToAll("To fix this error: Save game, reload it, resubmit score. This will cause some objectives to score incorrectly, so double check points.", {0,1,1})
        return
    end
    broadcastToAll("Game Successfully posted!", {0,1,0})
end
function onClick_selectPlayer1color(player, _, idValue)
    onClick_selectPlayer(idValue,1)
end
function onClick_selectPlayer2color(player, _, idValue)
    onClick_selectPlayer(idValue,2)
end
-- PLAYER_HAS_FLEET = {
--     false, false
-- }
function onClick_selectPlayer(idValue,i)
    color = UI.getAttribute(idValue,"color")
    -- printToAll(color,{1,1,1})
    if i==1 then
        FIRST_FLEET = FLEETS[color]
    else
        SECOND_FLEET = FLEETS[color]
    end
    if FLEETS[color]~=nil then
        -- print(Player[color].steam_name)
        UI.setAttribute("Player"..i.."name", "color", color)
        -- FLEETS[color].color = color
        if FLEETS[color].steam_name~=nil then
            -- FLEETS[color].steam_name = Player[color].steam_name
            -- FLEETS[color].steam_id = Player[color].steam_id
            UI.setValue("Player"..i.."name", FLEETS[color].steam_name)
        else
            -- FLEETS[color].steam_name = "Unknown"
            -- FLEETS[color].steam_id = nil
            UI.setValue("Player"..i.."name", "Unknown?")
        end
        -- FLEETS[color] = buildFleetFromZone(color)
        -- print("Stored fleet in: "..color)
        -- PLAYER_HAS_FLEET[i] = FLEETS[color]~=nil
        -- updateFleetCostDisplay(color)
        UI.show("Player"..i.."listFound")
        UI.hide("Player"..i.."listNotFound")
    else
        -- PLAYER_HAS_FLEET[i] = false
        UI.setAttribute("Player"..i.."name", "color", "#FF4040") --color
        UI.setValue("Player"..i.."name", "?")
        UI.hide("Player"..i.."listFound")
        UI.show("Player"..i.."listNotFound")
    end
    -- local p1hasfleet = PLAYER_HAS_FLEET[1]
    -- local p2hasfleet = PLAYER_HAS_FLEET[2]
    -- print(p1hasfleet,p2hasfleet)
    if FIRST_FLEET~=nil and SECOND_FLEET~=nil then
        Wait.frames(function()
            -- local p1color = UI.getAttribute("Player1name","color")
            -- local p2color = UI.getAttribute("Player2name","color")
            -- print(p1color, p2color)
            -- local p1score = FLEET_SCORE[p1color]
            -- local p2score = FLEET_SCORE[p2color]
            player1score = FIRST_FLEET.objective + SECOND_FLEET.totalDead
            FIRST_FLEET.score = player1score--p2score['lost']+p1score['objective']

            UI.setAttribute("player1score","outline","#80FF00")
            player2score = SECOND_FLEET.objective + FIRST_FLEET.totalDead
            SECOND_FLEET.score = player2score--p1score['lost']+p2score['objective']
            UI.setAttribute("player2score","outline","#80FF00")
            UI.setAttribute("player1score","text",FIRST_FLEET.score)
            UI.setAttribute("player2score","text",SECOND_FLEET.score)
            updateScore()
        end,1)
    end

end
function findObjective(noerror)
    for _,object in ipairs(getAllObjects()) do
        if  vector.length(vector.sub(object.getPosition(),{-40.66,0.97,-0.09}))<2 then
            Action_select_objective(object)
            return object.getName()
        end
    end
    if not noerror then
        printToAll("Click 'Choose' on Objective to move to Proper Location for auto-detection!",{1,0,0})
    end
    return "None?"
end
player1score = nil
function onInput_player1score(player, value, idValue)
    if value~=nil then
        player1score = tonumber(value)
    else
        player1score = value
    end
    updateScore()
    if value==nil then
        UI.setAttribute("player1score","outline","#FF4040")
    else
        UI.setAttribute("player1score","outline","#80FF00")
    end
end
player2score = nil
function onInput_player2score(player, value, idValue)
    if value~=nil then
        player2score = tonumber(value)
    else
        player2score = value
    end
    updateScore()
    if value==nil then
        UI.setAttribute("player2score","outline","#FF4040")
    else
        UI.setAttribute("player2score","outline","#80FF00")
    end
end
player1points=0
player2points=0
function updateScore()
    margin = math.abs((player1score or 0) - (player2score or 0))
    score1 = nil
    score2 = nil
    if margin>=300 then
        score1=10
        score2=1
    elseif margin>=220 then
        score1=9
        score2=2
    elseif margin>=140 then
        score1=8
        score2=3
    elseif margin>=60 then
        score1=7
        score2=4
    else
        score1=6
        score2=5
    end
    if player1score==nil or player2score==nil then
        UI.setValue("Player1iswinner","")
        UI.setValue("Player2iswinner","")
        UI.setValue("Player1points","-")
        UI.setValue("Player2points","-")
    else
        if player1score>player2score then
            player1points=score1
            player2points=score2
            UI.setValue("Player1iswinner","Winner!")
            UI.setValue("Player2iswinner","")
        else
            player1points=score2
            player2points=score1
            UI.setValue("Player1iswinner","")
            UI.setValue("Player2iswinner","Winner!")
        end
        UI.setValue("Player1points",player1points)
        UI.setValue("Player2points",player2points)
    end
end
RANKED = false
function onClick_casualRanked(player, _, idValue)
    if idValue=="casual" then
        RANKED = false
        UI.setAttribute("casual","fontStyle","bold")
        UI.setAttribute("casual","fontSize","18")
        UI.setAttribute("casual","color","#C0C0C0")
        UI.setAttribute("casual","outline","white")
        UI.setAttribute("casual","textColor","black")

        UI.setAttribute("ranked","fontStyle","Normal")
        UI.setAttribute("ranked","fontSize","14")
        UI.setAttribute("ranked","color","black")
        UI.setAttribute("ranked","outline","#443B00")
        UI.setAttribute("ranked","textColor","#443B00")

        UI.hide("rankedWarning")
    else
        RANKED = true
        UI.setAttribute("casual","fontStyle","Normal")
        UI.setAttribute("casual","fontSize","14")
        UI.setAttribute("casual","color","black")
        UI.setAttribute("casual","outline","#404040")
        UI.setAttribute("casual","textColor","#404040")

        UI.setAttribute("ranked","fontStyle","bold")
        UI.setAttribute("ranked","fontSize","18")
        UI.setAttribute("ranked","color","#DAA520")
        UI.setAttribute("ranked","outline","#FFD700")
        UI.setAttribute("ranked","textColor","black")

        UI.show("rankedWarning")

    end
end
TOURNAMENT_CODE = nil
function onInput_tournamentCode(player, value, idValue)
    TOURNAMENT_CODE = value
end

----#include gameReporter
----#include upgradeSpawner
--ALL_FACTIONS = {"Rebellion","Empire","Republic","Separatist"}
ALL_FACTIONS = {"Rebellion","Empire","Republic","Separatist","!Rebellion","!Empire","!Republic","!Separatist","Scum","New Republic","First Order","Resistance","UNSC","Covenant","Colonial","Cylon","!Proxy"}
faction_index = 1

function onClick_selectShipSpawnerTab(player, _, idValue)
    onClick_selectArmadaTab(player, _, idValue)
    --checkFactions
    -- print("Finding Factions")
    factions = T(SHIPS):Select(|s|s.faction):Distinct()
    for _,v in ipairs(factions) do
        if not table.contains(ALL_FACTIONS,v) then
            table.insert(ALL_FACTIONS, v)
            print("Found a new faction: "..v)
        end
    end
    updateFactionButtons()
end
function onClick_selectUpgradeSpawnerTab(player, _, idValue)
    onClick_selectArmadaTab(player, _, idValue)
    factionGroups = T(CARDS):Select(|c|c.factions):Distinct()
    for _,vg in ipairs(factionGroups) do
        for _,v in ipairs(vg) do
            if not table.contains(ALL_FACTIONS,v) then
                table.insert(ALL_FACTIONS, v)
                print("Found a new faction: "..v)
            end
        end
    end
    updateFactionButtons()
end

selected_faction = "Rebellion"
selected_category = nil
function onClick_selectFaction(player, _, idValue)
    selected_faction = UI.getAttribute(idValue,"text")
    -- idValue = idValue:gsub("_upgrade","")
    -- idValue = idValue:gsub("_ship","")
    -- print("Faction: "..idValue)
    updateFactionButtons()
    update_upgrade_card_list()
    update_ship_card_list()
end
function onClick_prevFactions(player, _, idValue)
    faction_index = math.max(1,faction_index-4)
    updateFactionButtons()
end
function onClick_nextFactions(player, _, idValue)
    faction_index = faction_index+4
    updateFactionButtons()
end
function updateFactionButtons()
    for i=1,4 do
        -- print(faction_index+i-1)
        -- print(ALL_FACTIONS[faction_index+i-1])
        UI.setAttribute("ship_faction_"..i,"text",ALL_FACTIONS[faction_index+i-1])
        UI.setAttribute("upgrade_faction_"..i,"text",ALL_FACTIONS[faction_index+i-1])

        if ALL_FACTIONS[faction_index+i-1]==nil then
            UI.setAttribute("ship_faction_"..i,"active",false)
            UI.setAttribute("upgrade_faction_"..i,"active",false)
        else
            UI.setAttribute("ship_faction_"..i,"active",true)
            UI.setAttribute("upgrade_faction_"..i,"active",true)
        end

        if ALL_FACTIONS[faction_index+i-1]==selected_faction then
            UI.setAttribute("ship_faction_"..i,"textColor","#FFD700")
            UI.setAttribute("upgrade_faction_"..i,"textColor","#FFD700")
        else
            UI.setAttribute("ship_faction_"..i,"textColor","#FFFFFF")
            UI.setAttribute("upgrade_faction_"..i,"textColor","#FFFFFF")
        end
    end
    if faction_index>1 then
        UI.show("prevFactions_ship")
        UI.show("prevFactions_upgrade")
    else
        UI.hide("prevFactions_ship")
        UI.hide("prevFactions_upgrade")
    end

    if #ALL_FACTIONS>=faction_index+4 then
        UI.show("nextFactions_ship")
        UI.show("nextFactions_upgrade")
    else
        UI.hide("nextFactions_ship")
        UI.hide("nextFactions_upgrade")
    end
end
selected_special_objectives = false
function onClick_loadCategory(player, _, idValue)
    if selected_category=="Objective" and idValue=="Objective" and selected_special_objectives==false then
        selected_special_objectives = true
    else
        selected_special_objectives = false
    end
    selected_category = idValue
    -- UI.setAttribute(idValue,"colors","#040404|#A0A0A0|white|#040404")
    -- UI.setAttribute(idValue,"color","#A0A0A0")
    for i,v in ipairs({"Objective","Commander","DefensiveRetrofit","ExperimentalRetrofit","FleetCommand","FleetSupport","IonCannons","Objectives","Ordnance","OffensiveRetrofit","Officer","SuperWeapon","SupportTeam","Title","Turbolaser","Veteran","WeaponsTeam","WeaponsTeamAndOffensiveRetrofit"}) do
        UI.setAttribute(v,"iconColor","#FFFFFF")
    end
    if idValue=="Objective" and selected_special_objectives then
        UI.setAttribute(idValue,"iconColor","rgba(0.267,0.678,0.459)")
    else
        UI.setAttribute(idValue,"iconColor","#FFD700")
    end
    update_upgrade_card_list()
end
function update_upgrade_card_list()
    if selected_category==nil then return end
    cards_of_category = CARDS_BY_CATEGORY[selected_category]
    if selected_category == "Objective" then
        local filtered_cards = {}

        for _, v in pairs(cards_of_category) do
            if (v.category=="Special") == selected_special_objectives then table.insert(filtered_cards, v) end
        end

        cards_of_category = filtered_cards
    end
    if selected_category~="Title" and selected_category~="Objective" then
        table.sort(cards_of_category, function(a, b)
            return a.name < b.name
        end)
    end
    if selected_faction ~= nil then
        -- print(selected_faction)
        local filtered_cards = {}

        for _, v in pairs(cards_of_category) do
            if v.factions==nil or table.contains(v.factions,selected_faction) then table.insert(filtered_cards, v) end
        end

        cards_of_category = filtered_cards
    end
    local last = 0
    local i = 1
    for _,def in pairs(cards_of_category) do
        if def.cost~=nil then
            UI.setAttribute("upgrade"..i, "text",def.name.." ("..def.cost..")")
            UI.setAttribute("upgrade"..i, "textColor","white")
        else
            UI.setAttribute("upgrade"..i, "text",def.name)
            UI.setAttribute("upgrade"..i, "textColor","white")
        end
        if def.category=="Assault" then
            UI.setAttribute("upgrade"..i, "textColor","rgba(0.82,0.22,0.235)")
        elseif def.category=="Defense" then
            UI.setAttribute("upgrade"..i, "textColor","rgba(0.992,0.922,0.031)")
        elseif def.category=="Navigation" then
            UI.setAttribute("upgrade"..i, "textColor","rgba(0.765,0.878,0.949)")
        elseif def.category=="Special" then
            UI.setAttribute("upgrade"..i, "textColor","rgba(0.267,0.678,0.459)")
        end
        last = i
        UI.show("upgrade"..i)
        i = i+1
    end
    for i = last+1,48 do --for i = last+1,40 do

        UI.hide("upgrade"..i)
        UI.setAttribute("upgrade"..i, "text","")
        -- if last<=20 and i>20 then
        -- end
    end
    if last<=20 then
        UI.setAttribute("upgradeGrid", "cellSize", "400 28")
    else
        UI.setAttribute("upgradeGrid", "cellSize", "200 28")
    end
end
function onClick_spawn_all_upgrades(player, _, idValue)
    for i=1,48 do --for i=1,40 do
        cardName = UI.getAttribute("upgrade"..i,"text")
        -- print(cardName)
        if cardName~="" and cardName~=nil then
            onClick_spawnCard(player, _, "upgrade"..i)
        end
    end
end
function onClick_spawnCard(player, _, idValue)
    cardname = UI.getAttribute(idValue,"text")
    def = CARDS[string.lower(cardname)] or SHIPS[string.lower(cardname)]
    size = {2.5,2,3}
    if def.maneuver~=nil or def.move~=nil then
        size = {4.6,2,8.5}
    end
    if def.defense_tokens~=nil and #def.defense_tokens==6 then
        size = {9,2,8.5}
    end
    if def~=nil then
        x_step = size[1]*1.1
        y_step = size[3]*1.1
        for j=0,math.floor(20/y_step) do
            for i=0,math.floor(48/x_step) do
                pos = vector.add({-24,1.98,11}, {i*x_step,0,j*-y_step})
                local hitList = Physics.cast({
                    origin       = pos,
                    direction    = {0,1,0},
                    type         = 3,
                    size         = size,
                    max_distance = 0,
                    debug        = false,
                })
                if #hitList == 0 then
                    spawnCard(def, {-24, 2, 11}, {i*x_step, 0, j*-y_step}, {0, 0, 0}, nil, false)
                    return
                end
            end
        end
    end
end

----#include upgradeSpawner
----#include shipSpawner

--onClick_selectFaction SEE: upgradeSpawner.ttslua
ship_or_squadrons = nil
function update_ship_card_list()
    if ship_or_squadrons~=nil then
        ships_of_faction = {}
        for k,def in pairs(SHIPS_BY_FACTION[selected_faction]) do
            -- print(def.name.." "..tostring(def.move~=nil).." "..tostring(def.maneuver~=nil).." "..def.faction)
            if (def.maneuver~=nil and ship_or_squadrons=="ships") or
               (def.move~=nil and ship_or_squadrons=="squadrons") then
                -- print(def.name)
                table.insert(ships_of_faction,def)
            end
        end
        last = 0
        for i,def in ipairs(ships_of_faction) do
            UI.setAttribute("ship"..i, "text",def.name.." ("..def.cost..")")
            UI.setAttribute("ship"..i, "textColor","white")
            last = i
            UI.show("ship"..i)
        end
        for i = last+1,48 do --for i = last+1,40 do
            UI.hide("ship"..i)
            UI.setAttribute("ship"..i, "text","")
            -- if last<=20 and i>20 then
            -- end
        end
        if last<=24 then
            UI.setAttribute("shipGrid", "cellSize", "400 26")
        else
            UI.setAttribute("shipGrid", "cellSize", "200 26")
        end
    end
end
function onClick_spawn_all_ships(player, _, idValue)
    for i=1,48 do --for i=1,40 do
        cardName = UI.getAttribute("ship"..i,"text")
        -- print(cardName)
        if cardName~="" and cardName~=nil then
            onClick_spawnCard(player, _, "ship"..i)
        end
    end
end
function onClick_selectShipSquadron(player, _, idValue)
    ship_or_squadrons = idValue:gsub("_ship","")
    -- print("Faction: "..idValue)
    for i,v in ipairs({"squadrons_ship","ships_ship"}) do
        UI.setAttribute(v,"textColor","#FFFFFF")
    end
    UI.setAttribute(idValue,"textColor","#FFD700")
    update_ship_card_list()
end

----#include shipSpawner
----#include mapSelector
MAPS = {}

MAPS["original"] = "https://i.imgur.com/0KjWlZ5.jpeg"
MAPS["classic_setup"] = "https://i.imgur.com/vyTXggp.jpg"
MAPS["classic_setup_d4"] = "https://i.imgur.com/mW0Sff7.jpg"
MAPS["classic_setup_d5"] = "https://i.imgur.com/CRIHRpv.jpg"
MAPS["classic_setup_center"] = "https://i.imgur.com/DXBXRgh.jpeg"
MAPS["classic_setup_center_d5"] = "https://i.imgur.com/uiVVSBF.jpeg"
MAPS["classic_setup_3ft_d24"] = "https://i.imgur.com/76qYPRN.jpg"
MAPS["classic_setup_3ft_d1"] = "https://i.imgur.com/DcCv5TL.jpeg"
MAPS["take_the_station"] = "https://i.imgur.com/iSATBMI.jpg"
MAPS["fleet_ambush"] = "https://i.imgur.com/pP1DERr.jpeg"
MAPS["classic"] = "https://i.imgur.com/w7gX3wI.jpg"
MAPS["hoth"] = "https://i.imgur.com/b0V8PIb.jpg"
MAPS["scarif"] = "https://i.imgur.com/fhbvvWR.jpg"
MAPS["solar_corona_left"] = "https://i.imgur.com/uYQ4vm5.jpg"
MAPS["solar_corona_right"] = "https://i.imgur.com/5H1j6D7.jpg"
MAPS["doomed_station"] = "https://i.imgur.com/fFKS59s.jpg"
MAPS["italia"] = "https://i.imgur.com/ZH3BOIY.jpg"
MAPS["task_force"] = "https://i.imgur.com/GccejV5.jpeg"
MAPS["urban"] = "https://i.imgur.com/ml1Mwgy.jpeg"
MAPS["rob_shield"] = 'https://raw.githubusercontent.com/valadian/TabletopSimulatorIncludeDir/master/TTS_armada/assets/tables/rob_shield.jpg'
MAPS["rob_frozen"] = 'https://raw.githubusercontent.com/valadian/TabletopSimulatorIncludeDir/master/TTS_armada/assets/tables/rob_frozen.jpg'
MAPS["rob_dockyard"] = 'https://raw.githubusercontent.com/valadian/TabletopSimulatorIncludeDir/master/TTS_armada/assets/tables/rob_dockyard.jpg'
function onClick_select_map(player, _, idValue)
    customUrl = MAPS[idValue]
    if customUrl~=nil then
        Tables.setCustomURL(customUrl)
    else
        print(idValue.." not recognized as custom map")
    end
end
function onClick_ToggleTableSelect(player, _, idValue)
    local active = UI.getAttribute("mapSelectorPopup","active")
    if active==nil or active=="true" then
        UI.hide("mapSelectorPopup")
    else
        UI.show("mapSelectorPopup")
    end

end

----#include mapSelector

----#include ui/fleetSpawner

CUSTOM_ASSETS = '{verifycache}https://raw.githubusercontent.com/spacenavy90/ArmadaNexus-TTS/master/SW_armada/assets/'
LEGACY_ASSETS = '{verifycache}https://raw.githubusercontent.com/spacenavy90/ArmadaLegacyTTS-IncludeDir/master/assets/'
--ASSETS_ROOT = '{verifycache}https://raw.githubusercontent.com/spacenavy90/ArmadaNexus-TTS/master/SW_armada/assets/'
ASSETS_ROOT = 'https://raw.githubusercontent.com/valadian/TabletopSimulatorIncludeDir/master/TTS_armada/assets/'

DEF_BRACE = '79d121'
DEF_CONTAIN = '68abfc'
DEF_EVADE = 'c09d88'
DEF_REDIRECT = '36f595'
DEF_SCATTER = '895e91'
DEF_SALVO = '5028b2'

ALL_DEFENSE_TOKENS = {
    BRACE = DEF_BRACE,
    CONTAIN = DEF_CONTAIN,
    EVADE = DEF_EVADE,
    REDIRECT = DEF_REDIRECT,
    SCATTER = DEF_SCATTER,
    SALVO = DEF_SALVO
}
SPEED_SOURCE = 'b75a56'
COMMAND_SOURCE = '2516df'
COM_ENG = ''
COM_CON = ''
COM_NAV = ''
COM_SQA = ''
COMMAND_TOKEN_SOURCES = {
    'cc1a75',
    'ed755e',
    'd62f13',
    'dea579'
}

function update()
    for _,card in ipairs(getAllObjects()) do
        if card.tag == 'Card' and card.getName()~=nil then
            local cmd = card.getDescription()
            local oldName = card.getVar('oldName')
            card.setVar('oldName',card.getName())
            if cmd:starts "spawn" then
                if oldName ~= card.getName() then
                    card.setName(oldName)
                end
                local count = tonumber(cmd:match "spawn%s(.*)")
                if count == nil then count = 1 end
                printToAll("Spawn ship '"..card.getName().."'",{0,1,1})
                spawnShip(card.getName(),card.getPosition(),count,card.getRotation()[2])
                card.setDescription("")
                card.clearButtons()
                --card.lock()
            end
        end
    end
end
Ship = {
    collider = "",
    convex = true,
    type = 1,
    material = 3,
    maneuver = {},
    defense_tokens = {},
    shields = {1,1,1,1,1,1},
    cost = 0,
    name = "",
    front = "",
    back = "",
    aliases = {},
    faction = ""
}
function Ship:new (o,...)
    o = o or {}
    o = table.copy(o)
    if ... ~= nil then
        for i,tab in ipairs({...}) do
            for k, v in pairs(tab) do
                o[k] = v
            end
        end
    end
    setmetatable(o, Ship)
    Ship.__index = Ship
    Cache(SHIPS,o)
    return o
end
SmallShip = {
    collider = ASSETS_ROOT..'misc/bases/small.obj'
}
MediumShip = {
    collider = ASSETS_ROOT..'misc/bases/medium.obj'
}
LargeShip = {
    collider = ASSETS_ROOT..'misc/bases/large.obj'
}
HugeShip = {
    collider = ASSETS_ROOT..'misc/bases/huge.obj'
}
ShortHugeShip = { 
    collider = CUSTOM_ASSETS..'misc/bases/shorthuge_collider.obj'
} --https://pastebin.com/raw/EnRBX4Lb
WideHugeShip = { 
    collider = CUSTOM_ASSETS..'misc/bases/widehuge_collider.obj'
}
MegaWideHugeShip = { 
    collider = CUSTOM_ASSETS..'misc/bases/megawidehuge_collider.obj'
}

Squadron = {
    collider = ASSETS_ROOT..'misc/bases/squad.obj', --"http://paste.ee/r/nAMCQ",
    convex = false,
    type = 1,
    material = 1,
    health = 0,
    move = 0,
    defense_tokens = {},
    cost = 0,
    name = "",
    front = "",
    back = "",
    aliases = {},
    faction = ""
}
function Squadron:new (o, ...)
    o = o or {}
    o = table.copy(o)
    if ... ~= nil then
        -- printToAll("Found args: "..tostring(#{...}),{0,1,1})
        for i,tab in ipairs({...}) do
            for k, v in pairs(tab) do
                -- printToAll("Copying over: "..k)
                o[k] = v
            end
        end
    end
    setmetatable(o, Squadron)
    Squadron.__index = Squadron
    -- if o.name == nil then
    --     for k, v in pairs(o) do
    --         printToAll(k..":"..tostring(v),{1,0,0})
    --     end
    -- end
    -- if o.cost == nil then
    --     printToAll(o.name.." has no cost",{1,0,0})
    -- end
    Cache(SHIPS,o)
    -- if key~=key_noclass then
    --     printToAll(key.." ~= "..key_noclass,{1,1,0})
    -- end
    return o
end
SHIPS_BY_FACTION = {}
CARDS_BY_CATEGORY = {}
function API_CacheShip(o)
    printToAll("Sideloading Ship: ["..o.name.." ("..o.cost..")]",{.5, 1,.5})
    Cache(SHIPS,o)
end
function API_CacheCard(o)
    -- if o.cost == nil then
    --     printToAll("Sideloading Card: ["..o.name.."]",{.5, 1,.5})
    -- else
        printToAll("Sideloading Card: ["..o.name.." ("..tostring(o.cost)..")]",{.5, 1,.5})
    -- end
    Cache(CARDS,o)
end
function API_PurgeCard(o)
    -- if o.cost == nil then
    --     printToAll("Manually Purging: ["..o.name.."]",{1, .5,.5})
    -- else
        printToAll("Manually Purging: ["..o.name.." ("..tostring(o.cost)..")]",{1, .5,.5})
    -- end
    -- local i = o.name
    -- if o.cost~=nil then
        local i = o.name.." ("..o.cost..")"
    -- end
    for category, arr in pairs(CARDS_BY_CATEGORY) do
        if arr[i]~=nil then
        -- for i,o_cached in ipairs(arr) do
        --     if o_cached.name == o.name and o_cached.cost == o.cost then
            printToAll("Purging existing "..category.." Card entry: ["..o.name.." ("..o.cost..")]!", {1,0,0})
            -- PurgeNGrams(arr[i])
            arr[i] = nil
            return
        --     end
        -- end
        end
    end
    for faction, arr in pairs(SHIPS_BY_FACTION) do
        if arr[i]~=nil then
        -- for i,o_cached in ipairs(arr) do
        --     if o_cached.name == o.name and o_cached.cost == o.cost then
            printToAll("Purging existing "..faction.." Ship entry: ["..o.name.." ("..o.cost..")]!", {1,0,0})
            -- PurgeNGrams(arr[i])
            arr[i] = nil
            return
                --TODO: SHIPS/CARDS still contain old ones? Aliases! Etc.
        --     end
        -- end
        end
    end
end
function API_UpdateCard(update)
    -- if update.cost == nil then
    --     printToAll("Updating Card: ["..update.name.."]",{.5,.5,1})
    -- else
        printToAll("Updating Card: ["..update.name.." ("..tostring(update.cost)..")]",{.5,.5,1})
    -- end
    -- local i = update.name
    -- if update.cost~=nil then
        local i = update.name.." ("..update.cost..")"
    -- end
    for category, arr in pairs(CARDS_BY_CATEGORY) do
        if arr[i]~=nil then
        -- for i,o_cached in ipairs(arr) do
        --     if o_cached.name == update.name and o_cached.cost == update.cost then
            for key, new_value in pairs(update.o) do
                printToAll("Updating "..key.." for "..update.name,{0.5,0.5,0.5})
                arr[i][key] = new_value
            end
            -- if update.cost ~= update.o.cost then --Change Cost?
            --     PurgeNGrams(arr[i])
            -- end
            Cache(CARDS,arr[i])
            return
        --     end
        -- end
        end
    end
    for faction, arr in pairs(SHIPS_BY_FACTION) do
        if arr[i]~=nil then
        -- for i,o_cached in ipairs(arr) do
        --     if o_cached.name == update.name and o_cached.cost == update.cost then
            for key, new_value in pairs(update.o) do
                printToAll("Updating "..key.." for "..update.name,{0.5,0.5,0.5})
                arr[i][key] = new_value
            end
            -- if update.cost ~= update.o.cost then --Change Cost?
            --     PurgeNGrams(arr[i])
            -- end
            Cache(SHIPS,arr[i])
            return
        --     end
        -- end
        end
    end
end
function API_GetDefinition(o)
    for category, arr in pairs(CARDS_BY_CATEGORY) do
        -- local o_cached = arr[o.name]
        -- if o.cost~=nil then
            local o_cached = arr[o.name.." ("..o.cost..")"]
        -- end
        if o_cached~=nil then
        -- for i,o_cached in ipairs(arr) do
        --     if o_cached.name == o.name and o_cached.cost == o.cost then
                return o_cached
        --     end
        -- end
        end
    end
    for faction, arr in pairs(SHIPS_BY_FACTION) do
        -- local o_cached = arr[o.name]
        -- if o.cost~=nil then
            local o_cached = arr[o.name.." ("..o.cost..")"]
        -- end
        if o_cached~=nil then
        -- for i,o_cached in ipairs(arr) do
        --     if o_cached.name == o.name and o_cached.cost == o.cost then
            return o_cached
            -- end
        -- end
        end
    end
    printToAll("No definition found of name: '"..o.name.."' with cost: "..tostring(o.cost), {1,0,0})
    return nil
end
function PurgeNGrams(o)
    if o~=nil then
        for key,ngram in pairs(NGRAMS) do
            for i,obj in ipairs(ngram) do
                if obj==o then
                    NGRAMS[key][i] = nil
                end
            end
        end
    end
end
function UpdateListByNameAndCost(arr,o)
    local i = o.name
    if o.cost~=nil then
        i = o.name.." ("..o.cost..")"
    end
    if arr[i]~=nil then
    -- for i,o_cached in ipairs(arr) do
    --     if o_cached.name == o.name and o_cached.cost == o.cost then
        printToAll("Overwriting existing entry: ["..o.name.." ("..o.cost..")]!", {1,0,0})
        PurgeNGrams(arr[i])
        arr[i] = o
    --     end
    -- end
    end
    arr[i]=o
    -- table.insert(arr,o)
end
function Cache(DEFS,o)
    if o.type~=nil and o.type~=1 then --Is a card? Models have type 1
        if CARDS_BY_CATEGORY[o.type]==nil then
            CARDS_BY_CATEGORY[o.type] = {}
        end
        UpdateListByNameAndCost(CARDS_BY_CATEGORY[o.type],o)
        --table.insert(CARDS_BY_CATEGORY[o.type],o)
    end
    if o.faction~=nil and (o.move~=nil or o.maneuver~=nil) then --Is a ship or squadron?
        if SHIPS_BY_FACTION[o.faction]==nil then
            SHIPS_BY_FACTION[o.faction] = {}
        end
        UpdateListByNameAndCost(SHIPS_BY_FACTION[o.faction],o)
        --table.insert(SHIPS_BY_FACTION[o.faction],o)
    end
    -- FUZZY[string.lower(o.name)] = o
    if o.cost~=nil then
        DEFS[string.lower(o.name.." ("..o.cost..")")] = o
        CacheNgrams(o.name.." ("..o.cost..")")
        DEFS[string.lower(o.name.." "..o.cost)] = o
        CacheNgrams(o.name.." "..o.cost)
    else
        CacheNgrams(o.name)
    end
    DEFS[string.lower(o.name)] = o
    -- CacheNgrams(o.name)
    for _,alias in ipairs(o.aliases) do
        if o.cost~=nil then
            DEFS[string.lower(alias.." ("..o.cost..")")] = o
            CacheNgrams(alias.." ("..o.cost..")")
            DEFS[string.lower(alias.." "..o.cost)] = o
            CacheNgrams(alias.." "..o.cost)
        else
            CacheNgrams(alias)
        end
        DEFS[string.lower(alias)] = o
        -- CacheNgrams(alias)
    end
end
NGRAMS = {}
function CacheNgrams(name)
    name = string.lower(name)
    n = #name
    s = " "..name.." "
    -- if name=="acclamator ii" then
    --     print("Caching Ngrams for "..name)
    -- end
    for i = 1,n do
        sub = string.sub(s,i,i+2)
        -- if name=="acclamator ii" then
        --     print("Adding: '"..name.."' for: '"..sub.."'")
        -- end
        if NGRAMS[sub]==nil then
            NGRAMS[sub]={name}
        else
            table.insert(NGRAMS[sub],name)
        end
    end
end
Card = {
    cost = 0,
    name = "",
    type = "",
    front = "",
    back = "",
    aliases = {},
    iscard = true, -- to replace checking for "type"
    faction = nil
}
function Card:new (o, ...)
    o = o or {}
    o = table.copy(o)
    if ... ~= nil then
        -- printToAll("Found args: "..tostring(#{...}),{0,1,1})
        for i,tab in ipairs({...}) do
            for k, v in pairs(tab) do
                -- printToAll("Copying over: "..k)
                o[k] = v
            end
        end
    end
    setmetatable(o, Card)
    Card.__index = Card
    Cache(CARDS,o)
    return o
end
SHIPS = {}
CARDS = {}
function onObjectSpawn(object)
    --Create a Button on the card for leaving a container
    if object.tag ~= "Figurine" and object.getName()~=nil and (SHIPS[string.lower(object.getName())] != nil or string.starts(object.getDescription(),"Custom")) and not isDatacard(object) then
        createSpawnButtons(object)
    end

    if CARDS[string.lower(object.getName())]~=nil and CARDS[string.lower(object.getName())].type == "Objective" then
        -- print("Found objective: "..object.getName())
        category = CARDS[string.lower(object.getName())].category
        color = {0.82,0.22,0.235} --Assault
        if category == "Defense" then
            color = {0.992,0.922,0.031}
        elseif category == "Navigation" then
            color = {0.765,0.878,0.949}
        elseif category == "Special" then
            color = {0.267,0.678,0.459}
        end
        object.createButton({
            ['click_function'] = "Action_select_objective",
            ['function_owner'] = self,
            ['label'] = "Choose",
            ['position'] = {0,0.25,1.5},
            ['rotation'] =  {0,0,0},
            ['width'] = 800,
            ['height'] = 240,
            ['font_size'] = 180,
            ['color'] = color,
            ['font_color']={0,0,0}})
    end
end
-- #include MapManager
function Action_select_objective(card)
    def = CARDS[string.lower(card.getName())]
    onClick_select_victoryToken(nil, nil, "Victory_0")
    if def~=nil then
        if def.victory~=nil then
            onClick_select_victoryToken(nil, nil, "Victory_"..tostring(def.victory))
        elseif table.contains({"Most Wanted","Opening Salvo","Intel Sweep"},def.name) then
            onClick_select_victoryToken(nil, nil, "Victory_"..def.name:gsub(" ",""))
        end
    end
    card.setPositionSmooth({-40.66,0.97,-0.09}, false, false)
    card.clearButtons()
    Wait.time(||onClick_refreshObjective(),2,0)
    -- TODO: Test map feature!
    -- if MAPS["Objective: "..card.getName()]~=nil then
    --     spawnBlankCanvas()
    --     spawnGuides("Objective: "..card.getName())
    -- else
    --     resetCanvas()
    -- end
end
-- function onObjectLeaveContainer(Container, object)
--     --Create a Button on the card for leaving a container
--     if SHIPS[object.getName()] != nil or string.starts(object.getDescription(),"Custom") then
--         createSpawnButtons(object)
--     end
-- end
function createSpawnButtons(object)
    object.clearButtons()
    scale = {1,1,1}
    if string.match(object.getName(),"Star Dread") then
        scale = {0.5,0,1}
    end
    object.createButton({label = "Spawn: "..object.getName(), click_function = 'Action_Spawn', rotation = {0, 0, 0},
    position = {0, 0.3, 2}, scale = scale, width = (40 * string.len("Spawn: "..object.getName())), height = 100, font_size = 75, function_owner = self, color={0,1,0}, font_color={0,0,0}})
    object.createButton({label = "Done", click_function = 'Action_DoneSpawn', rotation = {0, 0, 0},
    position = {0, 0.3, 2.8}, scale = scale, width = 320, height = 100, font_size = 75, function_owner = self, color={1,0,0}, font_color={1,1,1}})
    -- local data = SHIPS[object.getName()]
    -- data[12] = object.getGUID()
    -- data[13] = {}
    -- object.setTable('Details', data)
    if string.starts(object.getDescription(),"Custom") then
        printToAll("Loading definition for: "..(object.getName()) , {0,1,1})
        object.createButton({label = "Reload Custom Definition", click_function = 'createSpawnButtons', rotation = {0, 0, 0},
        position = {0, 0.3, -2.4}, width = 900, height = 100, font_size = 75, function_owner = self, color={0,1,1}, font_color={0,0,0}})
        -- printToAll("/begin desc",{1,1,1})
        -- printToAll(object.getDescription(),{1,1,1})
        -- printToAll("/end desc",{1,1,1})
        -- Custom|Ship|Large|mesh|diffuse|ruler|II|I,II|-,I,II
        local model_data = string.split(object.getDescription(),'\n',nil,false)
        local ship_data = {}
        -- printToAll(model_data[2],{1,1,1})
        -- printToAll(string.starts(model_data[2],"Ship"),{1,1,1})
        -- printToAll(model_data[3],{1,1,1})
        -- printToAll(string.starts(model_data[3],"Small"),{1,1,1})
        if string.strip(model_data[2])=="Ship" then
            local shields = {1,1,1,1}
            local defense_tokens = {}
            -- 7 will be shields (F,L,R,B)
            -- local shields = list(map(int,string:split(model_data[7],",",nil,false)))
            -- local defense_tokens = string:split(model_data[8],",",nil,false)
            -- 8 will be defense
            local maneuver = {}
            -- lolnope loadstring("maneuver = "..model_data[7])
            if table.contains({"I","II","-"},model_data[7]) then
                table.insert(maneuver,model_data[7]:strip():split(",",nil,false))
                if #model_data>7 then
                    table.insert(maneuver,model_data[8]:strip():split(",",nil,false))
                end
                if #model_data>8 then
                    table.insert(maneuver,model_data[9]:strip():split(",",nil,false))
                end
                if #model_data>9 then
                    table.insert(maneuver,model_data[10]:strip():split(",",nil,false))
                end
            else

                    -- 7 will be shields (F,L,R,B)
                shields = T(model_data[7]:strip():split(",",nil,false)):Select(|s| tonumber(s))
                defense_tokens = T(model_data[8]:strip():split(",",nil,false)):Select(|s| ALL_DEFENSE_TOKENS[s])
                table.insert(maneuver,model_data[9]:strip():split(",",nil,false))
                if #model_data>9 then
                    table.insert(maneuver,model_data[10]:strip():split(",",nil,false))
                end
                if #model_data>10 then
                    table.insert(maneuver,model_data[11]:strip():split(",",nil,false))
                end
                if #model_data>11 then
                    table.insert(maneuver,model_data[12]:strip():split(",",nil,false))
                end
                --TODO: Implement shield/defense tokens
            end
            ship_data = {
                name = object.getName(),
                cost = string.match(object.getName(),"[%s ]+%([%s ]*(%d+)[%s ]*%)$"),
                mesh = string.strip(model_data[4]),
                diffuse = string.strip(model_data[5]),
                ruler = string.strip(model_data[6]),
                maneuver = maneuver,
                defense_tokens = defense_tokens,
                shields = shields,
                convex = true,
                type = 1,
                material = 3,
                command = 1
            }
            if string.strip(model_data[3])=="Small" then
                ship_data.collider = SmallShip.collider
            elseif string.strip(model_data[3])=="Medium" then
                ship_data.collider = MediumShip.collider
            elseif string.strip(model_data[3])=="Large" then
                ship_data.collider = LargeShip.collider
            end
        elseif string.strip(model_data[2])=="Squadron" then
            -- Custom|Squadron|mesh|diffuse|health|move|defense_tokens
            defense_tokens = {}
            if #model_data>6 then
                defense_tokens = T(model_data[7]:strip():split(",",nil,false)):Select(|s| ALL_DEFENSE_TOKENS[s])
            end
            ship_data = {
                name = object.getName(),
                cost = string.match(object.getName(),"[%s ]+%([%s ]*(%d+)[%s ]*%)$"),
                mesh = string.strip(model_data[3]),
                diffuse = string.strip(model_data[4]),
                health =  string.strip(model_data[5]),
                move = string.strip(model_data[6]),
                collider = ASSETS_ROOT..'misc/bases/squad.obj', -- "http://paste.ee/r/ZKM7E", -- "http://paste.ee/r/nAMCQ",
                convex = false,
                type = 1,
                material = 1,
                defense_tokens = defense_tokens}
        end
        object.setTable('Custom',ship_data)
    end
end
function Action_Spawn(card)
    if card.getTable('Custom') != nil then
        printToAll("Spawning Custom Ship",{0,1,1})
        spawnDefinition(card.getTable('Custom'),card.getName(),card.getPosition(),1,card.getRotation()[2], card)
    else
        spawnShip(card.getName(),card.getPosition(),1,card.getRotation()[2],card)
    end
end
function Action_DoneSpawn(card)
    card.clearButtons()
end
function onload()
    self.interactable = false

--GCW armada ships
--TODO: fix diffuse textures with better quality base scans
----#include defs/rebel/ships
REBEL_SHIP = {
    back =      ASSETS_ROOT.."ships/rebel/card_back.jpg",
    faction = "Rebellion"
}
Ship:new(SmallShip,REBEL_SHIP,{
	name = "GR-75 Medium Transports",
    front =     "https://images.swarmada.wiki/images/gr75-medium-transports.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/gr75/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/gr75/transport_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/gr75/ruler.obj",
    maneuver = {{"II"},{"I","II"},{"-","I","II"}},
    defense_tokens = {DEF_SCATTER, DEF_EVADE},
    shields = {1,1,1,1},
    cost = 18,
    aliases = {},
    command = 1
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "GR-75 Combat Retrofits",
    front =     "https://images.swarmada.wiki/images/gr75-combat-retrofits.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/gr75/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/gr75/combat_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/gr75/ruler.obj",
    maneuver = {{"II"},{"I","II"},{"-","I","II"}},
    defense_tokens = {DEF_SCATTER, DEF_EVADE},
    shields = {1,1,1,1},
    cost = 24,
    aliases = {},
    command = 1
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "CR90 Corvette A",
    front =     "https://images.swarmada.wiki/images/cr90-corvette-a.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/cr90/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/cr90/A_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/cr90/ruler.obj",
    maneuver = {{"II"},{"I","II"},{"-","I","II"},{"-","I","I","II"}},
    defense_tokens = {DEF_EVADE, DEF_EVADE, DEF_REDIRECT},
    shields = {2,2,2,1},
    cost = 44,
    aliases = {"CR90 A"},
    command = 1
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "CR90 Corvette B",
    front =     "https://images.swarmada.wiki/images/cr90-corvette-b.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/cr90/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/cr90/B_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/cr90/ruler.obj",
    maneuver = {{"II"},{"I","II"},{"-","I","II"},{"-","I","I","II"}},
    defense_tokens = {DEF_EVADE, DEF_EVADE, DEF_REDIRECT},
    shields = {2,2,2,1},
    cost = 39,
    aliases = {"CR90 B"},
    command = 1
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "Nebulon-B Support Refit",
    front =     "https://images.swarmada.wiki/images/nebulon-b-support-refit.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/nebulon/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/nebulon/support_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/nebulon/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","II"}},
    defense_tokens = {DEF_EVADE, DEF_BRACE, DEF_BRACE},
    shields = {3,1,1,2},
    cost = 51,
    aliases = {},
    command = 2
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "Nebulon-B Escort Frigate",
    front =     "https://images.swarmada.wiki/images/nebulon-b-escort-frigate.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/nebulon/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/nebulon/escort_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/nebulon/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","II"}},
    defense_tokens = {DEF_EVADE, DEF_BRACE, DEF_BRACE},
    shields = {3,1,1,2},
    cost = 57,
    aliases = {},
    command = 2
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "MC30c Scout Frigate",
    front =     "https://images.swarmada.wiki/images/mc30c-scout-frigate.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc30/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc30/scout_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc30/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","II"},{"-","I","I","-"}},
    defense_tokens = {DEF_EVADE, DEF_EVADE, DEF_REDIRECT, DEF_REDIRECT},
    shields = {3,3,3,2},
    cost = 69,
    aliases = {},
    command = 2
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "MC30c Torpedo Frigate",
    front =     "https://images.swarmada.wiki/images/mc30c-torpedo-frigate.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc30/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc30/torpedo_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc30/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","II"},{"-","I","I","-"}},
    defense_tokens = {DEF_EVADE, DEF_EVADE, DEF_REDIRECT, DEF_REDIRECT},
    shields = {3,3,3,2},
    cost = 63,
    aliases = {},
    command = 2
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "Modified Pelta-class Command Ship",
    front =     "https://images.swarmada.wiki/images/modified-pelta-class-command-ship.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/pelta/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/pelta/command_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/pelta/ruler.obj",
    maneuver = {{"II"},{"I","I"}},
    defense_tokens = {DEF_EVADE, DEF_BRACE, DEF_REDIRECT},
    shields = {3,2,2,1},
    cost = 60,
    aliases = {"Modified Pelta Command Ship", "Pelta Command Ship"},
    command = 2
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "Modified Pelta-class Assault Ship",
    front =     "https://images.swarmada.wiki/images/modified-pelta-class-assault-ship.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/pelta/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/pelta/assault_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/pelta/ruler.obj",
    maneuver = {{"II"},{"I","I"}},
    defense_tokens = {DEF_EVADE, DEF_BRACE, DEF_REDIRECT},
    shields = {3,2,2,1},
    cost = 56,
    aliases = {"Modified Pelta Assault Ship", "Pelta Assault Ship"},
    command = 2
})

Ship:new(SmallShip,REBEL_SHIP,{
	name = "Hammerhead Scout Corvette",
    front =     "https://images.swarmada.wiki/images/hammerhead-scout-corvette.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/hammerhead/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/hammerhead/scout_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/hammerhead/ruler.obj",
    maneuver = {{"II"},{"II","I"},{"I","I","-"}},
    defense_tokens = {DEF_EVADE, DEF_REDIRECT, DEF_CONTAIN},
    shields = {2,1,1,1},
    cost = 41,
    aliases = {},
    command = 1
})
Ship:new(SmallShip,REBEL_SHIP,{
	name = "Hammerhead Torpedo Corvette",
    front =     "https://images.swarmada.wiki/images/hammerhead-torpedo-corvette.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/hammerhead/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/hammerhead/torpedo_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/hammerhead/ruler.obj",
    maneuver = {{"II"},{"II","I"},{"I","I","-"}},
    defense_tokens = {DEF_EVADE, DEF_REDIRECT, DEF_CONTAIN},
    shields = {2,1,1,1},
    cost = 36,
    aliases = {},
    command = 1
})

Ship:new(MediumShip,REBEL_SHIP,{
	name = "Assault Frigate Mark II A",
    front =     "https://images.swarmada.wiki/images/assault-frigate-mark-ii-a.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/afm2/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/afm2/A_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/afm2/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_EVADE, DEF_BRACE, DEF_REDIRECT},
    shields = {4,3,3,2},
    cost = 77,
    aliases = {"Assault Frigate Mk.II A","Assault Frigate MkII A","Assault Frigate Mk2 A"},
    command = 3
})
Ship:new(MediumShip,REBEL_SHIP,{
	name = "Assault Frigate Mark II B",
    front =     "https://images.swarmada.wiki/images/assault-frigate-mark-ii-b.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/afm2/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/afm2/B_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/afm2/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_EVADE, DEF_BRACE, DEF_REDIRECT},
    shields = {4,3,3,2},
    cost = 72,
    aliases = {"Assault Frigate Mk.II B","Assault Frigate MkII B","Assault Frigate Mk2 B"},
    command = 3
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "MC80 Command Cruiser",
    front =     "https://images.swarmada.wiki/images/mc80h-command-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc80/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc80/command_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc80/ruler.obj",
    maneuver = {{"I"},{"I","I"}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT, DEF_CONTAIN},
    shields = {4,4,4,3},
    cost = 102,
    command = 3
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "MC80 Assault Cruiser",
    front =     "https://images.swarmada.wiki/images/mc80h-assault-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc80/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc80/assault_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc80/ruler.obj",
    maneuver = {{"I"},{"I","I"}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT, DEF_CONTAIN},
    shields = {4,4,4,3},
    cost = 110,
    aliases = {},
    command = 3
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "MC80 Star Cruiser",
    front =     "https://images.swarmada.wiki/images/mc80l-star-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc80l/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc80l/star_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc80l/ruler.obj",
    maneuver = {{"I"},{"I","-"},{"I","-","I"}},
    defense_tokens = {DEF_BRACE, DEF_BRACE, DEF_REDIRECT},
    shields = {5,2,2,2},
    cost = 96,
    aliases = {},
    command = 3
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "MC80 Battle Cruiser",
    front =     "https://images.swarmada.wiki/images/mc80l-battle-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc80l/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc80l/battle_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc80l/ruler.obj",
    maneuver = {{"I"},{"I","-"},{"I","-","I"}},
    defense_tokens = {DEF_BRACE, DEF_BRACE, DEF_REDIRECT},
    shields = {5,2,2,2},
    cost = 103,
    aliases = {},
    command = 3
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "MC75 Ordnance Cruiser",
    front =     "https://images.swarmada.wiki/images/mc75-ordnance-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc75/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc75/ordnance_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc75/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_CONTAIN, DEF_CONTAIN},
    shields = {4,3,3,3},
    cost = 95,
    aliases = {},
    command = 3
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "MC75 Armored Cruiser",
    front =     "https://images.swarmada.wiki/images/mc75-armored-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc75/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc75/armored_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc75/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_CONTAIN, DEF_CONTAIN},
    shields = {4,3,3,3},
    cost = 99,
    aliases = {},
    command = 3
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "Starhawk-class Battleship Mark I",
    front =     "https://images.swarmada.wiki/images/starhawk-class-battleship-mark-i.webp",
    mesh =      CUSTOM_ASSETS.."ships/rebel/starhawk_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/rebel/starhawk_update/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/starhawk/ruler.obj",
    maneuver = {{"I"},{"I","I"}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_CONTAIN, DEF_SALVO},
    shields = {6,4,4,2},
    cost = 140,
    aliases = {"Starhawk Battleship Mark I", "Starhawk-class Battleship Mk.I", "Starhawk-class Battleship MkI", "Starhawk-class Mk.I", "Starhawk-class MkI"},
    command = 4
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "Starhawk-class Battleship Mark II",
    front =     "https://images.swarmada.wiki/images/starhawk-class-battleship-mark-ii.webp",
    mesh =      CUSTOM_ASSETS.."ships/rebel/starhawk_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/rebel/starhawk_update/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/starhawk/ruler.obj",
    maneuver = {{"I"},{"I","I"}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_CONTAIN, DEF_SALVO},
    shields = {6,4,4,2},
    cost = 150,
    aliases = {"Starhawk Battleship Mark II", "Starhawk-class Battleship Mk.II", "Starhawk-class Battleship MkII", "Starhawk-class Mk.II", "Starhawk-class MkII"},
    command = 4
})
Ship:new(LargeShip,REBEL_SHIP,{
	name = "Providence-class Carrier (REB)",
    front =     "https://images.swarmada.wiki/images/providence-class-carrier-rebel.webp",
    -- back =      ASSETS_ROOT.."ships/rebel/providence/carrier_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/providence/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/providence/carrier_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/providence/ruler.obj",
    maneuver = {{"I"},{"I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO,DEF_EVADE},
    shields = {5,3,3,2},
    cost = 95,
	aliases = {"Providence-class Carrier {REB}","Providence Carrier", "Providence-class Carrier (reb)","Providence Carrier (reb)"},
    command = 3
})

----#include defs/rebel/ships
----#include defs/empire/ships
EMPIRE_SHIP = {
    back = ASSETS_ROOT.."ships/empire/card_back.jpg",
    faction = "Empire"
}
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Gozanti-class Cruisers",
    front =     "https://images.swarmada.wiki/images/gozanti-class-cruisers.webp",
    mesh =      ASSETS_ROOT.."ships/empire/gozanti/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/gozanti/cruiser_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/gozanti/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"I","I","-"}},
    defense_tokens = {DEF_SCATTER, DEF_EVADE},
    shields = {1,1,1,1},
    cost = 23,
    aliases = {"Gozanti Cruisers"},
    command = 1
})
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Gozanti-class Assault Carriers",
    front =     "https://images.swarmada.wiki/images/gozanti-class-assault-carriers.webp",
    mesh =      ASSETS_ROOT.."ships/empire/gozanti/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/gozanti/assault_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/gozanti/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"I","I","-"}},
    defense_tokens = {DEF_SCATTER, DEF_EVADE},
    shields = {1,1,1,1},
    cost = 26,
    aliases = {"Gozanti Assault Carriers"},
    command = 1
})
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Raider I-class Corvette",
    front =     "https://images.swarmada.wiki/images/raider-i-class-corvette.webp",
    mesh =      ASSETS_ROOT.."ships/empire/raider/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/raider/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/raider/ruler.obj",
    maneuver = {{"II"},{"II","II"},{"-","I","I"},{"-","I","I","I"}},
    defense_tokens = {DEF_EVADE,DEF_EVADE,DEF_BRACE},
    shields = {2,2,2,2},
    cost = 44,
    aliases = {"Raider I","Raider I Corvette"},
    command = 1
})
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Raider II-class Corvette",
    front =     "https://images.swarmada.wiki/images/raider-ii-class-corvette.webp",
    mesh =      ASSETS_ROOT.."ships/empire/raider/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/raider/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/raider/ruler.obj",
    maneuver = {{"II"},{"II","II"},{"-","I","I"},{"-","I","I","I"}},
    defense_tokens = {DEF_EVADE,DEF_EVADE,DEF_BRACE},
    shields = {2,2,2,2},
    cost = 48,
    aliases = {"Raider II","Raider II Corvette"},
    command = 1
})
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Gladiator I-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/gladiator-i-class-star-destroyer.webp",
    mesh =      ASSETS_ROOT.."ships/empire/gladiator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/gladiator/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/gladiator/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT},
    shields = {3,2,2,1},
    cost = 56,
    aliases = {"Gladiator I","Gladiator I Star Destroyer"},
    command = 2
})
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Gladiator II-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/gladiator-ii-class-star-destroyer.webp",
    mesh =      ASSETS_ROOT.."ships/empire/gladiator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/gladiator/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/gladiator/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT},
    shields = {3,2,2,1},
    cost = 62,
    aliases = {"Gladiator II","Gladiator II Star Destroyer"},
    command = 2
})
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Arquitens-class Light Cruiser",
    front =     "https://images.swarmada.wiki/images/arquitens-class-light-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/empire/arquitens/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/arquitens/light_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/arquitens/ruler.obj",
    maneuver = {{"II"},{"-","II"},{"-","-","II"}},
    defense_tokens = {DEF_EVADE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN},
    shields = {2,2,2,2},
    cost = 52,
    aliases = {"Arquitens Light Cruiser"},
    command = 2
})
Ship:new(SmallShip,EMPIRE_SHIP,{
	name = "Arquitens-class Command Cruiser",
    front =     "https://images.swarmada.wiki/images/arquitens-class-command-cruiser.webp",
    mesh =      ASSETS_ROOT.."ships/empire/arquitens/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/arquitens/command_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/arquitens/ruler.obj",
    maneuver = {{"II"},{"-","II"},{"-","-","II"}},
    defense_tokens = {DEF_EVADE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN},
    shields = {2,2,2,2},
    cost = 55,
    aliases = {"Arquitens Command Cruiser"},
    command = 2
    --maneuver = "II|-,II|-,-,II"
})
Ship:new(MediumShip,EMPIRE_SHIP,{
	name = "Victory I-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/victory-i-class-star-destroyer.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/victory_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/victory_update/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/victory/ruler.obj",
    maneuver = {{"I"},{"-","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT},
    shields = {3,3,3,1},
    cost = 73,
    aliases = {"Victory I Star Destroyer","Victory I", "VSD I", "VSD 1"},
    command = 3
})
Ship:new(MediumShip,EMPIRE_SHIP,{
	name = "Victory II-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/victory-ii-class-star-destroyer.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/victory_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/victory_update/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/victory/ruler.obj",
    maneuver = {{"I"},{"-","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT},
    shields = {3,3,3,1},
    cost = 80,
    aliases = {"Victory II Star Destroyer","Victory II", "VSD II", "VSD 2"},
    command = 3
})
Ship:new(MediumShip,EMPIRE_SHIP,{
	name = "Interdictor Suppression Refit",
    front =     "https://images.swarmada.wiki/images/interdictor-suppression-refit.webp",
    mesh =      ASSETS_ROOT.."ships/empire/interdictor/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/interdictor/suppression_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/interdictor/ruler.obj",
    maneuver = {{"I"},{"I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
    shields = {3,2,2,2},
    cost = 90,
    aliases = {"Interdictor-class Suppression Refit"},
    command = 2
})
Ship:new(MediumShip,EMPIRE_SHIP,{
	name = "Interdictor Combat Refit",
    front =     "https://images.swarmada.wiki/images/interdictor-combat-refit.webp",
    mesh =      ASSETS_ROOT.."ships/empire/interdictor/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/interdictor/combat_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/interdictor/ruler.obj",
    maneuver = {{"I"},{"I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
    shields = {3,2,2,2},
    cost = 93,
    aliases = {"Interdictor-class Combat Refit"},
    command = 2
})
Ship:new(MediumShip,EMPIRE_SHIP,{
	name = "Quasar Fire I-class Cruiser-Carrier",
    front =     "https://images.swarmada.wiki/images/quasar-fire-i-class-cruiser-carrier.webp",
    mesh =      ASSETS_ROOT.."ships/empire/quasar/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/quasar/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/quasar/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT},
    shields = {2,2,2,1},
    cost = 54,
    aliases = {"Quasar Fire I Cruiser-Carrier","Quasar Fire I", "Quasar I"},
    command = 2
})
Ship:new(MediumShip,EMPIRE_SHIP,{
	name = "Quasar Fire II-class Cruiser-Carrier",
    front =     "https://images.swarmada.wiki/images/quasar-fire-ii-class-cruiser-carrier.webp",
    mesh =      ASSETS_ROOT.."ships/empire/quasar/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/quasar/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/quasar/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT},
    shields = {2,2,2,1},
    cost = 61,
    aliases = {"Quasar Fire II Cruiser-Carrier","Quasar Fire II", "Quasar II"},
    command = 2
})

Ship:new(LargeShip,EMPIRE_SHIP,{
	name = "Imperial I-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/imperial-i-class-star-destroyer.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/imperial_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/imperial_update/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/imperial/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN},
    shields = {4,3,3,2},
    cost = 110,
    aliases = {"Imperial I Star Destroyer","Imperial I", "ISD I", "ISD 1"},
    command = 3
})
Ship:new(LargeShip,EMPIRE_SHIP,{
	name = "Imperial Star Destroyer Kuat Refit",
    front =     "https://images.swarmada.wiki/images/imperial-star-destroyer-kuat-refit.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/imperial_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/imperial_update/kuat_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/imperial/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN},
    shields = {4,3,3,2},
    cost = 112,
    aliases = {"Imperial Kuat Refit","Kuat Refit", "ISD Kuat Refit"},
    command = 3
})
Ship:new(LargeShip,EMPIRE_SHIP,{
	name = "Imperial II-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/imperial-ii-class-star-destroyer.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/imperial_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/imperial_update/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/imperial/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN},
    shields = {4,3,3,2},
    cost = 120,
    aliases = {"Imperial II Star Destroyer","Imperial II", "ISD II", "ISD 2"},
    command = 3
})
Ship:new(LargeShip,EMPIRE_SHIP,{
	name = "Imperial Star Destroyer Cymoon 1 Refit",
    front =     "https://images.swarmada.wiki/images/imperial-star-destroyer-cymoon-refit.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/imperial_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/imperial_update/cymoon_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/imperial/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN},
    shields = {4,3,3,2},
    cost = 112,
    aliases = {"Imperial Star Destroyer Cymoon 1 Refit","Imperial Cymoon 1 Refit","Cymoon 1 Refit", "ISD Cymoon 1 Refit", "ISD Cymoon"},
    command = 3
})

Ship:new(HugeShip,EMPIRE_SHIP,{
	name = "Star Dreadnought Command Prototype",
    front =     "https://images.swarmada.wiki/images/star-dreadnought-command-prototype.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/ssd_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/ssd_update/command_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/ssd/ruler.obj",
    maneuver = {{"-"},{"-","-"}},
    defense_tokens = {DEF_BRACE,DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
    shields = {6,3,3,2,3,3},
    cost = 220,
    aliases = {"SSD Command Prototype","Command Prototype"},
    command = 4,
    hull = 22
})
Ship:new(HugeShip,EMPIRE_SHIP,{
	name = "Star Dreadnought Assault Prototype",
    front =     "https://images.swarmada.wiki/images/star-dreadnought-assault-prototype.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/ssd_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/ssd_update/assault_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/ssd/ruler.obj",
    maneuver = {{"-"},{"-","-"}},
    defense_tokens = {DEF_BRACE,DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
    shields = {6,3,3,2,3,3},
    cost = 250,
    aliases = {"SSD Assault Prototype","Assault Prototype"},
    command = 4,
    hull = 22
})
Ship:new(HugeShip,EMPIRE_SHIP,{
	name = "Executor I-class Star Dreadnought",
    front =     "https://images.swarmada.wiki/images/executor-i-class-star-dreadnought.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/ssd_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/ssd_update/executor_I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/ssd/ruler.obj",
    maneuver = {{"-"},{"-","-"}},
    defense_tokens = {DEF_BRACE,DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
    shields = {6,5,5,3,5,5},
    cost = 381,
    aliases = {"Executor I Star Dreadnought", "Executor I SSD","Executor I"},
    command = 4,
    hull = 33
})
Ship:new(HugeShip,EMPIRE_SHIP,{
	name = "Executor II-class Star Dreadnought",
    front =     "https://images.swarmada.wiki/images/executor-ii-class-star-dreadnought.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/ssd_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/ssd_update/executor_II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/ssd/ruler.obj",
    maneuver = {{"-"},{"-","-"}},
    defense_tokens = {DEF_BRACE,DEF_BRACE,DEF_REDIRECT,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
    shields = {6,5,5,3,5,5},
    cost = 411,
    aliases = {"Executor II Star Dreadnought", "Executor II SSD","Executor II"},
    command = 4,
    hull = 33
})
Ship:new(LargeShip,EMPIRE_SHIP,{
	name = "Onager-class Testbed",
    front =     "https://images.swarmada.wiki/images/onager-class-testbed.webp",
    mesh =      ASSETS_ROOT.."ships/empire/onager/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/onager/testbed_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/onager/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"I","I",'-'}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_SALVO},
    shields = {5,2,2,1},
    cost = 116,
    aliases = {"Onager Testbed"},
    command = 3
})
Ship:new(LargeShip,EMPIRE_SHIP,{
	name = "Onager-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/onager-class-star-destroyer.webp",
    mesh =      ASSETS_ROOT.."ships/empire/onager/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/onager/sd_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/onager/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"I","I",'-'}},
    defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_SALVO},
    shields = {5,2,2,1},
    cost = 120,
    aliases = {"Onager Star Destroyer"},
    command = 3
})
Ship:new(LargeShip,EMPIRE_SHIP,{
	name = "Venator II-class Star Destroyer (Empire)",
    front =     "https://images.swarmada.wiki/images/venator-ii-class-star-destroyer-empire.webp",
    mesh =      ASSETS_ROOT.."ships/republic/venator/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/empire/venator/ven_update_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/venator/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 100,
	aliases = {"Venator II-class Star Destroyer {IMP}","Venator II Star Destroyer (imp)", "Venator II (imp)"},
    command = 3
})

----#include defs/empire/ships
    local ship = nil

--GCW armada squadrons
----#include defs/rebel/squadrons
REBEL_SQUAD = {
    back =      ASSETS_ROOT.."squadrons/rebel/card_back.jpg",
    faction = "Rebellion"
}
bwing = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/bwing/bo_model.obj",
    health = 5,
    move = 2,
    defense_tokens = {}}
Squadron:new(bwing, REBEL_SQUAD, {
	name = "B-wing Squadron",
    front =     "https://images.swarmada.wiki/images/b-wing-squadron.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/rebel/bwing/base_diffuse.jpg",
    cost = 14,
    aliases = {'B-wing Squadrons', "B-wing"}
})
Squadron:new(bwing, REBEL_SQUAD, {
	name = "Keyan Farlander",
    front =     "https://images.swarmada.wiki/images/keyan-farlander-b-wing-squadron.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/rebel/bwing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 18,
    aliases = {'Keyan Farlander - B-Wing Squadron'}
})
Squadron:new(bwing, REBEL_SQUAD, {
	name = "Ten Numb",
    front =     "https://images.swarmada.wiki/images/ten-numb-b-wing-squadron.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/rebel/bwing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 19,
    aliases = {"Ten Numb - B-wing Squadron"}
})
Squadron:new(bwing, REBEL_SQUAD, {
	name = "Dagger Squadron",
    front =     "https://images.swarmada.wiki/images/dagger-squadron-b-wing-squadron.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/rebel/bwing/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/bwing/bo_sw_model.obj",
    cost = 15,
    aliases = {"Dagger Squadron - B-wing Squadron"}
})
ywing = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/ywing/bo_he_model.obj",
    health = 6,
    move = 3,
    defense_tokens = {}}
Squadron:new(ywing, REBEL_SQUAD, {
	name = "Y-wing Squadron",
    front =     "https://images.swarmada.wiki/images/y-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/ywing/base_diffuse.jpg",
    cost = 10,
    aliases = {'Y-wing Squadrons', "Y-wing"}
})
Squadron:new(ywing, REBEL_SQUAD, {
	name = '"Dutch" Vander',
    front =     "https://images.swarmada.wiki/images/dutch-vander-y-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/ywing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 16,
    aliases = {"Dutch Vander - Y-wing Squadron", "Dutch Vander"}
})
Squadron:new(ywing, REBEL_SQUAD, {
	name = 'Norra Wexley',
    front =     "https://images.swarmada.wiki/images/norra-wexley-y-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/ywing/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/ywing/bo_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 17,
    aliases = {"Norra Wexley - Y-wing Squadron"}
})
Squadron:new(ywing, REBEL_SQUAD, {
	name = 'Gold Squadron',
    front =     "https://images.swarmada.wiki/images/gold-squadron-y-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/ywing/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/ywing/bo_model.obj",
    cost = 12,
    aliases = {"Gold Squadron - Y-wing Squadron"}
})
awing = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/awing/co_model.obj",
    health = 4,
    move = 5,
    defense_tokens = {}}
Squadron:new(awing, REBEL_SQUAD, {
	name = "A-wing Squadron",
    front =     "https://images.swarmada.wiki/images/a-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/awing/base_diffuse.jpg",
    cost = 11,
    aliases = {'A-wing Squadrons', "A-wing"}
})
Squadron:new(awing, REBEL_SQUAD, {
	name = "Tycho Celchu",
    front =     "https://images.swarmada.wiki/images/tycho-celchu-a-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/awing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 16,
    aliases = {"Tycho Celchu - A-wing Squadron"}
})
Squadron:new(awing, REBEL_SQUAD, {
	name = "Shara Bey",
    front =     "https://images.swarmada.wiki/images/shara-bey-a-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/awing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 17,
    aliases = {"Shara Bey - A-wing Squadron"}
})
Squadron:new(awing, REBEL_SQUAD, {
	name = "Green Squadron",
    front =     "https://images.swarmada.wiki/images/green-squadron-a-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/awing/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/awing/bo_co_model.obj",
    cost = 12,
    aliases = {"Green Squadron - A-wing Squadron"}
})
xwing = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/xwing/bo_es_model.obj",
    health = 5,
    move = 3,
    defense_tokens = {}}
Squadron:new(xwing, REBEL_SQUAD, {
	name = "X-wing Squadron",
    front =     "https://images.swarmada.wiki/images/x-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/xwing/base_diffuse.jpg",
    cost = 13,
    aliases = {'X-wing Squadrons', "X-wing"}
})
Squadron:new(xwing, REBEL_SQUAD, {
	name = "Luke Skywalker",
    front =     "https://images.swarmada.wiki/images/luke-skywalker-x-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/xwing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 20,
    aliases = {"Luke Skywalker - X-wing Squadron"}
})
Squadron:new(xwing, REBEL_SQUAD, {
	name = "Wedge Antilles",
    front =     "https://images.swarmada.wiki/images/wedge-antilles-x-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/xwing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 19,
    aliases = {"Wedge Antilles - X-wing Squadron"}
})
Squadron:new(xwing, REBEL_SQUAD, {
	name = "Biggs Darklighter",
    front =     "https://images.swarmada.wiki/images/biggs-darklighter-x-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/xwing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 19,
    aliases = {"Biggs Darklighter - X-wing Squadron"}
})
Squadron:new(xwing, REBEL_SQUAD, {
	name = "Hera Syndulla",
    front =     "https://images.swarmada.wiki/images/hera-syndulla-x-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/xwing/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/xwing/bo_do_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 23,
    aliases = {'Hera Syndulla (xwing)','Hera Syndulla (X-wing)',"Hera Syndulla - X-wing Squadron"}
})
Squadron:new(xwing, REBEL_SQUAD, {
	name = "Rogue Squadron",
    front =     "https://images.swarmada.wiki/images/rogue-squadron-x-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/xwing/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/xwing/bo_ro_model.obj",
    cost = 14,
    aliases = {"Rogue Squadron - X-wing Squadron"}
})
yt2400 = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/yt2400/ro_model.obj",
    health = 6,
    move = 4,
    defense_tokens = {}}
Squadron:new(yt2400, REBEL_SQUAD, {
	name = "YT-2400",
    front =     "https://images.swarmada.wiki/images/yt-2400.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/yt2400/base_diffuse.jpg",
    cost = 16,
    aliases = {'YT-2400s'}
})
Squadron:new(yt2400, REBEL_SQUAD, {
	name = "Dash Rendar",
    front =     "https://images.swarmada.wiki/images/dash-rendar-outrider.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/yt2400/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/yt2400/bo_ro_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 24,
    aliases = {"Dash Rendar - Outrider"}
})
Squadron:new(yt2400, REBEL_SQUAD, {
	name = "Mart Mattin",
    front =     "https://images.swarmada.wiki/images/mart-mattin-satos-hammer.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/yt2400/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/yt2400/gr_ro_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 22,
    aliases = {"Mart Mattin - Sato's Hammer"}
})
yt1300 = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/yt1300/co_es_model.obj",
    health = 7,
    move = 2,
    defense_tokens = {}}
Squadron:new(yt1300, REBEL_SQUAD, {
	name = "YT-1300",
    front =     "https://images.swarmada.wiki/images/yt-1300.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/yt1300/base_diffuse.jpg",
    cost = 13,
    aliases = {'YT-1300s'}
})
Squadron:new(yt1300, REBEL_SQUAD, {
	name = "Han Solo",
    front =     "https://images.swarmada.wiki/images/han-solo-millennium-falcon.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/yt1300/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/yt1300/gr_ro_model.obj",
    move = 3,
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 26,
    aliases = {"Han Solo - Millennium Falcon"}
})
Squadron:new(yt1300, REBEL_SQUAD, {
	name = "Lando Calrissian",
    front =     "https://images.swarmada.wiki/images/lando-calrissian-millennium-falcon.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/yt1300/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/yt1300/gr_ro_model.obj",
    move = 3,
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 24,
    aliases = {"Lando Calrissian - Millennium Falcon"}
})
hwk = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/hwk/co_in_model.obj",
    health = 4,
    move = 3,
    defense_tokens = {}}
Squadron:new(hwk, REBEL_SQUAD, {
	name = "HWK-290",
    front =     "https://images.swarmada.wiki/images/hwk-290.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/hwk/base_diffuse.jpg",
    cost = 12,
    aliases = {'HWK-290s'}
})
Squadron:new(hwk, REBEL_SQUAD, {
	name = "Jan Ors",
    front =     "https://images.swarmada.wiki/images/jan-ors-moldy-crow.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/hwk/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 19,
    aliases = {"Jan Ors - Moldy Crow"}
})
Squadron:new(hwk, REBEL_SQUAD, {
	name = "Kanan Jarrus",
    front =     "https://images.swarmada.wiki/images/kanan-jarrus-hwk-290.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/hwk/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/hwk/as_cl_ro_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 19,
    aliases = {"Kanan Jarrus - HWK-290"}
})
scurrg = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/scurrg/bo_gr_he_model.obj",
    health = 6,
    move = 3 }
Squadron:new(scurrg, REBEL_SQUAD, {
	name = "Scurrg H-6 Bomber",
    front =     "https://images.swarmada.wiki/images/scurrg-h-6-bomber.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/scurrg/base_diffuse.jpg",
    cost = 16,
    aliases = {'Scurrg H-6 Bombers', "Scurrg H-6", "Scurrg"}
})
Squadron:new(scurrg, REBEL_SQUAD, {
	name = "Nym",
    front =     "https://images.swarmada.wiki/images/nym-havoc.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/scurrg/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/scurrg/bo_gr_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 21,
    aliases = {"Nym - Havoc"}
})
Squadron:new(scurrg, REBEL_SQUAD, {
	name = "Malee Hurra",
    front =     "https://images.swarmada.wiki/images/malee-hurra-scurrg-h-6-bomber.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/scurrg/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/scurrg/bo_gr_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 21,
    aliases = {"Malee Hurra - Scurrg H-6 Bomber"}
})
z95 = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/z95/sw_model.obj",
    health = 3,
    move = 3,
    defense_tokens = {}}
Squadron:new(z95, REBEL_SQUAD, {
	name = "Z-95 Headhunter Squadron",
    front =     "https://images.swarmada.wiki/images/z-95-headhunter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/z95/base_diffuse.jpg",
    cost = 7,
    aliases = {'Z-95 Headhunter Squadrons', "Z-95 Headhunter", "Z-95"}
})
Squadron:new(z95, REBEL_SQUAD, {
	name = "Lieutenant Blount",
    front =     "https://images.swarmada.wiki/images/lieutenant-blount-z-95-headhunter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/z95/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 14,
    aliases = {"Lieutenant Blount - Z-95 Headhunter Squadron",'Lietenant Blount'}
})
ewing = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/ewing/bo_sn_model.obj",
    health = 5,
    move = 4,
    defense_tokens = {}}
Squadron:new(ewing, REBEL_SQUAD, {
	name = "E-wing Squadron",
    front =     "https://images.swarmada.wiki/images/e-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/ewing/base_diffuse.jpg",
    cost = 14,
    aliases = {'E-wing Squadrons', "E-wing"}
})
Squadron:new(ewing, REBEL_SQUAD, {
	name = "Corran Horn",
    front =     "https://images.swarmada.wiki/images/corran-horn-e-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/ewing/ace_diffuse.jpg",
        mesh =      ASSETS_ROOT.."squadrons/rebel/ewing/bo_ro_sn_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 22,
    aliases = {"Corran Horn - E-wing Squadron"}
})
vcx = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/vcx/he_re_st_model.obj",
    health = 8,
    move = 3,
    defense_tokens = {}}
Squadron:new(vcx, REBEL_SQUAD, {
	name = "VCX-100 Freighter",
    front =     "https://images.swarmada.wiki/images/vcx-100-freighter.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/vcx/base_diffuse.jpg",
    cost = 15,
    aliases = {'VCX-100 Freighters', "VCX-100"}
})
Squadron:new(vcx, REBEL_SQUAD, {
	name = "Hera Syndulla",
    front =     "https://images.swarmada.wiki/images/hera-syndulla-ghost.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/vcx/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/vcx/gr_ro_model.obj",
    defense_tokens = {DEF_BRACE},
    cost = 28,
    aliases = {'Hera Syndulla (Ghost)',"Hera Syndulla - Ghost"}
})
lancer = {
    mesh =      ASSETS_ROOT.."squadrons/rebel/lancer/bo_gr_ro_model.obj",
    health = 4,
    move = 4,
    defense_tokens = {}}
Squadron:new(lancer, REBEL_SQUAD, {
	name = "Lancer-class Pursuit Craft",
    front =     "https://images.swarmada.wiki/images/lancer-class-pursuit-craft.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/lancer/base_diffuse.jpg",
    cost = 14,
    aliases = {"Lancer Pursuit Craft","Lancer Pursuit Crafts","Lancer-class Pursuit Crafts","Lancer"}
})
Squadron:new(lancer, REBEL_SQUAD, {
	name = "Ketsu Onyo",
    front =     "https://images.swarmada.wiki/images/ketsu-onyo-shadow-caster.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/lancer/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 22,
    aliases = {"Ketsu Onyo - Shadow Caster"}
})

gauntlet = {
    mesh =      CUSTOM_ASSETS.."squadrons/scum/gauntlet/mesh.obj",
    health = 7,
    move = 4,
    defense_tokens = {}}
Squadron:new(gauntlet, REBEL_SQUAD, {
	name = 'Fenn Rau',
    front =     "https://images.swarmada.wiki/images/fenn-rau-mandalorian-gauntlet-fighter.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/scum/gauntlet/fenn_rau.jpg",
    defense_tokens = {DEF_BRACE},
    cost = 24,
    aliases = {"Fenn Rau - Mandalorian Gauntlet Fighter"}
})

----#include defs/rebel/squadrons
----#include defs/empire/squadrons
EMPIRE_SQUAD = {
    back = ASSETS_ROOT.."squadrons/empire/card_back.jpg",
    faction = "Empire"
}
tie = {
    mesh =      ASSETS_ROOT.."squadrons/empire/tie/sw_model.obj",
    health = 3,
    move = 4,
    defense_tokens = {}}
Squadron:new(tie, EMPIRE_SQUAD, {
	name = "TIE Fighter Squadron",
    front =     "https://images.swarmada.wiki/images/tie-fighter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/tie/base_diffuse.jpg",
    cost = 8,
    aliases = {"TIE Fighter Squadrons", "TIE Fighter"}
})
Squadron:new(tie, EMPIRE_SQUAD, {
	name = '"Mauler" Mithel',
    front =     "https://images.swarmada.wiki/images/mauler-mithel-tie-fighter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/tie/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 15,
    aliases = {"Mauler Mithel - TIE Fighter Squadron", "Mauler Mithel"}
})
Squadron:new(tie, EMPIRE_SQUAD, {
	name = '"Howlrunner"',
    front =     "https://images.swarmada.wiki/images/howlrunner-tie-fighter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/tie/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 16,
    aliases = {"Howlrunner - TIE Fighter Squadron","Howlrunner"}
})
Squadron:new(tie, EMPIRE_SQUAD, {
	name = 'Valen Rudor',
    front =     "https://images.swarmada.wiki/images/valen-rudor-tie-fighter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/tie/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 13,
    aliases = {"Valen Rudor - TIE Fighter Squadron"}
})
Squadron:new(tie, EMPIRE_SQUAD, {
	name = 'Black Squadron',
    front =     "https://images.swarmada.wiki/images/black-squadron-tie-fighter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/tie/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/tie/co_es_model.obj",
    cost = 9,
    aliases = {"Black Squadron - TIE Fighter Squadron"}
})
int = {
    mesh =      ASSETS_ROOT.."squadrons/empire/int/co_sw_model.obj",
    health = 3,
    move = 5,
    defense_tokens = {}}
Squadron:new(int, EMPIRE_SQUAD, {
	name = "TIE Interceptor Squadron",
    front =     "https://images.swarmada.wiki/images/tie-interceptor-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/int/base_diffuse.jpg",
    cost = 11,
    aliases = {"TIE Interceptor Squadrons", "TIE Interceptor"}
})
Squadron:new(int, EMPIRE_SQUAD, {
	name = "Soontir Fel",
    front =     "https://images.swarmada.wiki/images/soontir-fel-tie-interceptor-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/int/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 18,
    aliases = {"Soontir Fel - TIE Interceptor Squadron"}
})
Squadron:new(int, EMPIRE_SQUAD, {
	name = "Ciena Ree",
    front =     "https://images.swarmada.wiki/images/ciena-ree-tie-interceptor-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/int/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 17,
    aliases = {"Ciena Ree - TIE Interceptor Squadron"}
})
Squadron:new(int, EMPIRE_SQUAD, {
	name = "Vult Skerris",
    front =     "https://images.swarmada.wiki/images/vult-skerris-tie-interceptor-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/int/ace_diffuse.jpg",
    defense_tokens = {DEF_SCATTER,DEF_BRACE},
    cost = 18,
    aliases = {"Vult Skerris - TIE Interceptor Squadron"}
})
Squadron:new(int, EMPIRE_SQUAD, {
	name = "Saber Squadron",
    front =     "https://images.swarmada.wiki/images/saber-squadron-tie-interceptor-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/int/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/int/sn_sw_model.obj",
    cost = 12,
    aliases = {"Saber Squadron - TIE Interceptor Squadron"}
})
bom = {
    mesh =      ASSETS_ROOT.."squadrons/empire/bom/bo_he_model.obj",
    health = 5,
    move = 4,
    defense_tokens = {}}
Squadron:new(bom, EMPIRE_SQUAD, {
	name = "TIE Bomber Squadron",
    front =     "https://images.swarmada.wiki/images/tie-bomber-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/bom/base_diffuse.jpg",
    cost = 9,
    aliases = {"TIE Bomber Squadrons", "TIE Bomber"}
})
Squadron:new(bom, EMPIRE_SQUAD, {
	name = "Major Rhymer",
    front =     "https://images.swarmada.wiki/images/major-rhymer-tie-bomber-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/bom/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 16,
    aliases = {"Major Rhymer - TIE Bomber Squadron"}
})
Squadron:new(bom, EMPIRE_SQUAD, {
	name = "Captain Jonus",
    front =     "https://images.swarmada.wiki/images/captain-jonus-tie-bomber-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/bom/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/bom/bo_gr_he_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 16,
    aliases = {"Captain Jonus - TIE Bomber Squadron"}
})
Squadron:new(bom, EMPIRE_SQUAD, {
	name = "Gamma Squadron",
    front =     "https://images.swarmada.wiki/images/gamma-squadron-tie-bomber-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/bom/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/bom/bo_gr_model.obj",
    cost = 10,
    aliases = {"Gamma Squadron - TIE Bomber Squadron"}
})
adv = {
    mesh =      ASSETS_ROOT.."squadrons/empire/adv/es_model.obj",
    health = 5,
    move = 4,
    defense_tokens = {}}
Squadron:new(adv, EMPIRE_SQUAD, {
	name = "TIE Advanced Squadron",
    front =     "https://images.swarmada.wiki/images/tie-advanced-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/adv/base_diffuse.jpg",
    cost = 12,
    aliases = {"TIE Advanced Squadrons", "TIE Advanced"}
})
Squadron:new(adv, EMPIRE_SQUAD, {
	name = "Darth Vader",
    front =     "https://images.swarmada.wiki/images/darth-vader-tie-advanced-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/adv/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 21,
    aliases = {'Darth Vader (TIE Advanced)',"Darth Vader - TIE Advanced Squadron"}
})
Squadron:new(adv, EMPIRE_SQUAD, {
	name = "Zertik Strom",
    front =     "https://images.swarmada.wiki/images/zertik-strom-tie-advanced-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/adv/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 15,
    aliases = {"Zertik Strom - TIE Advanced Squadron"}
})
Squadron:new(adv, EMPIRE_SQUAD, {
	name = "Tempest Squadron",
    front =     "https://images.swarmada.wiki/images/tempest-squadron-tie-advanced-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/adv/unique_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/adv/bo_es_model.obj",
    cost = 13,
    aliases = {"Tempest Squadron - TIE Advanced Squadron"}
})
firespray = {
    mesh =      ASSETS_ROOT.."squadrons/empire/firespray/bo_ro_model.obj",
    health = 6,
    move = 3,
    defense_tokens = {}}
Squadron:new(firespray, EMPIRE_SQUAD, {
	name = "Firespray-31",
    front =     "https://images.swarmada.wiki/images/firespray-31.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/firespray/base_diffuse.jpg",
    cost = 18,
    aliases = {"Firespray-31s"}
})
Squadron:new(firespray, EMPIRE_SQUAD, {
	name = "Boba Fett",
    front =     "https://images.swarmada.wiki/images/boba-fett-slave-i.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/firespray/fett_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 24,
    aliases = {"Boba Fett - Slave I"}
})
Squadron:new(firespray, EMPIRE_SQUAD, {
	name = "Hondo Ohnaka",
    front =     "https://images.swarmada.wiki/images/hondo-ohnaka-slave-i.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/firespray/fett_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/firespray/bo_gr_ro_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 24,
    aliases = {"Hondo Ohnaka - Slave I"}
})
jumpmaster = {
    mesh =      ASSETS_ROOT.."squadrons/empire/jumpmaster/in_sw_model.obj",
    health = 4,
    move = 4 }
Squadron:new(jumpmaster, EMPIRE_SQUAD, {
	name = "JumpMaster 5000",
    front =     "https://images.swarmada.wiki/images/jumpmaster-5000.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/jumpmaster/base_diffuse.jpg",
    cost = 12,
    aliases = {"JumpMaster 5000s"}
})
Squadron:new(jumpmaster, EMPIRE_SQUAD, {
	name = "Dengar",
    front =     "https://images.swarmada.wiki/images/dengar-punishing-one.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/jumpmaster/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 20,
    aliases = {"Dengar - Punishing One"}
})
Squadron:new(jumpmaster, EMPIRE_SQUAD, {
	name = "Tel Trevura",
    front =     "https://images.swarmada.wiki/images/tel-trevura-jumpmaster-5000.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/jumpmaster/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/jumpmaster/gr_ro_model.obj",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 17,
    aliases = {"Tel Trevura - JumpMaster 5000"}
})
aggressor = {
    mesh =      ASSETS_ROOT.."squadrons/empire/aggressor/co_ro_model.obj",
    health = 5,
    move = 3,
    defense_tokens = {}}
Squadron:new(aggressor, EMPIRE_SQUAD, {
	name = "Aggressor Assault Fighter",
    front =     "https://images.swarmada.wiki/images/aggressor-assault-fighter.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/aggressor/base_diffuse.jpg",
    cost = 15,
    aliases = {"Aggressor Assault Fighters"}
})
Squadron:new(aggressor, EMPIRE_SQUAD, {
	name = "IG-88",
    front =     "https://images.swarmada.wiki/images/ig-88-ig-2000.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/aggressor/ace_diffuse.jpg",
    move = 5,
    defense_tokens = {DEF_SCATTER},
    cost = 19,
    aliases = {"IG-88 - IG-2000"}
})
Squadron:new(aggressor, EMPIRE_SQUAD, {
	name = "IG-88B",
    front =     "https://images.swarmada.wiki/images/ig-88b-ig-2000b.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/aggressor/ace_diffuse.jpg",
    move = 5,
    defense_tokens = {DEF_SCATTER},
    cost = 19,
    aliases = {"IG-88B - IG-2000B"}
})
yv666 = {
    mesh =      ASSETS_ROOT.."squadrons/empire/yv666/gr_he_ro_model.obj",
    health = 7,
    move = 2,
    defense_tokens = {}}
Squadron:new(yv666, EMPIRE_SQUAD, {
	name = "YV-666",
    front =     "https://images.swarmada.wiki/images/yv-666.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/yv666/base_diffuse.jpg",
    cost = 15,
    aliases = {"YV-666s"}
})
Squadron:new(yv666, EMPIRE_SQUAD, {
	name = "Bossk",
    front =     "https://images.swarmada.wiki/images/bossk-hounds-tooth.webp",
    mesh =      ASSETS_ROOT.."squadrons/empire/yv666/gr_ro_model.obj",
    diffuse =   ASSETS_ROOT.."squadrons/empire/yv666/ace_diffuse.jpg",
    move = 3,
    defense_tokens = {DEF_BRACE},
    cost = 23,
    aliases = {"Bossk - Hound's Tooth"}
})
Squadron:new(yv666, EMPIRE_SQUAD, {
	name = "Moralo Eval",
    front =     "https://images.swarmada.wiki/images/moralo-eval-yv-666.webp",
    mesh =      ASSETS_ROOT.."squadrons/empire/yv666/gr_ro_model.obj",
    diffuse =   ASSETS_ROOT.."squadrons/empire/yv666/ace_diffuse.jpg",
    move = 3,
    defense_tokens = {DEF_BRACE},
    cost = 22,
    aliases = {"Moralo Eval - YV-666"}
})
phantom = {
    mesh =      ASSETS_ROOT.."squadrons/empire/pha/cl_model.obj",
    health = 4,
    move = 4,
    defense_tokens = {}}
Squadron:new(phantom, EMPIRE_SQUAD, {
	name = 'TIE Phantom Squadron',
    front =     "https://images.swarmada.wiki/images/tie-phantom-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/pha/base_diffuse.jpg",
    cost = 14,
    aliases = {"TIE Phantom Squadrons", "TIE Phantom"}
})
Squadron:new(phantom, EMPIRE_SQUAD, {
	name = '"Whisper"',
    front =     "https://images.swarmada.wiki/images/whisper-tie-phantom-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/pha/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 18,
    aliases = {"Whisper","Whisper - TIE Phantom Squadron"}
})
defender = {
    mesh =      ASSETS_ROOT.."squadrons/empire/def/bo_model.obj",
    health = 6,
    move = 5,
    defense_tokens = {}}
Squadron:new(defender, EMPIRE_SQUAD, {
	name = 'TIE Defender Squadron',
    front =     "https://images.swarmada.wiki/images/tie-defender-squadron.webp",
    diffuse = "http://i.imgur.com/pXxfv23.png",
    cost = 16,
    aliases = {"TIE Defender Squadrons", "TIE Defender"}
})
Squadron:new(defender, EMPIRE_SQUAD, {
	name = 'Maarek Stele',
    front =     "https://images.swarmada.wiki/images/maarek-stele-tie-defender-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/def/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/def/bo_gr_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 21,
    aliases = {"Maarek Stele - TIE Defender Squadron"}
})
Squadron:new(defender, EMPIRE_SQUAD, {
	name = 'Darth Vader',
    front =     "https://images.swarmada.wiki/images/darth-vader-tie-defender-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/def/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/def/ad_bo_ro_model.obj",
    defense_tokens = {DEF_BRACE,DEF_EVADE},
    cost = 25,
    aliases = {'Darth Vader (defender)','Darth Vader (TIE Defender)',"Darth Vader - TIE Defender Squadron"}
})
lambda = {
    mesh =      ASSETS_ROOT.."squadrons/empire/lambda/he_re_st_model.obj",
    health = 6,
    move = 3,
    defense_tokens = {}}
Squadron:new(lambda, EMPIRE_SQUAD, {
	name = 'Lambda-class Shuttle',
    front =     "https://images.swarmada.wiki/images/lambda-class-shuttle.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/lambda/base_diffuse.jpg",
    cost = 15,
    aliases = {'Lambda Shuttle', 'Lambda Shuttles', 'Lambda-class Shuttles'}
})
Squadron:new(lambda, EMPIRE_SQUAD, {
	name = 'Colonel Jendon',
    front =     "https://images.swarmada.wiki/images/colonel-jendon-lambda-class-shuttle.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/lambda/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/lambda/he_re_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 23,
    aliases = {"Colonel Jendon - Lambda-class Shuttle"}
})
decimator = {
    mesh =      ASSETS_ROOT.."squadrons/empire/decimator/co_he_ro_model.obj",
    health = 8,
    move = 3,
    defense_tokens = {}}
Squadron:new(decimator, EMPIRE_SQUAD, {
	name = 'VT-49 Decimator',
    front =     "https://images.swarmada.wiki/images/vt-49-decimator.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/decimator/base_diffuse.jpg",
    cost = 22,
    aliases = {'VT-49 Decimators'}
})
Squadron:new(decimator, EMPIRE_SQUAD, {
	name = 'Morna Kee',
    front =     "https://images.swarmada.wiki/images/morna-kee-vt-49-decimator.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/decimator/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/empire/decimator/co_ro_model.obj",
    defense_tokens = {DEF_BRACE},
    cost = 27,
    aliases = {"Morna Kee - VT-49 Decimator"}
})
gauntlet = {
    mesh =      CUSTOM_ASSETS.."squadrons/scum/gauntlet/mesh.obj",
    health = 7,
    move = 4,
    defense_tokens = {}}
Squadron:new(gauntlet, EMPIRE_SQUAD, {
	name = 'Mandalorian Gauntlet Fighter',
    front =     "https://images.swarmada.wiki/images/mandalorian-gauntlet-fighter.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/scum/gauntlet/gauntlet_imp.jpg",
    cost = 18,
    aliases = {'Mandalorian Gauntlet Fighters'}
})
Squadron:new(gauntlet, EMPIRE_SQUAD, {
	name = 'Gar Saxon',
    front =     "https://images.swarmada.wiki/images/gar-saxon-mandalorian-gauntlet-fighter.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/scum/gauntlet/gauntlet_imp_ace.jpg",
    defense_tokens = {DEF_BRACE},
    cost = 20,
    aliases = {"Gar Saxon - Mandalorian Gauntlet Fighter"}
})


--CW armada ships
----#include defs/empire/squadrons
    local ship = nil

----#include defs/republic/ships
REPUBLIC_SHIP = {
    back =      ASSETS_ROOT.."ships/republic/card_back.jpg",
    faction = "Republic"
}

Ship:new(SmallShip,REPUBLIC_SHIP,{
	name = "Consular-class Armed Cruiser",
    front =     "https://images.swarmada.wiki/images/consular-class-armed-cruiser.webp",
    -- back =      ASSETS_ROOT.."ships/republic/consular/armed_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/consular/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/consular/armed_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/consular/ruler.obj",
    maneuver = {{"II"},{"II","I"},{"I","I","I"},{"I","-","I","I"}},
    defense_tokens = {DEF_EVADE, DEF_REDIRECT, DEF_CONTAIN},
    shields = {2,2,2,1},
    cost = 37,
	aliases = {"Consular Armed Cruiser","Armed Cruiser"},
    command = 1
})
Ship:new(SmallShip,REPUBLIC_SHIP,{
	name = "Consular-class Charger c70",
    front =     "https://images.swarmada.wiki/images/consular-class-charger-c70.webp",
    -- back =      ASSETS_ROOT.."ships/republic/consular/armed_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/consular/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/consular/charger_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/consular/ruler.obj",
    maneuver = {{"II"},{"II","I"},{"I","I","I"},{"I","-","I","I"}},
    defense_tokens = {DEF_EVADE, DEF_REDIRECT, DEF_CONTAIN},
    shields = {2,2,2,1},
    cost = 42,
	aliases = {"Consular Charger c70","Charger c70"},
    command = 1
})

Ship:new(MediumShip,REPUBLIC_SHIP,{
	name = "Acclamator I-class Assault Ship",
    front =     "https://images.swarmada.wiki/images/acclamator-i-class-assault-ship.webp",
    -- back =      ASSETS_ROOT.."ships/republic/acclamator/I_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/acclamator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/acclamator/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/acclamator/ruler.obj",
    maneuver = {{"I"},{"I","-"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {4,2,2,2},
    cost = 64,
	aliases = {"Acclamator I Assault Ship", "Acclamator I"},
    command = 3
})
Ship:new(MediumShip,REPUBLIC_SHIP,{
	name = "Acclamator II-class Assault Ship",
    front =     "https://images.swarmada.wiki/images/acclamator-ii-class-assault-ship.webp",
    -- back =      ASSETS_ROOT.."ships/republic/acclamator/II_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/acclamator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/acclamator/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/acclamator/ruler.obj",
    maneuver = {{"I"},{"I","-"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {4,2,2,2},
    cost = 71,
	aliases = {"Acclamator II Assault Ship", "Acclamator II"},
    command = 3
})

Ship:new(LargeShip,REPUBLIC_SHIP,{
	name = "Venator I-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/venator-i-class-star-destroyer.webp",
    -- back =      ASSETS_ROOT.."ships/republic/venator/I_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/venator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/venator/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/venator/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 90,
	aliases = {"Venator I Star Destroyer", "Venator I"},
    command = 3
})

--Missing upgrades & cost
Ship:new(LargeShip,REPUBLIC_SHIP,{
	name = "Venator II-class Star Destroyer",
    front =     "https://images.swarmada.wiki/images/venator-ii-class-star-destroyer.webp",
    -- back =      ASSETS_ROOT.."ships/republic/venator/II_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/venator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/venator/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/venator/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 100,
	aliases = {"Venator II Star Destroyer", "Venator II"},
    command = 3
})

Ship:new(SmallShip,REPUBLIC_SHIP,{
	name = "Pelta-class Medical Frigate",
    front =     "https://images.swarmada.wiki/images/pelta-class-medical-frigate.webp",
    -- back =      ASSETS_ROOT.."ships/republic/pelta/medical_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/pelta/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/pelta/medical_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/pelta/ruler.obj",
    maneuver = {{"II"},{"I","I"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT},
    shields = {3,2,2,1},
    cost = 49,
	aliases = {"Pelta Medical Frigate"},
    command = 2
})

Ship:new(SmallShip,REPUBLIC_SHIP,{
    name = "Pelta-class Transport Frigate",
    front =     "https://images.swarmada.wiki/images/pelta-class-transport-frigate.webp",
    -- back =      ASSETS_ROOT.."ships/republic/pelta/transport_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/republic/pelta/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/pelta/transport_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/pelta/ruler.obj",
    maneuver = {{"II"},{"I","I"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT},
    shields = {3,2,2,1},
    cost = 45,
    aliases = {"Pelta Transport Frigate"},
    command = 2
})
Ship:new(MediumShip,REPUBLIC_SHIP,{
	name = "Victory I-class Star Destroyer (GAR)",
    front =     "https://images.swarmada.wiki/images/victory-i-class-star-destroyer-republic.webp",
    -- back =      ASSETS_ROOT.."ships/republic/victory/I_card_orig_back.jpg",
    mesh =      CUSTOM_ASSETS.."ships/empire/victory_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/republic/victory/I_diffuse_GAR.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/victory/ruler.obj",
    maneuver = {{"I"},{"-","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {3,3,3,1},
    cost = 73,
    aliases = {"Victory I-class Star Destroyer {GAR}","Victory I Star Destroyer","Victory I", "VSD I", "VSD 1", "Victory I-class Star Destroyer (gar)", "Victory I Star Destroyer (gar)","Victory I (gar)", "VSD I (gar)", "VSD 1 (gar)"},
    command = 3
})

----#include defs/republic/ships
----#include defs/separatist/ships
SEPARATIST_SHIP = {
    back =      ASSETS_ROOT.."ships/separatist/card_back.jpg",
    faction = "Separatist"
}
Ship:new(SmallShip,SEPARATIST_SHIP,{
	name = "Hardcell-class Transport",
    front =     "https://images.swarmada.wiki/images/hardcell-class-transport.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/hardcell/transport_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/hardcell/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/hardcell/transport_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/hardcell/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"I","I","-"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT},
    shields = {3,1,1,2},
    cost = 47,
	aliases = {"Hardcell Transport"},
    command = 1
})
Ship:new(SmallShip,SEPARATIST_SHIP,{
	name = "Hardcell-class Battle Refit",
    front =     "https://images.swarmada.wiki/images/hardcell-class-battle-refit.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/hardcell/battle_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/hardcell/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/hardcell/battle_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/hardcell/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"I","I","-"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT},
    shields = {3,1,1,2},
    cost = 50,
	aliases = {"Hardcell Battle Refit"},
    command = 1
})

Ship:new(MediumShip,SEPARATIST_SHIP,{
	name = "Munificent-class Comms Frigate",
    front =     "https://images.swarmada.wiki/images/munificent-class-comms-frigate.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/munificent/comms_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/munificent/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/munificent/comms_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/munificent/ruler.obj",
    maneuver = {{"I"},{"I","II"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 70,
	aliases = {"Munificent Comms Frigate"},
    command = 2
})
Ship:new(MediumShip,SEPARATIST_SHIP,{
	name = "Munificent-class Star Frigate",
    front =     "https://images.swarmada.wiki/images/munificent-class-star-frigate.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/munificent/star_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/munificent/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/munificent/star_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/munificent/ruler.obj",
    maneuver = {{"I"},{"I","II"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 73,
	aliases = {"Munificent Star Frigate"},
    command = 2
})

Ship:new(LargeShip,SEPARATIST_SHIP,{
    name = "Recusant-class Light Destroyer",
    front =     "https://images.swarmada.wiki/images/recusant-class-light-destroyer.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/recusant/light_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/recusant/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/recusant/light_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/recusant/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","II","I"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {3,3,3,2},
    cost = 85,
    aliases = {"Recusant Light Destroyer"},
    command = 3
})
Ship:new(LargeShip,SEPARATIST_SHIP,{
	name = "Recusant-class Support Destroyer",
    front =     "https://images.swarmada.wiki/images/recusant-class-support-destroyer.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/recusant/support_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/recusant/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/recusant/support_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/recusant/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","II","I"}},
    defense_tokens = {DEF_EVADE,DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {3,3,3,2},
    cost = 90,
	aliases = {"Recusant Support Destroyer"},
    command = 3
})

Ship:new(LargeShip,SEPARATIST_SHIP,{
	name = "Providence-class Carrier",
    front =     "https://images.swarmada.wiki/images/providence-class-carrier.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/providence/carrier_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/providence/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/providence/carrier_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/providence/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"I","-","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_SALVO},
    shields = {5,3,3,2},
    cost = 102,
	aliases = {"Providence Carrier"},
    command = 3
})

Ship:new(LargeShip,SEPARATIST_SHIP,{
	name = "Providence-class Dreadnought",
    front =     "https://images.swarmada.wiki/images/providence-class-dreadnought.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/providence/dreadnought_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/providence/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/providence/dreadnought_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/providence/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"I","-","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_SALVO},
    shields = {5,3,3,2},
    cost = 97,
	aliases = {"Providence Dreadnought"},
    command = 3
})
Ship:new(SmallShip,SEPARATIST_SHIP,{
	name = "C-ROC Gozanti-class Cruisers (CIS)",
    front =     "https://images.swarmada.wiki/images/gozanti-class-cruisers-separatist.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/gozanti/cruiser_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/gozanti/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/gozanti/cruiser_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/gozanti/ruler.obj",
    maneuver = {{"II"},{"I","I"},{"I","I","-"}},
    defense_tokens = {DEF_SCATTER, DEF_EVADE},
    shields = {1,1,1,1},
    cost = 24,
    aliases = {"Gozanti-class Cruisers {CIS}","Gozanti Cruisers", "Gozanti-class Cruisers (cis)", "Gozanti Cruisers (cis)", "C-ROC Gozanti-class Cruisers {CIS}"},
    command = 1
})

----#include defs/separatist/ships
    local ship = nil

----#include defs/republic/squadrons
REPUBLIC_SQUAD = {
    back =      CUSTOM_ASSETS.."squadrons/republic/card_back.jpg",
    faction = "Republic"
}
v19 = {
    mesh =      ASSETS_ROOT.."squadrons/republic/v19/es_sw_model.obj",
    health = 5,
    move = 3,
    defense_tokens = {}}
-- Escort, Swarm
Squadron:new(v19, REPUBLIC_SQUAD, {
	name = "V-19 Torrent Squadron",
    front =     "https://images.swarmada.wiki/images/v-19-torrent-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/v19/base_diffuse.jpg",
    cost = 12,
    aliases = {'V-19 Torrent Squadrons', "V-19", "V-19 Torrent"}
})
-- Escort, Swarm
Squadron:new(v19, REPUBLIC_SQUAD, {
	name = '\"Axe\"',
    front =     "https://images.swarmada.wiki/images/axe-v-19-torrent-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/v19/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_EVADE},
    cost = 17,
    aliases = {"Axe - V-19 Torrent Squadron","Axe"}
})

-- Escort, Swarm
Squadron:new(v19, REPUBLIC_SQUAD, {
	name = '\"Kickback\"',
    front =     "https://images.swarmada.wiki/images/kickback-v-19-torrent-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/v19/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 16,
    aliases = {"Kickback - V-19 Torrent Squadron","Kickback"}
})

delta = {
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_do_model.obj",
    health = 4,
    move = 4,
    defense_tokens = {}}
-- Adept, Counter, Dodge
Squadron:new(delta, REPUBLIC_SQUAD, {
	name = "Delta-7 Aethersprite Squadron",
    front =     "https://images.swarmada.wiki/images/delta-7-aethersprite-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/base_diffuse.jpg",
    cost = 17,
    aliases = {'Delta-7 Aethersprite Squadrons', "Delta-7 Aethersprite", "Delta-7"}
})
-- ship.diffuse = ""
-- Adept, Counter, Grit
Squadron:new(delta, REPUBLIC_SQUAD, {
	name = "Ahsoka Tano",
    front =     "https://images.swarmada.wiki/images/ahsoka-tano-delta-7-aethersprite-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/ahsoka_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_gr_model.obj",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 23,
    aliases = {"Ahsoka Tano - Delta-7 Aethersprite Squadron"}
})
-- Adept, Counter
Squadron:new(delta, REPUBLIC_SQUAD, {
	name = "Luminara Unduli",
    front =     "https://images.swarmada.wiki/images/luminara-unduli-delta-7-aethersprite-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/luminara_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_model.obj",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 23,
    aliases = {"Luminara Unduli - Delta-7 Aethersprite Squadron"}
})
-- Adept, Counter, Intel
Squadron:new(delta, REPUBLIC_SQUAD, {
	name = "Kit Fisto",
    front =     "https://images.swarmada.wiki/images/kit-fisto-delta-7-aethersprite-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/kit_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_in_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 24,
    aliases = {"Kit Fisto - Delta-7 Aethersprite Squadron"}
})
-- Adept, Counter
Squadron:new(delta, REPUBLIC_SQUAD, {
	name = "Plo Koon",
    front =     "https://images.swarmada.wiki/images/plo-koon-delta-7-aethersprite-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/plo_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_model.obj",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 24,
    aliases = {"Plo Koon - Delta-7 Aethersprite Squadron"}
})
--Adept, Counter 2, Dodge 1
Squadron:new(delta, REPUBLIC_SQUAD, {
	name = "Anakin Skywalker",
    front =     "https://images.swarmada.wiki/images/anakin-skywalker-delta-7-aethersprite-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/anakin_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_do_model.obj",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 24,
    aliases = {"Anakin Skywalker - Delta-7 Aethersprite Squadron",'Anakin Skywalker (delta)', 'Anakin Skywalker (Delta-7)'}
})

ywing_gar = {
    mesh =      ASSETS_ROOT.."squadrons/republic/ywing/bo_he_model.obj",
    health = 6,
    move = 3,
    defense_tokens = {}}
-- Bomber, Heavy
Squadron:new(ywing_gar, REPUBLIC_SQUAD, {
	name = "BTL-B Y-Wing Squadron",
    front =     "https://images.swarmada.wiki/images/btl-b-y-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/ywing/base_diffuse.jpg",
    cost = 10,
    aliases = {'BTL-B Y-Wing Squadrons', "BTL-B Y-Wing",'BLT-B Y-Wing Squadrons'}
})
-- Adept, Bomber, Heavy
Squadron:new(ywing_gar, REPUBLIC_SQUAD, {
	name = "Anakin Skywalker",
    front =     "https://images.swarmada.wiki/images/anakin-skywalker-btl-b-y-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/ywing/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/ywing/ad_bo_he_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 18,
    aliases = {"Anakin Skywalker - BTL-B Y-Wing Squadron",'Anakin Skywalker (BTL-B)'}
})
-- Bomber, Heavy
Squadron:new(ywing_gar, REPUBLIC_SQUAD, {
	name = "Matchstick",
    front =     "https://images.swarmada.wiki/images/matchstick-btl-b-y-wing-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/ywing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 16,
    aliases = {"Matchstick - BTL-B Y-Wing Squadron",'\"Matchstick\"'}
})

arc = {
    mesh =      ASSETS_ROOT.."squadrons/republic/arc/bo_co_model.obj",
    health = 7,
    move = 2,
    defense_tokens = {}}
-- Bomber, Counter
Squadron:new(arc, REPUBLIC_SQUAD, {
	name = "ARC-170 Starfighter Squadron",
    front =     "https://images.swarmada.wiki/images/arc-170-starfighter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/arc/base_diffuse.jpg",
    cost = 15,
    aliases = {'ARC-170 Starfighter Squadrons', "ARC-170 Starfighter", "ARC-170"}
})
-- Bomber, Counter
Squadron:new(arc, REPUBLIC_SQUAD, {
	name = '\"Odd Ball\"',
    front =     "https://images.swarmada.wiki/images/odd-ball-arc-170-starfighter-squadron.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/arc/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_EVADE},
    cost = 20,
    aliases = {"Odd Ball - ARC-170 Starfighter Squadron","Odd Ball", "Oddball"}
})

----#include defs/republic/squadrons
----#include defs/separatist/squadrons
SEPARATIST_SQUAD = {
    back =      CUSTOM_ASSETS.."squadrons/separatist/card_back.jpg",
    faction = "Separatist"
}
vulture = {
    diffuse =   ASSETS_ROOT.."squadrons/separatist/vulture/base_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/separatist/vulture/ai_sw_model.obj",
    health = 3,
    move = 4,
    defense_tokens = {}}
-- AI: Anti-Squadron, Swarm
Squadron:new(vulture, SEPARATIST_SQUAD, {
	name = "Vulture-class Droid Fighter Squadron",
    front =     "https://images.swarmada.wiki/images/vulture-class-droid-fighter-squadron.webp",
    cost = 8,
    aliases = {'Vulture-class Droid Fighter Squadrons', 'Vulture Droid Fighter Squadron', 'Vulture Droid Fighter Squadrons', "Vultere Droid Fighter", "Vulture", 'Vulture Droid Squadron'}
})
vulture.diffuse = ASSETS_ROOT.."squadrons/separatist/vulture/ace_diffuse.jpg"
vulture.defense_tokens = {DEF_BRACE,DEF_SCATTER}
-- AI: Anti-Squadron, Swarm
Squadron:new(vulture, SEPARATIST_SQUAD, {
	name = "Haor Chall Prototypes",
    front =     "https://images.swarmada.wiki/images/haor-chall-prototypes-vulture-class-droid-fighter-squadron.webp",
    cost = 16,
    aliases = {"Haor Chall Prototypes - Vulture-class Droid Fighter Squadron"}
})
-- AI: Anti-Squadron, Swarm, Intel
Squadron:new(vulture, SEPARATIST_SQUAD, {
	name = "DFS-311",
    front =     "https://images.swarmada.wiki/images/dfs-311-vulture-class-droid-fighter-squadron.webp",
    mesh =      ASSETS_ROOT.."squadrons/separatist/vulture/ai_in_sw_model.obj",
    cost = 16,
    aliases = {"DFS-311 - Vulture-class Droid Fighter Squadron"}
})

hyena = {
    diffuse =   ASSETS_ROOT.."squadrons/separatist/hyena/base_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/separatist/hyena/ai_bo_he_model.obj",
    health = 4,
    move = 4,
    defense_tokens = {}}
--  AI: Battery, Bomber, Heavy
Squadron:new(hyena, SEPARATIST_SQUAD, {
	name = "Hyena-class Droid Bomber Squadron",
    front =     "https://images.swarmada.wiki/images/hyena-class-droid-bomber-squadron.webp",
    cost = 11,
    aliases = {'Hyena-class Droid Bomber Squadrons','Hyena Droid Bomber Squadron','Hyena Droid Bomber Squadrons', 'Hyena Droid Bomber', 'Hyena','Hyena Bomber Squadron'}
})
--ALIAS
hyena.diffuse = CUSTOM_ASSETS.."squadrons/separatist/hyena/ace_diffuse.jpg"
hyena.defense_tokens = {DEF_BRACE,DEF_SCATTER}
--  AI: Battery, Bomber, Heavy
Squadron:new(hyena, SEPARATIST_SQUAD, {
	name = "Baktoid Prototypes",
    front =     "https://images.swarmada.wiki/images/baktoid-prototypes-hyena-class-droid-bomber-squadron.webp",
    cost = 16,
    aliases = {"Baktoid Prototypes - Hyena-class Droid Bomber Squadron","Baktoid Prototype"}
})
--  AI: Battery, Bomber, Heavy
Squadron:new(hyena, SEPARATIST_SQUAD, {
	name = "DBS-404",
    front =     "https://images.swarmada.wiki/images/dbs-404-hyena-class-droid-bomber-squadron.webp",
    cost = 17,
    aliases = {"DBS-404 - Hyena-class Droid Bomber Squadron"}
})

tri = {
    diffuse =   CUSTOM_ASSETS.."squadrons/separatist/tri/base_diffuse.jpg",
    mesh =      CUSTOM_ASSETS.."squadrons/separatist/tri/ai_co_sw_model.obj",
    health = 3,
    move = 5,
    defense_tokens = {}}
--  Counter, Swarm, AI:Anti-squadron
Squadron:new(tri, SEPARATIST_SQUAD, {
	name = "Droid Tri-Fighter Squadron",
    front =     "https://images.swarmada.wiki/images/droid-tri-fighter-squadron.webp",
    cost = 11,
    aliases = {'Droid Tri-Fighter Squadrons', "Droid Tri-Fighter", "Tri-Fighter"}
})
tri.diffuse =   CUSTOM_ASSETS.."squadrons/separatist/tri/ace_diffuse.jpg"
tri.defense_tokens = {DEF_BRACE,DEF_SCATTER}
--  Counter, Swarm, AI:Anti-squadron
Squadron:new(tri, SEPARATIST_SQUAD, {
	name = "Phlac-Arphocc Prototypes",
    front =     "https://images.swarmada.wiki/images/phlac-arphocc-prototypes-droid-tri-fighter-squadron.webp",
    cost = 18,
    aliases = {"Phlac-Arphocc Prototype - Droid Tri-Fighter Squadron","Phlac-Arphocc Prototypes - Droid Tri-Fighter Squadron"}
})
--  Counter, Swarm, AI:Anti-squadron, snipe 3
Squadron:new(tri, SEPARATIST_SQUAD, {
	name = "DIS-T81",
    front =     "https://images.swarmada.wiki/images/dis-t81-droid-tri-fighter-squadron.webp",
    mesh =      CUSTOM_ASSETS.."squadrons/separatist/tri/ai_co_sn_sw_model.obj",
    cost = 17,
    aliases = {"DIS-T81 - Droid Tri-Fighter Squadron"}
})

belbullab = {
    diffuse =   CUSTOM_ASSETS.."squadrons/separatist/belbullab/base_diffuse.jpg",
    mesh =      CUSTOM_ASSETS.."squadrons/separatist/belbullab/re_sc_model.obj",
    health = 5,
    move = 4,
    defense_tokens = {}}
--  Relay, Screen
Squadron:new(belbullab, SEPARATIST_SQUAD, {
	name = "Belbullab-22 Starfighter Squadron",
    front =     "https://images.swarmada.wiki/images/belbullab-22-starfighter-squadron.webp",
    cost = 15,
    aliases = {'Belbullab-22 Starfighter Squadrons', "Belbullab-22 Starfighter", "Belbullab-22"}
})
--Relay, Screen
Squadron:new(belbullab, SEPARATIST_SQUAD, {
	name = "General Grievous",
    front =     "https://images.swarmada.wiki/images/general-grievous-belbullab-22-starfighter-squadron.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/separatist/belbullab/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 22,
    aliases = {'General Grievous - Belbullab-22 Starfighter Squadron'}
})
--Escort, Relay, Screen
Squadron:new(belbullab, SEPARATIST_SQUAD, {
	name = "Wat Tambor",
    front =     "https://images.swarmada.wiki/images/wat-tambor-belbullab-22-starfighter-squadron.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/separatist/belbullab/ace_diffuse.jpg",
    mesh =      CUSTOM_ASSETS.."squadrons/separatist/belbullab/es_re_sc_model.obj",
    defense_tokens = {DEF_BRACE,DEF_EVADE},
    cost = 18,
    aliases = {'Wat Tambor - Belbullab-22 Starfighter Squadron'}

})

Squadron:new(firespray, SEPARATIST_SQUAD, {
	name = "Jango Fett",
    front =     "https://images.swarmada.wiki/images/jango-fett-slave-i.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/empire/firespray/jango_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 22,
    aliases = {"Jango Fett - Modified Firespray-31", "Jango Fett - Slave I", "Jango Fett - Slave 1"}
})


-- CUSTOM CONTENT

REPUBLIC_L_SHIP = { back = CUSTOM_ASSETS .. "ships/republic/card_back.jpg", faction = "!Republic" }
REPUBLIC_L_SQUAD = { back = CUSTOM_ASSETS .. "squadrons/republic/card_back.jpg", faction = "!Republic" }
SEPARATIST_L_SHIP = { back = CUSTOM_ASSETS .. "ships/separatist/card_back.jpg", faction = "!Separatist" }
SEPARATIST_L_SQUAD = { back = CUSTOM_ASSETS .. "squadrons/separatist/card_back.jpg", faction = "!Separatist" }
EMPIRE_L_SHIP = { back = CUSTOM_ASSETS .. "ships/empire/card_back.jpg", faction = "!Empire" }
EMPIRE_L_SQUAD = { back = CUSTOM_ASSETS .. "squadrons/empire/card_back.jpg", faction = "!Empire" }
REBEL_L_SHIP = { back = CUSTOM_ASSETS .. "ships/rebel/card_back.jpg", faction = "!Rebellion" }
REBEL_L_SQUAD = { back = CUSTOM_ASSETS .. "squadrons/rebel/card_back.jpg", faction = "!Rebellion" }

SCUM_L_SHIP = { back = CUSTOM_ASSETS .. "scum_card_back.jpg", faction = "Scum" }
SCUM_L_SQUAD = { back = CUSTOM_ASSETS .. "scum_card_back.jpg", faction = "Scum" }

NR_L_SHIP = { back = CUSTOM_ASSETS .. "new_rep_back.jpg", faction = "New Republic" }
NR_L_SQUAD = { back = CUSTOM_ASSETS .. "new_rep_back.jpg", faction = "New Republic" }

FO_L_SHIP = { back = CUSTOM_ASSETS .. "scum_card_back.jpg", faction = "First Order" }
FO_L_SQUAD = { back = CUSTOM_ASSETS .. "scum_card_back.jpg", faction = "First Order" }

RESIST_L_SHIP = { back = CUSTOM_ASSETS .. "scum_card_back.jpg", faction = "Resistance" }
RESIST_L_SQUAD = { back = CUSTOM_ASSETS .. "scum_card_back.jpg", faction = "Resistance" }

COL_L_SHIP = { back = CUSTOM_ASSETS .. "ships/colonial/card_back.jpg", faction = "Colonial" }
COL_L_SQUAD = { back = CUSTOM_ASSETS .. "ships/colonial/card_back.jpg", faction = "Colonial" }
CYL_L_SHIP = { back = CUSTOM_ASSETS .. "ships/cylon/card_back.jpg", faction = "Cylon" }
CYL_L_SQUAD = { back = CUSTOM_ASSETS .. "ships/cylon/card_back.jpg", faction = "Cylon" }

UNSC_L_SHIP = { back = CUSTOM_ASSETS .. "ships/unsc/card_back.jpg", faction = "UNSC" }
UNSC_L_SQUAD = { back = CUSTOM_ASSETS .. "ships/unsc/card_back.jpg", faction = "UNSC" }
COV_L_SHIP = { back = CUSTOM_ASSETS .. "ships/covenant/back.jpg", faction = "Covenant" }
COV_L_SQUAD = { back = CUSTOM_ASSETS .. "ships/covenant/back.jpg", faction = "Covenant" }

PROXY_SHIP = { back = CUSTOM_ASSETS .. "card_back.jpg", faction = "!Proxy" }
PROXY_SQUAD = { back = CUSTOM_ASSETS .. "card_back.jpg", faction = "!Proxy" }


-- Armada Legacy (Old) Ships/Squadrons

-- Ship:new(SmallShip, REPUBLIC_L_SHIP, {
--     name = "IPV-2C Stealth Corvette [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/ipv-2c-stealth-corvette-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/republic/ipv2/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/republic/ipv2/ipv2-stealth-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/republic/ipv2/ruler.obj",
--     maneuver = { { "II" }, { "II", "I" }, { "II", "I", "II" }, { "I", "II", "I", "II" } },
--     defense_tokens = { DEF_REDIRECT, DEF_EVADE, DEF_EVADE },
--     shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
--     cost = 34,
--     aliases = { "IPV-2C Stealth Corvette [OldLegacy]" },
--     command = 1
-- })

-- Ship:new(SmallShip, REPUBLIC_L_SHIP, {
--     name = "IPV-2C Support Corvette [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/ipv-2c-support-corvette-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/republic/ipv2/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/republic/ipv2/ipv2-support-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/republic/ipv2/ruler.obj",
--     maneuver = { { "II" }, { "II", "I" }, { "II", "I", "II" }, { "I", "II", "I", "II" } },
--     defense_tokens = { DEF_REDIRECT, DEF_EVADE, DEF_EVADE },
--     shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
--     cost = 34,
--     aliases = { "IPV-2C Support Corvette [OldLegacy]" },
--     command = 1
-- })

-- eta2 = {
--     mesh = LEGACY_ASSETS .. "squadrons/republic/eta2/plain_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/eta2/eta2_red_texture.jpg",
--     health = 3,
--     move = 5,
--     defense_tokens = {}
-- }
-- Squadron:new(eta2, REPUBLIC_L_SQUAD, {
--     name = "ETA-2 Actis Squadron [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/eta-2-actis-squadron-old-legacy.jpg",
--     cost = 15,
--     aliases = { "ETA-2 Actis Squadron [OldLegacy]", "ETA-2", "ETA2" }
-- })
-- Squadron:new(eta2, REPUBLIC_L_SQUAD, {
--     name = "Anakin Skywalker (ETA-2) [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/anakin-skywalker-eta-2-actis-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/eta2/eta2_anakin_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 24,
--     aliases = { "Anakin Skywalker - ETA-2 Actis Squadron [OldLegacy]" }
-- })
-- Squadron:new(eta2, REPUBLIC_L_SQUAD, {
--     name = "Obi-Wan Kenobi (ETA-2) [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/obi-wan-kenobi-eta-2-actis-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/eta2/eta2_obiwan_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 24,
--     aliases = { "Obi-Wan Kenobi - ETA-2 Actis Squadron [OldLegacy]" }
-- })
-- Squadron:new(eta2, REPUBLIC_L_SQUAD, {
--     name = "Aayla Secura (ETA-2) [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/aayla-secura-eta-2-actis-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/eta2/eta2_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 23,
--     aliases = { "Aayla Secura - ETA-2 Actis Squadron [OldLegacy]" }
-- })
-- Squadron:new(eta2, REPUBLIC_L_SQUAD, {
--     name = "Shaak Ti (ETA-2) [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/shaak-ti-eta-2-actis-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/eta2/eta2_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 22,
--     aliases = { "Shaak Ti - ETA-2 Actis Squadron [OldLegacy]" }
-- })

-- clone_z95 = {
--     mesh = LEGACY_ASSETS .. "squadrons/republic/clone-z95/plain_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/clone-z95/cz95_red_texture.jpg",
--     health = 4,
--     move = 3,
--     defense_tokens = {}
-- }
-- Squadron:new(clone_z95, REPUBLIC_L_SQUAD, {
--     name = "Clone Z-95 Squadron [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/clone-z-95-squadron-old-legacy.jpg",
--     cost = 10,
--     aliases = { "Clone Z-95 Squadron [OldLegacy]", "Clone Z-95" }
-- })
-- Squadron:new(clone_z95, REPUBLIC_L_SQUAD, {
--     name = "Stub [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/stub-clone-z-95-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/clone-z95/cz95_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_EVADE },
--     cost = 15,
--     aliases = { "Stub - Clone Z-95 Squadron [OldLegacy]" }
-- })

-- laat_i_old = {
--     mesh = LEGACY_ASSETS .. "squadrons/republic/laati/plain_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/laati/laati_red_texture.jpg",
--     health = 6,
--     move = 2,
--     defense_tokens = {}
-- }
-- Squadron:new(laat_i_old, REPUBLIC_L_SQUAD, {
--     name = "LAAT/i Gunship [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/laat-i-gunship-old-legacy.jpg",
--     cost = 17,
--     aliases = { "LAAT/i Gunship [OldLegacy]", "LAAT/i" }
-- })
-- Squadron:new(laat_i_old, REPUBLIC_L_SQUAD, {
--     name = "Hawk [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/hawk-laat-i-gunship-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/republic/laati/laati_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 25,
--     aliases = { "Hawk -LAAT/i Gunship [OldLegacy]" }
-- })

-- g9_rigger_old = {
--     mesh = CUSTOM_ASSETS .. "squadrons/republic/g9-rigger/plain_mesh.obj",
--     diffuse = CUSTOM_ASSETS .. "squadrons/republic/g9-rigger/g9rigger_texture.jpg",
--     health = 7,
--     move = 2,
--     defense_tokens = {}
-- }
-- Squadron:new(g9_rigger_old, REPUBLIC_L_SQUAD, {
--     name = "G9 Rigger-class Freighter [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/g9-rigger-old-old-legacy.jpg",
--     cost = 13,
--     aliases = { "G9 Rigger-class Freighter [OldLegacy]" }
-- })
-- Squadron:new(g9_rigger_old, REPUBLIC_L_SQUAD, {
--     name = "Anakin Skywalker (G9) [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/anakin-skywalker-twilight-old-legacy.jpg",
--     diffuse = CUSTOM_ASSETS .. "squadrons/republic/g9-rigger/g9rigger_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE },
--     cost = 27,
--     aliases = { "Anakin Skywalker - G9 Rigger-class Freighter [OldLegacy]" }
-- })

-- Ship:new(SmallShip, SEPARATIST_L_SHIP, {
--     name = "Trident-class Assault Ships [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/trident-class-assault-ships-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/separatist/trident/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/separatist/trident/trident_a_texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/separatist/trident/ruler.obj",
--     maneuver = { { "II" }, { "I", "I" }, { "-", "II", "I" } },
--     defense_tokens = { DEF_SCATTER, DEF_EVADE },
--     shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
--     cost = 30,
--     aliases = { "Trident Assault Ships [OldLegacy]" },
--     command = 1
-- })

-- Ship:new(SmallShip, SEPARATIST_L_SHIP, {
--     name = "Trident-class Assault Carriers [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/trident-class-assault-carriers-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/separatist/trident/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/separatist/trident/trident_c_texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/separatist/trident/ruler.obj",
--     maneuver = { { "II" }, { "I", "I" }, { "-", "II", "I" } },
--     defense_tokens = { DEF_SCATTER, DEF_EVADE },
--     shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
--     cost = 32,
--     aliases = { "Trident Assault Carriers [OldLegacy]" },
--     command = 1
-- })

-- Ship:new(LargeShip, SEPARATIST_L_SHIP, {
--     name = "Lucrehulk-class Battleship [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/lucrehulk-class-battleship-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/separatist/lucrehulk/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/separatist/lucrehulk/lucrehulk-bs-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/separatist/lucrehulk/ruler.obj",
--     maneuver = { { "-" }, { "I", "-" } },
--     defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_BRACE },
--     shields = { 5, 5, 5, 3 }, -- Front, left, right, rear
--     cost = 144,
--     aliases = {"Lucrehulk-class Battleship [OldLegacy]", "Lucrehulk Battleship [OldLegacy]" },
--     command = 4
-- })

-- Ship:new(LargeShip, SEPARATIST_L_SHIP, {
--     name = "Lucrehulk-class Droid Control Ship [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/lucrehulk-class-droid-control-ship-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/separatist/lucrehulk/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/separatist/lucrehulk/lucrehulk-dcs-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/separatist/lucrehulk/ruler.obj",
--     maneuver = { { "-" }, { "I", "-" } },
--     defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_BRACE },
--     shields = { 5, 5, 5, 3 }, -- Front, left, right, rear
--     cost = 136,
--     aliases = {"Lucrehulk-class Droid Control Ship [OldLegacy]", "Lucrehulk Droid Control [OldLegacy]" },
--     command = 4
-- })

-- nantex = {
--     mesh = LEGACY_ASSETS .. "squadrons/separatist/nantex/plain_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/nantex/nantex_texture.jpg",
--     health = 4,
--     move = 4,
--     defense_tokens = {}
-- }
-- Squadron:new(nantex, SEPARATIST_L_SQUAD, {
--     name = "Nantex Starfighter Squadron [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/nantex-starfighter-squadron-old-legacy.jpg",
--     cost = 11,
--     aliases = { "Nantex Starfighter Squadron [OldLegacy]" }
-- })
-- Squadron:new(nantex, SEPARATIST_L_SQUAD, {
--     name = "Sun Fac [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/sun-fac-nantex-starfighter-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/nantex/nantex_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 19,
--     aliases = { "Sun Fac - Nantex Starfighter Squadron [OldLegacy]" }
-- })
-- Squadron:new(nantex, SEPARATIST_L_SQUAD, {
--     name = "Gorgol [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/gorgol-nantex-starfighter-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/nantex/nantex_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 16,
--     aliases = { "Gorgol - Nantex Starfighter Squadron [OldLegacy]" }
-- })

-- hmp_gunship_old = {
--     mesh = LEGACY_ASSETS .. "squadrons/separatist/hmp/plain_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/hmp/hmp_texture.jpg",
--     health = 5,
--     move = 3,
--     defense_tokens = {}
-- }
-- Squadron:new(hmp_gunship_old, SEPARATIST_L_SQUAD, {
--     name = "HMP Droid Gunship [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/hmp-droid-gunship-old-legacy.jpg",
--     cost = 16,
--     aliases = { "HMP Droid Gunship [OldLegacy]" }
-- })
-- Squadron:new(hmp_gunship_old, SEPARATIST_L_SQUAD, {
--     name = "Geonosian Prototype [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/geonosian-prototype-hmp-droid-gunship-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/hmp/hmp_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 22,
--     aliases = { "Geonosian Prototype - HMP Droid Gunship [OldLegacy]" }
-- })
-- Squadron:new(hmp_gunship, SEPARATIST_L_SQUAD, {
--     name = "DGS-047 [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/dgs-047-hmp-droid-gunship-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/hmp/hmp_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 24,
--     aliases = { "DGS-047 - HMP Droid Gunship [OldLegacy]" }
-- })

-- sith_infil = {
--     mesh = LEGACY_ASSETS .. "squadrons/separatist/sith-infil/plain_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/sith-infil/sithinfil_texture.jpg",
--     health = 6,
--     move = 3,
--     defense_tokens = {}
-- }
-- Squadron:new(sith_infil, SEPARATIST_L_SQUAD, {
--     name = "Sith Infiltrator [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/sith-infiltrator-scimitar-old-legacy.jpg",
--     cost = 17,
--     aliases = { "Sith Infiltrator [OldLegacy]" }
-- })
-- Squadron:new(sith_infil, SEPARATIST_L_SQUAD, {
--     name = "Count Dooku [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/count-dooku-scimitar-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/sith-infil/sithinfil_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 25,
--     aliases = { "Count Dooku - Sith Infiltrator [OldLegacy]" }
-- })

-- rogue_fighter = {
--     mesh = LEGACY_ASSETS .. "squadrons/separatist/rogue/plain_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/rogue/rogue_texture.jpg",
--     health = 5,
--     move = 4,
--     defense_tokens = {}
-- }
-- Squadron:new(rogue_fighter, SEPARATIST_L_SQUAD, {
--     name = "Rogue Starfighter Squadron [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/rogue-class-starfighter-squadron-old-legacy.jpg",
--     cost = 15,
--     aliases = { "Rogue Starfighter Squadron [OldLegacy]" }
-- })
-- Squadron:new(rogue_fighter, SEPARATIST_L_SQUAD, {
--     name = "Magnaguard Protectors [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/magnaguard-protectors-rogue-class-starfighter-squadron-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/rogue/rogue_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 21,
--     aliases = { "Magnaguard Protectors - Rogue Starfighter Squadron [OldLegacy]" }
-- })
-- Squadron:new(rogue_fighter, SEPARATIST_L_SQUAD, {
--     name = "Cad Bane [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/cad-bane-xanadu-blood-old-legacy.jpg",
--     diffuse = LEGACY_ASSETS .. "squadrons/separatist/rogue/rogue_ace_texture.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 22,
--     aliases = { "Cad Bane - Rogue Starfighter Squadron [OldLegacy]" }
-- })

-- Ship:new(MediumShip, EMPIRE_L_SHIP, {
--     name = "Dreadnaught-class Imperial Refit [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/dreadnaught-class-imperial-refit-old-legacy.jpg",
--     mesh = CUSTOM_ASSETS .. "ships/empire/dread/mesh.obj",
--     diffuse = CUSTOM_ASSETS .. "ships/empire/dread/dread_imp_texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/empire/dread/ruler.obj",
--     maneuver = { { "I" }, { "I", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
--     shields = { 3, 3, 3, 1 }, -- Front, left, right, rear
--     cost = 64,
--     aliases = { "Dreadnaught Imperial Refit [OldLegacy]" },
--     command = 3
-- })

-- Ship:new(MediumShip, EMPIRE_L_SHIP, {
--     name = "Dreadnaught-class Katana Refit [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/dreadnaught-class-katana-refit-old-legacy.jpg",
--     mesh = CUSTOM_ASSETS .. "ships/empire/dread/mesh.obj",
--     diffuse = CUSTOM_ASSETS .. "ships/empire/dread/dread_katana_texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/empire/dread/ruler.obj",
--     maneuver = { { "I" }, { "I", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
--     shields = { 3, 3, 3, 1 }, -- Front, left, right, rear
--     cost = 62,
--     aliases = { "Dreadnaught Katana Refit [OldLegacy]" },
--     command = 3
-- })

-- Ship:new(LargeShip, EMPIRE_L_SHIP, {
--     name = "Interdictor-class Star Destroyer [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/interdictor-class-star-destroyer-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/empire/interdictor-sd/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/empire/interdictor-sd/interdictorsd-sd-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/empire/interdictor-sd/ruler.obj",
--     maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT },
--     shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
--     cost = 110,
--     aliases = { "Interdictor Star Destroyer [OldLegacy]" },
--     command = 3
-- })

-- Ship:new(LargeShip, EMPIRE_L_SHIP, {
--     name = "Interdictor-class Prototype [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/interdictor-class-prototype-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/empire/interdictor-sd/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/empire/interdictor-sd/interdictorsd-proto-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/empire/interdictor-sd/ruler.obj",
--     maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT },
--     shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
--     cost = 100,
--     aliases = { "Interdictor Prototype [OldLegacy]" },
--     command = 3
-- })

-- Squadron:new(TIE_ADV, EMPIRE_L_SQUAD, {
--     name = "Maarek Stele (TIE/x1) [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/maarek-stele-tie-advanced-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/empire/adv/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 18,
--     aliases = { "Maarek Stele - TIE Advanced Squadron [OldLegacy]" }
-- })

-- Squadron:new(TIE_FIG, EMPIRE_L_SQUAD, {
--     name = "Iden Versio [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/iden-versio-tie-fighter-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/empire/tie/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 17,
--     aliases = { "Iden Versio - TIE Fighter Squadron [OldLegacy]" }
-- })

-- Squadron:new(TIE_BOM, EMPIRE_L_SQUAD, {
--     name = "Tomax Bren [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/tomax-bren-tie-bomber-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/empire/bom/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 16,
--     aliases = { "Tomax Bren - TIE Bomber Squadron [OldLegacy]" }
-- })

-- Squadron:new(TIE_INT, EMPIRE_L_SQUAD, {
--     name = "Turr Phennir [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/turr-phennir-tie-interceptor-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/empire/int/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 18,
--     aliases = { "Turr Phennir - TIE Interceptor Squadron [OldLegacy]" }
-- })

-- Ship:new(MediumShip, REBEL_L_SHIP, {
--     name = "Assault Frigate Mark I A [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/assault-frigate-mark-i-a-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/rebel/afm1/afm1a_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/rebel/afm1/afm1_a_texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/rebel/afm1/ruler.obj",
--     maneuver = { { "II" }, { "I", "I" }, { "I", "I", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_SALVO, DEF_EVADE, DEF_BRACE },
--     shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
--     cost = 72,
--     aliases = { "Assault Frigate Mark I A [OldLegacy]", "Assault Frig. Mk.I A [OldLegacy]" },
--     command = 2
-- })

-- Ship:new(MediumShip, REBEL_L_SHIP, {
--     name = "Assault Frigate Mark I B [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/assault-frigate-mark-i-b-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/rebel/afm1/afm1b_mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/rebel/afm1/afm1_b_texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/rebel/afm1/ruler.obj",
--     maneuver = { { "II" }, { "I", "I" }, { "I", "I", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_SALVO, DEF_EVADE, DEF_BRACE },
--     shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
--     cost = 68,
--     aliases = { "Assault Frigate Mark I B [OldLegacy]", "Assault Frig. Mk.I B [OldLegacy]" },
--     command = 2
-- })

-- Ship:new(LargeShip, REBEL_L_SHIP, {
--     name = "MC80B Command Cruiser [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/mc80b-command-cruiser-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/rebel/mc80b/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/rebel/mc80b/mc80b-command-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/rebel/mc80b/ruler.obj",
--     maneuver = { { "I" }, { "I", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT },
--     shields = { 4, 4, 4, 3 }, -- Front, left, right, rear
--     cost = 110,
--     aliases = { "MC80B Command Cruiser [OldLegacy]", "Command Cruiser [OldLegacy]" },
--     command = 3
-- })

-- Ship:new(LargeShip, REBEL_L_SHIP, {
--     name = "MC80B Heavy Cruiser [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/ships/mc80b-heavy-cruiser-old-legacy.jpg",
--     mesh = LEGACY_ASSETS .. "ships/rebel/mc80b/mesh.obj",
--     diffuse = LEGACY_ASSETS .. "ships/rebel/mc80b/mc80b-heavy-texture.jpg",
--     ruler = LEGACY_ASSETS .. "ships/rebel/mc80b/ruler.obj",
--     maneuver = { { "I" }, { "I", "I" } },
--     defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT },
--     shields = { 4, 4, 4, 3 }, -- Front, left, right, rear
--     cost = 114,
--     aliases = { "MC80B Heavy Cruiser [OldLegacy]", "Heavy Cruiser [OldLegacy]" },
--     command = 3
-- })

-- Squadron:new(awing, REBEL_L_SQUAD, {
--     name = "Arvel Crynyo [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/arvel-crynyd-a-wing-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/rebel/awing/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_SCATTER },
--     cost = 16,
--     aliases = { "Arvel Crynyo - A-wing Squadron [OldLegacy]" }
-- })

-- Squadron:new(bwing, REBEL_L_SQUAD, {
--     name = "Braylen Stramm [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/braylen-stramm-b-wing-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/rebel/bwing/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 19,
--     aliases = { "Braylen Stramm - B-wing Squadron [OldLegacy]" }
-- })

-- Squadron:new(xwing, REBEL_L_SQUAD, {
--     name = "Corran Horn (X-Wing) [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/corran-horn-x-wing-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/rebel/xwing/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 20,
--     aliases = { "Corran Horn - X-wing Squadron [OldLegacy]" }
-- })

-- Squadron:new(ywing, REBEL_L_SQUAD, {
--     name = "Horton Salm [OldLegacy]",
--     front = CUSTOM_ASSETS .. "cards/.oldlegacy/squadrons/horton-salm-y-wing-squadron-old-legacy.jpg",
--     --mesh = LEGACY_ASSETS..".obj",
--     diffuse = LEGACY_ASSETS .. "squadrons/rebel/ywing/ace_diffuse.jpg",
--     defense_tokens = { DEF_BRACE, DEF_BRACE },
--     cost = 18,
--     aliases = { "Horton Salm - Y-wing Squadron [OldLegacy]" }
-- })



----------armada Nexus ships
Ship:new(ShortHugeShip, SEPARATIST_L_SHIP, {
    name = "Subjugator-class Prototype",
    front = "https://images.swarmada.wiki/images/subjugator-class-prototype-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/separatist/subjugator/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/subjugator/diffuse_proto.jpg",
    ruler = CUSTOM_ASSETS .. "ships/separatist/subjugator/ruler.obj",
    maneuver = { { "I" }, { "-", "I" } },
    defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_REDIRECT, DEF_SALVO, DEF_SALVO },
    shields = { 5, 3, 3, 2, 4, 4 }, --Front, back-left, back-right, rear, front-left, front-right
    cost = 210,
    aliases = { "Subjugator-class Prototype [Nexus]" },
    command = 4
})
Ship:new(ShortHugeShip, SEPARATIST_L_SHIP, {
    name = "Subjugator-class Heavy Cruiser",
    front = "https://images.swarmada.wiki/images/subjugator-class-heavy-cruiser-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/separatist/subjugator/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/subjugator/diffuse_heavy.jpg",
    ruler = CUSTOM_ASSETS .. "ships/separatist/subjugator/ion_ruler.obj",
    maneuver = { { "I" }, { "-", "I" } },
    defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_REDIRECT, DEF_SALVO, DEF_SALVO },
    shields = { 5, 3, 3, 2, 4, 4 }, --Front, back-left, back-right, rear, front-left, front-right
    cost = 195,
    aliases = { "Subjugator-class Heavy Cruiser [Nexus]" },
    command = 4
})
Ship:new(ShortHugeShip, SEPARATIST_L_SHIP, {
    name = "Subjugator-class Testbed",
    front = "https://images.swarmada.wiki/images/subjugator-class-testbed-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/separatist/subjugator/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/subjugator/diffuse_testbed.jpg",
    ruler = CUSTOM_ASSETS .. "ships/separatist/subjugator/beam_ruler.obj",
    maneuver = { { "I" }, { "-", "I" } },
    defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_REDIRECT, DEF_SALVO, DEF_SALVO },
    shields = { 5, 3, 3, 2, 4, 4 }, --Front, back-left, back-right, rear, front-left, front-right
    cost = 190,
    aliases = { "Subjugator-class Testbed [Nexus]" },
    command = 4
})

Ship:new(WideHugeShip, SEPARATIST_L_SHIP, {
    name = "Lucrehulk-class Droid Control Ship (WideHuge)",
    front = "https://images.swarmada.wiki/images/lucrehulk-class-droid-control-ship-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/ruler.obj",
    maneuver = { { "-" }, { "-", "-" } },
    defense_tokens = { DEF_REDIRECT, DEF_REDIRECT, DEF_BRACE, DEF_BRACE, DEF_CONTAIN },
    shields = { 3, 4, 4, 3, 4, 4 }, --Front, back-left, back-right, rear, front-left, front-right
    cost = 165,
    aliases = { "Lucrehulk-class Droid Control Ship [Nexus]", "Lucrehulk-class Droid Control Ship [Naboo]" },
    command = 4
})
Ship:new(WideHugeShip, SEPARATIST_L_SHIP, {
    name = "Lucrehulk-class Battleship (WideHuge)",
    front = "https://images.swarmada.wiki/images/lucrehulk-class-battleship-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/ruler.obj",
    maneuver = { { "-" }, { "-", "-" } },
    defense_tokens = { DEF_REDIRECT, DEF_REDIRECT, DEF_BRACE, DEF_BRACE, DEF_CONTAIN },
    shields = { 3, 4, 4, 3, 4, 4 }, --Front, back-left, back-right, rear, front-left, front-right
    cost = 170,
    aliases = { "Lucrehulk-class Battleship [Nexus]" },
    command = 4
})

Ship:new(LargeShip, SEPARATIST_L_SHIP, {
    name = "DH-Omni Supply Vessel",
    front = "https://images.swarmada.wiki/images/dh-omni-supply-vessel-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/separatist/dh-omni/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/dh-omni/diffuse_dhomni_supply.webp",
    ruler = CUSTOM_ASSETS .. "ships/separatist/dh-omni/ruler.obj",
    maneuver = { { "II" }, { "-", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_REDIRECT, DEF_REDIRECT, DEF_BRACE },
    shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
    cost = 80,
    aliases = { "DH-Omni Supply Vessel [Nexus]" },
    command = 3
})
Ship:new(LargeShip, SEPARATIST_L_SHIP, {
    name = "DH-Omni Command Vessel",
    front = "https://images.swarmada.wiki/images/dh-omni-command-vessel-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/separatist/dh-omni/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/dh-omni/diffuse_dhomni_command.webp",
    ruler = CUSTOM_ASSETS .. "ships/separatist/dh-omni/ruler.obj",
    maneuver = { { "II" }, { "-", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_REDIRECT, DEF_REDIRECT, DEF_BRACE },
    shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
    cost = 86,
    aliases = { "DH-Omni Command Vessel [Nexus]" },
    command = 3
})

Ship:new(MediumShip, REPUBLIC_L_SHIP, {
    name = "Dreadnaught-class Heavy Cruiser",
    front = "https://images.swarmada.wiki/images/dreadnaught-class-heavy-cruiser-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/republic/dread_gar/dread-gar-heavy-diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
    maneuver = { { "I" }, { "I", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
    shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
    cost = 62,
    aliases = { "Dreadnaught-class Heavy Cruiser [Nexus]" },
    command = 3
})
Ship:new(MediumShip, REPUBLIC_L_SHIP, {
    name = "Dreadnaught-class Judicial Cruiser",
    front = "https://images.swarmada.wiki/images/dreadnaught-class-judicial-cruiser-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/republic/dread_gar/dread-gar-judicial-diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
    maneuver = { { "I" }, { "I", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
    shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
    cost = 63,
    aliases = { "Dreadnaught-class Judicial Cruiser [Nexus]" },
    command = 3
})

Ship:new(MediumShip, REBEL_L_SHIP, {
    name = "MC40a Light Cruiser",
    front = "https://images.swarmada.wiki/images/mc40a-light-cruiser-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/rebel/mc40a/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/rebel/mc40a/mc40a_light_diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/rebel/mc40a/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT },
    shields = { 4, 2, 2, 2 }, -- Front, left, right, rear
    cost = 68,
    aliases = { "MC40a Light Cruiser [Nexus]" },
    command = 3
})
Ship:new(MediumShip, REBEL_L_SHIP, {
    name = "MC40a Escort Carrier",
    front = "https://images.swarmada.wiki/images/mc40a-escort-carrier-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/rebel/mc40a/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/rebel/mc40a/mc40a_escort_diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/rebel/mc40a/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT },
    shields = { 4, 2, 2, 2 }, -- Front, left, right, rear
    cost = 66,
    aliases = { "MC40a Escort Carrier [Nexus]" },
    command = 3
})

Ship:new(MediumShip, REBEL_L_SHIP, {
    name = "Modified Quasar Fire-class",
    front = "https://images.swarmada.wiki/images/modified-quasar-fire-class-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/empire/quasar/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/rebel/reb_quasar/rebel_II_diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/rebel/reb_quasar/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "-", "I", "I" } },
    defense_tokens = { DEF_BRACE, DEF_REDIRECT },
    shields = { 2, 2, 2, 1 },
    cost = 58,
    aliases = { "Rebel Quasar", "Modified Quasar Fire-class [Nexus]" },
    command = 2
})

Ship:new(SmallShip, EMPIRE_L_SHIP, {
    name = "Lancer-class Escort Frigate",
    front = "https://images.swarmada.wiki/images/lancer-class-escort-frigate-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/empire/lancer/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/empire/lancer/lancer-escort-texture.jpg",
    ruler = CUSTOM_ASSETS .. "ships/empire/lancer/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "-", "I", "I" } },
    defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_REDIRECT },
    shields = { 2, 2, 2, 2 }, -- Front, left, right, rear
    cost = 45,
    aliases = { "Lancer-class Escort Frigate [Nexus]" },
    command = 1
})
-- Ship:new(SmallShip, EMPIRE_L_SHIP, {
--     name = "Lancer-class Light Frigate",
--     front = CUSTOM_ASSETS .. "ships/empire/lancer/lancer-light.jpg",
--     mesh = CUSTOM_ASSETS .. "ships/empire/lancer/mesh.obj",
--     diffuse = CUSTOM_ASSETS .. "ships/empire/lancer/lancer-light-texture.jpg",
--     ruler = CUSTOM_ASSETS .. "ships/empire/lancer/ruler.obj",
--     maneuver = { { "I" }, { "I", "I" }, { "-", "I", "I" } },
--     defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_REDIRECT },
--     shields = { 2, 2, 2, 2 }, -- Front, left, right, rear
--     cost = 45,
--     aliases = { "Lancer-class Light Frigate [Nexus]" },
--     command = 1
-- })

-------- non-approved un-approved un-official Nexus ships and squadrons


Ship:new(MediumShip, SEPARATIST_L_SHIP, {
    name = "Sabaoth-class Destroyer",
    front = CUSTOM_ASSETS .. "ships/separatist/sabaoth/sabaoth_dest_card.jpg",
    mesh = CUSTOM_ASSETS .. "ships/separatist/sabaoth/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/sabaoth/diffuse_dest_sabaoth.jpg",
    ruler = CUSTOM_ASSETS .. "ships/separatist/sabaoth/ruler.obj",
    maneuver = { { "I" }, { "I", "II" }, { "-", "I", "I" } },
    defense_tokens = { DEF_SALVO, DEF_CONTAIN, DEF_BRACE, DEF_CONTAIN },
    shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
    cost = 73,
    command = 2,
    aliases = { "Sabaoth-class Destroyer [Nexus]" }
})
Ship:new(MediumShip, SEPARATIST_L_SHIP, {
    name = "Sabaoth-class Light Carrier",
    front = CUSTOM_ASSETS .. "ships/separatist/sabaoth/sabaoth_carrier_card.jpg",
    mesh = CUSTOM_ASSETS .. "ships/separatist/sabaoth/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/separatist/sabaoth/diffuse_carrier_sabaoth.jpg",
    ruler = CUSTOM_ASSETS .. "ships/separatist/sabaoth/ruler.obj",
    maneuver = { { "I" }, { "I", "II" }, { "-", "I", "I" } },
    defense_tokens = { DEF_SALVO, DEF_CONTAIN, DEF_BRACE, DEF_CONTAIN },
    shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
    cost = 70,
    command = 2,
    aliases = { "Sabaoth-class Light Carrier [Nexus]" }
})

Ship:new(LargeShip, REPUBLIC_L_SHIP, {
    name = "Rothana I-class Destroyer",
    front = CUSTOM_ASSETS .. "ships/republic/rothana/rothana_i.jpg",
    mesh = CUSTOM_ASSETS .. "ships/republic/rothana/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/republic/rothana/rothana_diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/republic/rothana/ruler.obj",
    maneuver = { { "I" }, { "I", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_SALVO, DEF_BRACE, DEF_REDIRECT },
    shields = { 5, 4, 4, 3 }, -- Front, left, right, rear
    cost = 125,
    command = 3,
    aliases = { "Rothana I-class Destroyer [Nexus]" }
})

Ship:new(LargeShip, REPUBLIC_L_SHIP, {
    name = "Rothana II-class Destroyer",
    front = CUSTOM_ASSETS .. "ships/republic/rothana/rothana_ii.jpg",
    mesh = CUSTOM_ASSETS .. "ships/republic/rothana/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/republic/rothana/rothana_diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/republic/rothana/ruler.obj",
    maneuver = { { "I" }, { "I", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_SALVO, DEF_BRACE, DEF_REDIRECT },
    shields = { 5, 4, 4, 3 }, -- Front, left, right, rear
    cost = 130,
    command = 3,
    aliases = { "Rothana II-class Destroyer [Nexus]" }
})

-- Ship:new(WideHugeShip, SEPARATIST_L_SHIP, {
--     name = "Lucrehulk-class Droid Control Ship (WideHuge)",
--     front = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/lucrehulk-naboo-card.jpg",
--     mesh = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/mesh.obj",
--     diffuse = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/diffuse.jpg",
--     ruler = CUSTOM_ASSETS .. "ships/separatist/lucrehulk/ruler.obj",
--     maneuver = { { "-" }, { "-", "-" } },
--     defense_tokens = { DEF_REDIRECT, DEF_REDIRECT, DEF_BRACE, DEF_BRACE, DEF_SALVO },
--     shields = { 3, 4, 4, 3, 4, 4 }, --Front, back-left, back-right, rear, front-left, front-right
--     cost = 175,
--     aliases = { "Lucrehulk-class Droid Control Ship [Nexus]", "Lucrehulk-class Droid Control Ship [Naboo]" },
--     command = 4
-- })

Ship:new(MegaWideHugeShip, FO_L_SHIP, {
    name = "Mega-class Star Dreadnought (MegaWideHuge)",
    front = CUSTOM_ASSETS .. "ships/first_order/supremacy/mega-card.jpg",
    mesh = CUSTOM_ASSETS .. "ships/first_order/supremacy/mesh.obj", --TODO
    diffuse = CUSTOM_ASSETS .. "ships/first_order/supremacy/diffuse.jpg", --TODO
    ruler = CUSTOM_ASSETS .. "ships/first_order/supremacy/ruler.obj", 
    maneuver = { { "-" }},
    defense_tokens = { DEF_CONTAIN, DEF_CONTAIN, DEF_REDIRECT, DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
    shields = { 6, 4, 4, 2, 6, 6 }, --Front, back-left, back-right, rear, front-left, front-right
    cost = 411,
    aliases = { "Mega-class Star Dreadnought [Nexus]" },
    command = 4
})

-- Armada Nexus squadrons
    --tie brute
    tie_brute = {
        mesh = CUSTOM_ASSETS .. "squadrons/empire/brute/mesh.obj",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(tie_brute, EMPIRE_L_SQUAD, {
        name = "TIE Brute",
        diffuse = CUSTOM_ASSETS .. "squadrons/empire/brute/brute_base_diffuse.webp",
        front = "https://images.swarmada.wiki/images/tie-brute-nexus.webp",
        cost = 11,
        aliases = { "TIE Brute [Nexus]" }
    })

    --alpha starwing
    alpha_sw = {
        mesh = CUSTOM_ASSETS .. "squadrons/empire/alpha_sw/mesh.obj",
        health = 5,
        move = 3,
        defense_tokens = {}
    }
    Squadron:new(alpha_sw, EMPIRE_L_SQUAD, {
        name = "Alpha-class Star Wing Squadron",
        front = "https://images.swarmada.wiki/images/alpha-class-star-wing-squadron-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/empire/alpha_sw/diffuse.jpg",
        cost = 14,
        aliases = { "Alpha-class Star Wing Squadron [Nexus]" }
    })
    Squadron:new(alpha_sw, EMPIRE_L_SQUAD, {
        name = "Lieutenant Karsabi",
        front = "https://images.swarmada.wiki/images/karsabi-alpha-class-star-wing-squadron-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/empire/alpha_sw/diffuse_ace.jpg",
        defense_tokens = { DEF_BRACE, DEF_BRACE },
        cost = 19,
        aliases = { "Lieutenant Karsabi - Alpha-class Star Wing Squadron [Nexus]" }
    })
    Squadron:new(alpha_sw, EMPIRE_L_SQUAD, {
        name = "Rho Squadron",
        front = "https://images.swarmada.wiki/images/rho-squadron-alpha-class-star-wing-squadron-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/empire/alpha_sw/diffuse_ace.jpg",
        cost = 17,
        aliases = { "Rho Squadron - Alpha-class Star Wing Squadron [Nexus]" }
    })

    --tie adv v1
    adv_v1 = {
        mesh = CUSTOM_ASSETS .. "squadrons/empire/adv_v1/mesh.obj",
        health = 5,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(adv_v1, EMPIRE_L_SQUAD, {
        name = "The Grand Inquisitor",
        front =     "https://images.swarmada.wiki/images/the-grand-inquisitor-tie-advanced-v1-nexus.webp",
        diffuse =   CUSTOM_ASSETS.."squadrons/empire/adv_v1/v1_ace_diffuse.webp",
        defense_tokens = {DEF_BRACE,DEF_EVADE},
        cost = 15,
        aliases = {'The Grand Inquisitor - TIE Advanced V1 [Nexus]'}
    })
    Squadron:new(adv_v1, EMPIRE_L_SQUAD, {
        name = "Seventh Sister",
        front =     "https://images.swarmada.wiki/images/seventh-sister-tie-advanced-v1-nexus.webp",
        diffuse =   CUSTOM_ASSETS.."squadrons/empire/adv_v1/v1_ace_diffuse.webp",
        defense_tokens = {DEF_BRACE,DEF_EVADE},
        cost = 15,
        aliases = {'Seventh Sister - TIE Advanced V1 [Nexus]'}
    })

    --porax-38
    porax38 = {
        mesh = CUSTOM_ASSETS .. "squadrons/separatist/porax38/mesh.obj",
        health = 5,
        move = 3,
        defense_tokens = {}
    }
    Squadron:new(porax38, SEPARATIST_L_SQUAD, {
        name = "Porax-38 Squadron",
        front = "https://images.swarmada.wiki/images/porax-38-starfighter-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/separatist/porax38/diffuse.jpg",
        cost = 12,
        aliases = {"Porax-38 Starfighter [Nexus]", "Porax-38 Squadron [Nexus]" }
    })
    Squadron:new(porax38, SEPARATIST_L_SQUAD, {
        name = "IG-100 MagnaGuards",
        front = "https://images.swarmada.wiki/images/ig-100-magnaguards-porax-38-starfighter-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/separatist/porax38/diffuse_ace.jpg",
        cost = 14,
        aliases = { "IG-100 Magnaguards - IG-100 Magnaguards [Nexus]","IG-100 MagnaGuards - Porax-38 Squadron [Nexus]" }
    })
    Squadron:new(porax38, SEPARATIST_L_SQUAD, {
        name = "Cad Bane",
        front = "https://images.swarmada.wiki/images/cad-bane-xanadu-blood-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/separatist/porax38/diffuse_ace.jpg",
        cost = 20,
        defense_tokens = { DEF_SCATTER, DEF_BRACE },
        aliases = { "Cad Bane - Xanadu Blood [Nexus]" }
    })
    -- vwing
    vwing = {
        mesh = CUSTOM_ASSETS .. "squadrons/republic/vwing/mesh.obj",
        health = 3,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(vwing, REPUBLIC_L_SQUAD, {
        name = "V-wing Squadron",
        front = "https://images.swarmada.wiki/images/v-wing-squadron-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/republic/vwing/diffuse.jpg",
        cost = 10,
        aliases = { "V-wing Squadron [Nexus]" }
    })
    Squadron:new(vwing, REPUBLIC_L_SQUAD, {
        name = "Klick",
        front = "https://images.swarmada.wiki/images/klick-v-wing-squadron-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/republic/vwing/diffuse_ace.jpg",
        cost = 15,
        defense_tokens = { DEF_SCATTER, DEF_BRACE },
        aliases = { "Klick - V-wing Squadron [Nexus]" }
    })
    Squadron:new(vwing, REPUBLIC_L_SQUAD, {
        name = "Shadow Squadron",
        front = "https://images.swarmada.wiki/images/shadow-squadron-v-wing-squadron-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/republic/vwing/diffuse_ace.jpg",

        cost = 11,
        aliases = { "Shadow Squadron - V-wing Squadron [Nexus]" }
    })

    clone_z95 = {
        mesh = LEGACY_ASSETS .. "squadrons/republic/clone-z95/plain_mesh.obj",
        diffuse = LEGACY_ASSETS .. "squadrons/republic/clone-z95/cz95_red_texture.jpg",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(clone_z95, REPUBLIC_L_SQUAD, {
        name = "Clone Z-95 Squadron",
        front = "https://images.swarmada.wiki/images/clone-z-95-squadron-nexus.webp",
        cost = 12,
        aliases = { "Clone Z-95 Squadron [Nexus]" }
    })

    Squadron:new(g9_rigger, REPUBLIC_L_SQUAD, {
        name = "Quinlan Vos (G9 Rigger)",
        front = "https://images.swarmada.wiki/images/quinlan-vos-g9-rigger-class-freighter-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/republic/g9_rigger/diffuse_ace.jpg",
        defense_tokens = { DEF_BRACE },
        cost = 19,
        aliases = { "Quinlan Vos - G9 Rigger-class Freighter [Nexus]" }
    })

    -- uwing
    uwing = {
        mesh = CUSTOM_ASSETS .. "squadrons/rebel/uwing/mesh.obj",
        health = 5,
        move = 3,
        defense_tokens = {}
    }
    Squadron:new(uwing, REBEL_L_SQUAD, {
        name = "U-wing",
        front = "https://images.swarmada.wiki/images/u-wing-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/rebel/uwing/diffuse.jpg",
        cost = 11,
        aliases = { "U-wing [Nexus]" }
    })
    Squadron:new(uwing, REBEL_L_SQUAD, {
        name = "Cassian Andor",
        front = "https://images.swarmada.wiki/images/cassian-andor-u-wing-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/rebel/uwing/diffuse_ace.jpg",
        cost = 20,
        defense_tokens = { DEF_BRACE, DEF_BRACE },
        aliases = { "Cassian Andor - U-wing [Nexus]" }
    })
    Squadron:new(uwing, REBEL_L_SQUAD, {
        name = "Cavern Angel",
        front = "https://images.swarmada.wiki/images/cavern-angel-u-wing-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/rebel/uwing/diffuse_squad.jpg",
        cost = 11,
        aliases = { "Cavern Angel - U-wing [Nexus]" }
    })

    sheathipede = {
    mesh = CUSTOM_ASSETS.."squadrons/separatist/sheathipede/mesh.obj",
    diffuse = CUSTOM_ASSETS.."squadrons/separatist/sheathipede/diffuse.jpg",
    health = 5,
    defense_tokens = {}
}
Squadron:new(sheathipede, SEPARATIST_L_SQUAD, {
    name = "Sheathipede-class Shuttle",
    front = "https://images.swarmada.wiki/images/sheathipede-class-shuttle-nexus.webp",
    cost = 15,
    move = 2,
    aliases = {"Sheathipede Class Shuttle [Nexus]","Sheathipede-class Shuttle [Nexus]"}
})
Squadron:new(sheathipede, SEPARATIST_L_SQUAD, {
    name = "Kalani",
    front = "https://images.swarmada.wiki/images/kalani-sheathipede-class-shuttle-nexus.webp",
    diffuse = CUSTOM_ASSETS.."squadrons/separatist/sheathipede/diffuse_ace.jpg", 
    defense_tokens = {DEF_BRACE, DEF_BRACE},
    cost = 24,
    move = 3,
    aliases = {"Kalani - Sheathipede Class Shuttle [Nexus]","Kalani - Sheathipede-class Shuttle [Nexus]"}
})

nu_shuttle = {
    mesh = CUSTOM_ASSETS.."squadrons/republic/nu_shuttle/mesh.obj",
    diffuse = CUSTOM_ASSETS.."squadrons/republic/nu_shuttle/diffuse.jpg",
    health = 7,
    defense_tokens = {}
}
Squadron:new(nu_shuttle, REPUBLIC_L_SQUAD, {
    name = "Nu-class Transport Shuttle",
    front = "https://images.swarmada.wiki/images/nu-class-transport-shuttle-nexus.webp",
    cost = 15,
    move = 2,
    aliases = {"Nu-class Transport Shuttle [Nexus]"}
})
Squadron:new(nu_shuttle, REPUBLIC_L_SQUAD, {
    name = "Delta Squad",
    front = "https://images.swarmada.wiki/images/delta-squad-nu-class-transport-shuttle-nexus.webp",
    diffuse = CUSTOM_ASSETS.."squadrons/republic/nu_shuttle/diffuse_ace.jpg", 
    defense_tokens = {DEF_BRACE},
    cost = 23,
    move = 3,
    aliases = {"Delta Squad - Nu-class Transport Shuttle [Nexus]"}
})

Squadron:new(xwing, REBEL_L_SQUAD, {
    name = "Corran Horn (X-Wing)",
    front = "https://images.swarmada.wiki/images/corran-horn-x-wing-squadron-nexus.webp",
    diffuse = ASSETS_ROOT.."squadrons/rebel/xwing/ace_diffuse.jpg",
    defense_tokens = { DEF_BRACE, DEF_BRACE },
    cost = 19,
    aliases = { "Corran Horn - X-wing Squadron [Nexus]" }
})

    -- --non-approved un-approved un-official Nexus squadrons
    -- --cx dagger
    -- cx_dagger = {
    --     mesh = CUSTOM_ASSETS .. "squadrons/empire/cx_dagger/mesh.obj",
    --     diffuse = CUSTOM_ASSETS .. "squadrons/empire/cx_dagger/diffuse_cx.jpg",
    --     health = 5,
    --     move = 4,
    --     defense_tokens = {}
    -- }
    -- Squadron:new(cx_dagger, EMPIRE_L_SQUAD, {
    --     name = "CX Dagger Vessel",
    --     front = CUSTOM_ASSETS .. "squadrons/empire/cx_dagger/cx_card.jpg",
    --     cost = 15,
    --     aliases = { "CX Dagger Vessel [Nexus]" }
    -- })
    -- Squadron:new(cx_dagger, EMPIRE_L_SQUAD, {
    --     name = "CX-2",
    --     front = CUSTOM_ASSETS .. "squadrons/empire/cx_dagger/cx2_card.jpg",
    --     diffuse = CUSTOM_ASSETS .. "squadrons/empire/cx_dagger/diffuse_ace_cx.jpg",
    --     defense_tokens = { DEF_BRACE, DEF_EVADE },
    --     cost = 24,
    --     aliases = { "CX-2 - CX Dagger Vessel [Nexus]" }
    -- })

    --n1 naboo starfighter
    naboo_n1 = {
        mesh = CUSTOM_ASSETS .. "squadrons/republic/naboo_n1/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/republic/naboo_n1/naboon1-texture.jpg",
        health = 5,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(naboo_n1, REPUBLIC_L_SQUAD, {
        name = "Naboo N-1 Squadron",
        front = CUSTOM_ASSETS .. "cards/.nexus/naboo_n1.jpg",
        cost = 15,
        aliases = { "Naboo N-1 Squadron [Nexus]", "Naboo N-1 Squadron [Naboo]", "Naboo N-1 Squadron - [Naboo]", "Naboo N-1 Squadron - Naboo N-1 Squadron [Naboo]" }
    })
    -- Squadron:new(naboo_n1, REPUBLIC_L_SQUAD, {
    --     name = "Anakin Skywalker (N-1)",
    --     front = CUSTOM_ASSETS .. "squadrons/republic/naboo_n1/naboo_n1_nexus.jpg",
    --     diffuse = CUSTOM_ASSETS .. "squadrons/republic/naboo_n1/naboon1-ace-texture.jpg",
    --     cost = 15,
    --     aliases = { "Anakin Skywalker - Naboo N-1 Squadron [Nexus]" },
    --     defense_tokens = { DEF_BRACE, DEF_EVADE }
    --  })

----halo ships/squadrons
--unsc ships
--halcyon
Ship:new(MediumShip, UNSC_L_SHIP, {
    name = "Halcyon-class Light Cruiser",
    front = "https://images.swarmada.wiki/images/halcyon-class-light-cruiser-unsc-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/unsc/halcyon/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/unsc/halcyon/diffuse_light_halcyon.jpg",
    ruler = CUSTOM_ASSETS .. "ships/unsc/halcyon/ruler.obj",
    maneuver = { { "I" }, { "-", "I" }, { "-", "I", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_CONTAIN, DEF_BRACE, DEF_BRACE },
    shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
    cost = 78,
    command = 2,
    aliases = { "Halcyon-class Light Cruiser [Nexus]" }
})
Ship:new(MediumShip, UNSC_L_SHIP, {
    name = "Halcyon-class Battle Refit",
    front = "https://images.swarmada.wiki/images/halcyon-class-battle-cruiser-unsc-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/unsc/halcyon/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/unsc/halcyon/diffuse_refit_halcyon.jpg",
    ruler = CUSTOM_ASSETS .. "ships/unsc/halcyon/ruler.obj",
    maneuver = { { "I" }, { "-", "I" }, { "-", "I", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_CONTAIN, DEF_BRACE, DEF_BRACE },
    shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
    cost = 82,
    command = 2,
    aliases = { "Halcyon-class Battle Refit [Nexus]" }
})

-- paris heavy frigate
Ship:new(SmallShip, UNSC_L_SHIP, {
    name = "Paris-class Heavy Frigate",
    front = "https://images.swarmada.wiki/images/paris-class-heavy-frigate-unsc-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/unsc/paris/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/unsc/paris/diffuse_heavy_paris.jpg",
    ruler = CUSTOM_ASSETS .. "ships/unsc/paris/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "-", "II", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_EVADE, DEF_BRACE },
    shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
    cost = 59,
    command = 1,
    aliases = { "Paris-class Heavy Frigate [Nexus]" }
})
Ship:new(SmallShip, UNSC_L_SHIP, {
    name = "Paris-class Missile Frigate",
    front = "https://images.swarmada.wiki/images/paris-class-missile-frigate-unsc-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/unsc/paris/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/unsc/paris/diffuse_missile_paris.jpg",
    ruler = CUSTOM_ASSETS .. "ships/unsc/paris/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "-", "II", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_EVADE, DEF_BRACE },
    shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
    cost = 61,
    command = 1,
    aliases = { "Paris-class Missile Frigate [Nexus]" }
})

--stalwart
Ship:new(SmallShip, UNSC_L_SHIP, {
    name = "Stalwart-class Light Frigate",
    front = "https://images.swarmada.wiki/images/stalwart-class-light-frigate-unsc-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/unsc/stalwart/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/unsc/stalwart/diffuse_light_stalwart.jpg",
    ruler = CUSTOM_ASSETS .. "ships/unsc/stalwart/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "-", "II", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_EVADE, DEF_BRACE },
    shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
    cost = 53,
    command = 1,
    aliases = { "Stalwart-class Light Frigate [Nexus]" }
})
Ship:new(SmallShip, UNSC_L_SHIP, {
    name = "Stalwart-class Escort Frigate",
    front = "https://images.swarmada.wiki/images/stalwart-class-escort-frigate-unsc-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/unsc/stalwart/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/unsc/stalwart/diffuse_escort_stalwart.jpg",
    ruler = CUSTOM_ASSETS .. "ships/unsc/stalwart/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "-", "II", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_EVADE, DEF_BRACE },
    shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
    cost = 49,
    command = 1,
    aliases = { "Stalwart-class Escort Frigate [Nexus]" }
})

--unsc squadrons
--longsword fighter
ls_fighter = {
    mesh = CUSTOM_ASSETS .. "squadrons/unsc/longsword/fighter_mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/unsc/longsword/diffuse_ls_fighter.jpg",
    health = 6,
    move = 3,
    defense_tokens = {}
}
Squadron:new(ls_fighter, UNSC_L_SQUAD, {
    name = "Longsword Fighter Squadron",
    front = "https://images.swarmada.wiki/images/longsword-fighter-squadron-unsc-nexus.webp",
    cost = 15,
    aliases = { "Longsword Fighter Squadron [Nexus]" }
})
Squadron:new(ls_fighter, UNSC_L_SQUAD, {
    name = "Knife 26",
    front = "https://images.swarmada.wiki/images/knife-26-longsword-fighter-squadron-unsc-nexus.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/unsc/longsword/diffuse_ls_ace_fighter.jpg",
    defense_tokens = { DEF_BRACE, DEF_EVADE },
    cost = 21,
    aliases = { "Knife 26 - Longsword Fighter Squadron [Nexus]" }
})

--longsword bomber
ls_bomber = {
    mesh = CUSTOM_ASSETS .. "squadrons/unsc/longsword/bomber_mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/unsc/longsword/diffuse_ls_bomber.jpg",
    health = 7,
    move = 2,
    defense_tokens = {}
}
Squadron:new(ls_bomber, UNSC_L_SQUAD, {
    name = "Longsword Bomber Squadron",
    front = "https://images.swarmada.wiki/images/longsword-bomber-squadron-unsc-nexus.webp",
    cost = 17,
    aliases = { "Longsword Bomber Squadron [Nexus]" }
})
Squadron:new(ls_bomber, UNSC_L_SQUAD, {
    name = "Master Chief",
    front = "https://images.swarmada.wiki/images/master-chief-longsword-bomber-squadron-unsc-nexus.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/unsc/longsword/diffuse_ls_ace_bomber.jpg",
    defense_tokens = { DEF_BRACE, DEF_BRACE },
    cost = 21,
    aliases = { "Master Chief - Longsword Bomber Squadron [Nexus]" }
})

--covenant ships
--ccs
Ship:new(LargeShip, COV_L_SHIP, {
    name = "CCS-class Battle Cruiser",
    front = "https://images.swarmada.wiki/images/ccs-battle-halo-legends.webp",
    mesh = CUSTOM_ASSETS .. "ships/covenant/ccs/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/covenant/ccs/diffuse_battle_ccs.jpg",
    ruler = CUSTOM_ASSETS .. "ships/covenant/ccs/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_SALVO, DEF_BRACE, DEF_REDIRECT },
    shields = { 3, 4, 4, 3 }, -- Front, left, right, rear
    cost = 115,
    command = 3,
    aliases = { "CCS-class Battle Cruiser [Nexus]" }
})
Ship:new(LargeShip, COV_L_SHIP, {
    name = "CCS-class Command Cruiser",
    front = "https://images.swarmada.wiki/images/ccs-command-halo-legends.webp",
    mesh = CUSTOM_ASSETS .. "ships/covenant/ccs/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/covenant/ccs/diffuse_command_ccs.jpg",
    ruler = CUSTOM_ASSETS .. "ships/covenant/ccs/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_SALVO, DEF_BRACE, DEF_REDIRECT },
    shields = { 3, 4, 4, 3 }, -- Front, left, right, rear
    cost = 105,
    command = 3,
    aliases = { "CCS-class Command Cruiser [Nexus]" }
})

--sdv
Ship:new(MediumShip, COV_L_SHIP, {
    name = "SDV-class Heavy Corvette",
    front = "https://images.swarmada.wiki/images/sdv-heavy-halo-legends.webp",
    mesh = CUSTOM_ASSETS .. "ships/covenant/sdv/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/covenant/sdv/diffuse_heavy_sdv.jpg",
    ruler = CUSTOM_ASSETS .. "ships/covenant/sdv/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "I", "I", "-" } },
    defense_tokens = { DEF_REDIRECT, DEF_EVADE, DEF_BRACE },
    shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
    cost = 65,
    command = 2,
    aliases = { "SDV-class Heavy Corvette [Nexus]" }
})
Ship:new(MediumShip, COV_L_SHIP, {
    name = "SDV-class Assault Corvette",
    front = "https://images.swarmada.wiki/images/sdv-assault-halo-legends.webp",
    mesh = CUSTOM_ASSETS .. "ships/covenant/sdv/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/covenant/sdv/diffuse_assault_sdv.jpg",
    ruler = CUSTOM_ASSETS .. "ships/covenant/sdv/ruler.obj",
    maneuver = { { "II" }, { "I", "I" }, { "I", "I", "-" } },
    defense_tokens = { DEF_REDIRECT, DEF_EVADE, DEF_BRACE },
    shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
    cost = 62,
    command = 2,
    aliases = { "SDV-class Assault Corvette [Nexus]" }
})

--cas
Ship:new(ShortHugeShip, COV_L_SHIP, {
    name = "CAS-class Assault Carrier (WIP)",
    front = "https://images.swarmada.wiki/images/cas-assault-halo-legends.webp",
    mesh = CUSTOM_ASSETS .. "ships/covenant/cas/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/covenant/cas/diffuse_cas.jpg",
    ruler = CUSTOM_ASSETS .. "ships/covenant/cas/ruler.obj",
    maneuver = { { "-" }, { "I", "-" } },
    defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_BRACE, DEF_SALVO },
    shields = { 4, 3, 3, 2, 4, 4 }, --Front, back-left, back-right, rear, front-left, front-right
    cost = 185,
    aliases = { "CAS-class Assault Carrier [Nexus]" },
    command = 4
})

--crs
Ship:new(SmallShip, COV_L_SHIP, {
    name = "CRS-class Light Cruiser (WIP)",
    front = "https://images.swarmada.wiki/images/crs-light-halo-legends.webp",
    mesh = CUSTOM_ASSETS .. "ships/covenant/crs/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/covenant/crs/diffuse_crs.jpg",
    ruler = CUSTOM_ASSETS .. "ships/covenant/crs/ruler.obj",
    maneuver = { { "I" }, { "-", "I" }, { "-", "I", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_SALVO, DEF_BRACE, DEF_REDIRECT },
    shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
    cost = 85,
    command = 1,
    aliases = { "CRS-class Light Cruiser [Nexus]" }
})

--covenant squadrons
--space banshee
banshee = {
    mesh = CUSTOM_ASSETS .. "squadrons/covenant/banshee/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/covenant/banshee/diffuse_banshee.jpg",
    health = 3,
    move = 4,
    defense_tokens = {}
}
Squadron:new(banshee, COV_L_SQUAD, {
    name = "Banshee Squadron",
    front = "https://images.swarmada.wiki/images/banshee-squadron-halo-legends.webp",
    cost = 9,
    aliases = { "Banshee Squadron [Nexus]" }
})
Squadron:new(banshee, COV_L_SQUAD, {
    name = "Dalamenee",
    front = "https://images.swarmada.wiki/images/dalamenee-banshee-squadron-halo-legends.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/covenant/banshee/diffuse_ace_banshee.jpg",
    defense_tokens = { DEF_SCATTER, DEF_EVADE },
    cost = 16,
    aliases = { "Dalamenee - Banshee Squadron [Nexus]" }
})
Squadron:new(banshee, COV_L_SQUAD, {
    name = "Wraith Wing",
    front = "https://images.swarmada.wiki/images/wraith-wing-banshee-squadron-halo-legends.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/covenant/banshee/diffuse_sqd_banshee.jpg",
    cost = 10,
    aliases = { "Wraith Wing - Banshee Squadron [Nexus]" }
})

--seraph
seraph = {
    mesh = CUSTOM_ASSETS .. "squadrons/covenant/seraph/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/covenant/seraph/diffuse_seraph.jpg",
    health = 5,
    move = 4,
    defense_tokens = {}
}
Squadron:new(seraph, COV_L_SQUAD, {
    name = "Seraph Squadron",
    front = "https://images.swarmada.wiki/images/seraph-squadron-halo-legends.webp",
    cost = 13,
    aliases = { "Seraph Squadron [Nexus]" }
})
Squadron:new(seraph, COV_L_SQUAD, {
    name = "Ferko",
    front = "https://images.swarmada.wiki/images/ferko-seraph-squadron-halo-legends.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/covenant/seraph/diffuse_ace_seraph.jpg",
    defense_tokens = { DEF_BRACE, DEF_EVADE },
    cost = 20,
    aliases = { "Ferko - Seraph Squadron [Nexus]" }
})

--bsg content
--colonial ships

    -- mercury battlestar
    Ship:new(LargeShip, COL_L_SHIP, {
        name = "Mercury-class Battlestar MkI",
        front = CUSTOM_ASSETS .. "ships/colonial/mercury/mk1_card.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/mercury/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/mercury/mk1_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/mercury/ruler.obj",
        maneuver = { { "I" }, { "I", "-" }, { "I", "-", "I" } },
        defense_tokens = { DEF_SALVO, DEF_BARRAGE, DEF_BRACE, DEF_BARRAGE },
        shields = { 3, 4, 4, 2 }, -- Front, left, right, rear
        cost = 140,
        command = 4,
        aliases = { "Mercury Battlestar Mark I [Nexus]" }
    })
    Ship:new(LargeShip, COL_L_SHIP, {
        name = "Mercury-class Battlestar MkII",
        front = CUSTOM_ASSETS .. "ships/colonial/mercury/mk2_card.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/mercury/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/mercury/mk2_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/mercury/ruler.obj",
        maneuver = { { "I" }, { "I", "-" }, { "I", "-", "I" } },
        defense_tokens = { DEF_SALVO, DEF_BARRAGE, DEF_BRACE, DEF_BARRAGE },
        shields = { 3, 4, 4, 2 }, -- Front, left, right, rear
        cost = 135,
        command = 4,
        aliases = { "Mercury Battlestar Mark II [Nexus]" }
    })

    -- jupiter battlestar
    Ship:new(LargeShip, COL_L_SHIP, {
        name = "Jupiter-class Battlestar Mark I",
        front = CUSTOM_ASSETS .. "ships/colonial/jupiter/jupiter-mk1-Nexus.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/jupiter/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/jupiter/mk1_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/jupiter/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "-", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_CONTAIN, DEF_SALVO },
        shields = { 3, 4, 4, 2 }, -- Front, left, right, rear
        cost = 120,
        command = 3,
        aliases = { "Jupiter-class Battlestar Mark I [Nexus]" }
    })
    Ship:new(LargeShip, COL_L_SHIP, {
        name = "Jupiter-class Battlestar Mark II",
        front = CUSTOM_ASSETS .. "ships/colonial/jupiter/jupiter-mk2-Nexus.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/jupiter/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/jupiter/mk2_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/jupiter/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "-", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_CONTAIN, DEF_SALVO },
        shields = { 3, 4, 4, 2 }, -- Front, left, right, rear
        cost = 126,
        command = 3,
        aliases = { "Jupiter-class Battlestar Mark II [Nexus]" }
    })

    --manticore corvette
    Ship:new(SmallShip, COL_L_SHIP, {
        name = "Manticore-class Attack Corvette",
        front = CUSTOM_ASSETS .. "ships/colonial/manticore/manticore_attack.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/manticore/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/manticore/manticore_attack_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/manticore/ruler.obj",
        maneuver = { { "II" }, { "I", "II" }, { "I", "-", "-" } },
        defense_tokens = { DEF_EVADE, DEF_EVADE, DEF_CONTAIN },
        shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
        cost = 44,
        command = 1,
        aliases = { "Manticore-class Attack Corvette [Nexus]" }
    })
    Ship:new(SmallShip, COL_L_SHIP, {
        name = "Manticore-class Patrol Corvette",
        front = CUSTOM_ASSETS .. "ships/colonial/manticore/manticore_patrol.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/manticore/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/manticore/manticore_patrol_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/manticore/ruler.obj",
        maneuver = { { "II" }, { "I", "II" }, { "I", "-", "-" } },
        defense_tokens = { DEF_EVADE, DEF_EVADE, DEF_CONTAIN },
        shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
        cost = 42,
        command = 1,
        aliases = { "Manticore-class Patrol Corvette [Nexus]" }
    })

    --adamant carrier-cruiser
    Ship:new(MediumShip, COL_L_SHIP, {
        name = "Adamant-class Light Carrier",
        front = CUSTOM_ASSETS .. "ships/colonial/adamant/adamant_carrier.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/adamant/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/adamant/adamant_carrier_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/adamant/ruler.obj",
        maneuver = { { "I" }, { "I", "-" }, { "-", "I", "-" } },
        defense_tokens = { DEF_BRACE, DEF_CONTAIN, DEF_SALVO },
        shields = { 2, 3, 3, 1 }, -- Front, left, right, rear
        cost = 56,
        command = 3,
        aliases = { "Adamant-class Light Carrier [Nexus]" }
    })
    Ship:new(MediumShip, COL_L_SHIP, {
        name = "Adamant-class Light Frigate",
        front = CUSTOM_ASSETS .. "ships/colonial/adamant/adamant_frigate.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/adamant/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/adamant/adamant_frigate_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/adamant/ruler.obj",
        maneuver = { { "I" }, { "I", "-" }, { "-", "I", "-" } },
        defense_tokens = { DEF_BRACE, DEF_CONTAIN, DEF_SALVO },
        shields = { 2, 3, 3, 1 }, -- Front, left, right, rear
        cost = 62,
        command = 3,
        aliases = { "Adamant-class Light Frigate [Nexus]" }
    })

    --minotaur heavy cruiser
    Ship:new(MediumShip, COL_L_SHIP, {
        name = "Minotaur-class Heavy Assault Cruiser",
        front = CUSTOM_ASSETS .. "ships/colonial/minotaur/minotaur_assault.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/minotaur/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/minotaur/minotaur_assault_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/minotaur/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "-", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_CONTAIN, DEF_SALVO },
        shields = { 2, 3, 3, 2 }, -- Front, left, right, rear
        cost = 90,
        command = 3,
        aliases = { "Minotaur-class Heavy Assault Cruiser [Nexus]" }
    })
    Ship:new(MediumShip, COL_L_SHIP, {
        name = "Minotaur-class Heavy Command Cruiser",
        front = CUSTOM_ASSETS .. "ships/colonial/minotaur/minotaur_command.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/minotaur/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/minotaur/minotaur_command_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/minotaur/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "-", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_CONTAIN, DEF_SALVO },
        shields = { 2, 3, 3, 2 }, -- Front, left, right, rear
        cost = 80,
        command = 3,
        aliases = { "Minotaur-class Heavy Command Cruiser [Nexus]" }
    })

    -- orion frigate
    Ship:new(SmallShip, COL_L_SHIP, {
        name = "Orion-class Stealth Battlestar",
        front = CUSTOM_ASSETS .. "ships/colonial/orion/stealth_card.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/orion/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/orion/stealth_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/orion/ruler.obj",
        maneuver = { { "II" }, { "II", "I" }, { "II", "I", "I" }, { "I", "I", "I", "I" } },
        defense_tokens = { DEF_BARRAGE, DEF_EVADE, DEF_EVADE },
        shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
        cost = 54,
        command = 2,
        aliases = { "Orion-class Stealth Battlestar [Nexus]" }
    })
    Ship:new(SmallShip, COL_L_SHIP, {
        name = "Orion-class Pocket Battlestar",
        front = CUSTOM_ASSETS .. "ships/colonial/orion/pocket_card.jpg",
        mesh = CUSTOM_ASSETS .. "ships/colonial/orion/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/colonial/orion/pocket_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/colonial/orion/ruler.obj",
        maneuver = { { "II" }, { "II", "I" }, { "II", "I", "I" }, { "I", "I", "I", "I" } },
        defense_tokens = { DEF_BARRAGE, DEF_EVADE, DEF_EVADE },
        shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
        cost = 57,
        command = 2,
        aliases = { "Orion-class Pocket Battlestar [Nexus]" }
    })

--colonial squadrons
    --viper mk2
    viper_mk2 = {
        mesh = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk2/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk2/diffuse_mk2.jpg",
        health = 3,
        move = 5,
        defense_tokens = {}
    }
    Squadron:new(viper_mk2, COL_L_SQUAD, {
        name = "Viper MkII Squadron",
        front = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk2/viper_mk2.jpg",
        cost = 12,
        aliases = { "Viper MkII Squadron [Nexus]" }
    })
    Squadron:new(viper_mk2, COL_L_SQUAD, {
        name = "Kara \"Starbuck\" Thrace",
        front = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk2/kara_viper_mk2.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk2/diffuse_ace_mk2.jpg",
        defense_tokens = { DEF_SCATTER, DEF_EVADE },
        cost = 22,
        aliases = { "Kara \"Starbuck\" Thrace - Viper MkII Squadron [Nexus]" }
    })
    Squadron:new(viper_mk2, COL_L_SQUAD, {
        name = "\"Hotdog\"",
        front = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk2/hotdog_viper_mk2.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk2/diffuse_ace_mk2.jpg",
        defense_tokens = { DEF_SCATTER, DEF_EVADE },
        cost = 20,
        aliases = { "Hotdog - Viper MkII Squadron [Nexus]" }
    })

    --viper mk7
    viper_mk7 = {
        mesh = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk7/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk7/diffuse_mk7.jpg",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(viper_mk7, COL_L_SQUAD, {
        name = "Viper MkVII Squadron",
        front = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk7/vipermk7_card.jpg",
        cost = 13,
        aliases = { "Viper MkVII Squadron [Nexus]" }
    })
    Squadron:new(viper_mk7, COL_L_SQUAD, {
        name = "Lee \"Apollo\" Adama",
        front = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk7/vipermk7_apollo.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/viper_mk7/diffuse_ace_mk7.jpg",
        defense_tokens = { DEF_SCATTER, DEF_BRACE },
        cost = 22,
        aliases = { "Lee Adama - Viper MkVII Squadron [Nexus]" }
    })

    --raptor
    raptor = {
        mesh = CUSTOM_ASSETS .. "squadrons/colonial/raptor/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/raptor/diffuse_raptor.jpg",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(raptor, COL_L_SQUAD, {
        name = "Raptor Squadron",
        front = CUSTOM_ASSETS .. "squadrons/colonial/raptor/raptor.jpg",
        cost = 15,
        aliases = { "Raptor Squadron [Nexus]" }
    })
    Squadron:new(raptor, COL_L_SQUAD, {
        name = "\"Athena\"",
        front = CUSTOM_ASSETS .. "squadrons/colonial/raptor/athena_raptor.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/raptor/diffuse_ace_raptor.jpg",
        defense_tokens = { DEF_BRACE, DEF_SCATTER },
        cost = 20,
        aliases = { "Athena - Raptor Squadron [Nexus]" }
    })

    --assault raptor
    ass_raptor = {
        mesh = CUSTOM_ASSETS .. "squadrons/colonial/ass_raptor/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/ass_raptor/diffuse_ass_raptor.jpg",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(ass_raptor, COL_L_SQUAD, {
        name = "Assault Raptor Squadron",
        front = CUSTOM_ASSETS .. "squadrons/colonial/ass_raptor/ass_raptor.jpg",
        cost = 14,
        aliases = { "Assault Raptor Squadron [Nexus]" }
    })
    Squadron:new(ass_raptor, COL_L_SQUAD, {
        name = "\"Racetrack\"",
        front = CUSTOM_ASSETS .. "squadrons/colonial/ass_raptor/racetrack_ass_raptor.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/colonial/ass_raptor/diffuse_ace_ass_raptor.jpg",
        defense_tokens = { DEF_BRACE, DEF_EVADE },
        cost = 23,
        aliases = { "Racetrack - Assault Raptor Squadron [Nexus]" }
    })


--cylon ships
    -- cylon war basestar
    Ship:new(LargeShip, CYL_L_SHIP, {
        name = "War Basestar Mk.1",
        front = CUSTOM_ASSETS .. "ships/cylon/basestar_war/war_basestar_mk1.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/basestar_war/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/basestar_war/basestar_mk1_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/basestar_war/ruler.obj",
        maneuver = { { "I" }, { "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_CONTAIN, DEF_CONTAIN, DEF_SALVO },
        shields = { 3, 3, 3, 3 }, -- Front, left, right, rear
        cost = 100,
        command = 3,
        aliases = { "War Basestar Mk.1 [Nexus]" }
    })
    Ship:new(LargeShip, CYL_L_SHIP, {
        name = "War Basestar Mk.2",
        front = CUSTOM_ASSETS .. "ships/cylon/basestar_war/war_basestar_mk2.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/basestar_war/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/basestar_war/basestar_mk2_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/basestar_war/ruler.obj",
        maneuver = { { "I" }, { "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_CONTAIN, DEF_CONTAIN, DEF_SALVO },
        shields = { 3, 3, 3, 3 }, -- Front, left, right, rear
        cost = 106,
        command = 3,
        aliases = { "War Basestar Mk.2 [Nexus]" }
    })

    -- arachne cruiser
    Ship:new(MediumShip, CYL_L_SHIP, {
        name = "Arachne Missile Cruiser",
        front = CUSTOM_ASSETS .. "ships/cylon/arachne/arachne_missile.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/arachne/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/arachne/arachne_missile_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/arachne/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "I", "I", "-" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_SALVO },
        shields = { 3, 3, 3, 1 }, -- Front, left, right, rear
        cost = 75,
        command = 3,
        aliases = { "Arachne Missile Cruiser [Nexus]" }
    })
    Ship:new(MediumShip, CYL_L_SHIP, {
        name = "Arachne Carrier Cruiser",
        front = CUSTOM_ASSETS .. "ships/cylon/arachne/arachne_carrier.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/arachne/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/arachne/arachne_carrier_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/arachne/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "I", "I", "-" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_SALVO },
        shields = { 3, 3, 3, 1 }, -- Front, left, right, rear
        cost = 69,
        command = 3,
        aliases = { "Arachne Carrier Cruiser [Nexus]" }
    })

    -- talon frigate
    Ship:new(MediumShip, CYL_L_SHIP, {
        name = "Talon Light Frigate",
        front = CUSTOM_ASSETS .. "ships/cylon/talon/talon_frigate.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/talon/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/talon/talon_frigate_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/talon/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "-", "I", "I" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_CONTAIN },
        shields = { 1, 3, 3, 1 }, -- Front, left, right, rear
        cost = 56,
        command = 2,
        aliases = { "Talon Light Frigate [Nexus]" }
    })
    Ship:new(MediumShip, CYL_L_SHIP, {
        name = "Talon Light Carrier",
        front = CUSTOM_ASSETS .. "ships/cylon/talon/talon_carrier.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/talon/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/talon/talon_carrier_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/talon/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "-", "I", "I" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_CONTAIN },
        shields = { 1, 3, 3, 1 }, -- Front, left, right, rear
        cost = 60,
        command = 2,
        aliases = { "Talon Light Carrier [Nexus]" }
    })

    -- nemesis corvette
    Ship:new(SmallShip, CYL_L_SHIP, {
        name = "Nemesis Attack Corvette",
        front = CUSTOM_ASSETS .. "ships/cylon/nemesis/nemesis_attack.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/nemesis/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/nemesis/nemesis_attack_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/nemesis/ruler.obj",
        maneuver = { { "II" }, { "II", "-" }, { "I", "I", "I" }, { "I", "I", "-", "I" } },
        defense_tokens = { DEF_EVADE, DEF_EVADE, DEF_CONTAIN },
        shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
        cost = 42,
        command = 1,
        aliases = { "Nemesis Attack Corvette [Nexus]" }
    })
    Ship:new(SmallShip, CYL_L_SHIP, {
        name = "Nemesis Tech Corvette",
        front = CUSTOM_ASSETS .. "ships/cylon/nemesis/nemesis_tech.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/nemesis/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/nemesis/nemesis_tech_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/cylon/nemesis/ruler.obj",
        maneuver = { { "II" }, { "II", "-" }, { "I", "I", "I" }, { "I", "I", "-", "I" } },
        defense_tokens = { DEF_EVADE, DEF_EVADE, DEF_CONTAIN },
        shields = { 2, 1, 1, 1 }, -- Front, left, right, rear
        cost = 40,
        command = 1,
        aliases = { "Nemesis Tech Corvette [Nexus]" }
    })

    -- cylon modern basestar
    Ship:new(LargeShip, CYL_L_SHIP, {
        name = "Basestar Mk2 Assault Refit",
        front = CUSTOM_ASSETS .. "ships/cylon/basestar_modern/basestar_assault.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/basestar_modern/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/basestar_modern/diffuse_assault.jpg",
        --ruler = CUSTOM_ASSETS.."ships/cylon/basestar_modern/ruler.obj",
        ruler = CUSTOM_ASSETS .. "ships/empire/imperial/ruler.obj",
        maneuver = { { "II" }, { "-", "I" } },
        defense_tokens = { DEF_CONTAIN, DEF_SALVO, DEF_BRACE, DEF_EVADE },
        shields = { 2, 2, 2, 2 }, -- Front, left, right, rear
        cost = 120,
        command = 3,
        aliases = { "Basestar Mk2 Assault Refit [Nexus]" }
    })
    Ship:new(LargeShip, CYL_L_SHIP, {
        name = "Basestar Mk2 Defense Refit",
        front = CUSTOM_ASSETS .. "ships/cylon/basestar_modern/basestar_def.jpg",
        mesh = CUSTOM_ASSETS .. "ships/cylon/basestar_modern/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/cylon/basestar_modern/diffuse_def.jpg",
        --ruler = CUSTOM_ASSETS.."ships/cylon/basestar_modern/ruler.obj",
        ruler = CUSTOM_ASSETS .. "ships/empire/imperial/ruler.obj",
        maneuver = { { "II" }, { "-", "I" } },
        defense_tokens = { DEF_CONTAIN, DEF_SALVO, DEF_BRACE, DEF_EVADE },
        shields = { 2, 2, 2, 2 }, -- Front, left, right, rear
        cost = 110,
        command = 3,
        aliases = { "Basestar Mk2 Defense Refit [Nexus]" }
    })

    --cylon squadrons
    -- war raider
    war_raider = {
        mesh = CUSTOM_ASSETS .. "squadrons/cylon/war_raider/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/cylon/war_raider/diffuse.jpg",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(war_raider, CYL_L_SQUAD, {
        name = "War Raider Squadron",
        front = CUSTOM_ASSETS .. "squadrons/cylon/war_raider/wraider.jpg",
        cost = 10,
        aliases = { "War Raider Squadron [Nexus]" }
    })
    Squadron:new(war_raider, CYL_L_SQUAD, {
        name = "Silverfish",
        front = CUSTOM_ASSETS .. "squadrons/cylon/war_raider/silver_wraider.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/cylon/war_raider/ace_diffuse.jpg",
        defense_tokens = { DEF_BRACE, DEF_EVADE },
        cost = 16,
        aliases = { "Silverfish - War Raider Squadron [Nexus]" }
    })
    Squadron:new(war_raider, CYL_L_SQUAD, {
        name = "Delta-84",
        front = CUSTOM_ASSETS .. "squadrons/cylon/war_raider/delta84_wraider.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/cylon/war_raider/ace_diffuse.jpg",
        defense_tokens = { DEF_BRACE, DEF_EVADE },
        cost = 18,
        aliases = { "Delta-84 - War Raider Squadron [Nexus]" }
    })

    -- wardriver
    wardriver = {
        mesh = CUSTOM_ASSETS .. "squadrons/cylon/wardriver/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/cylon/wardriver/diffuse.jpg",
        health = 4,
        move = 3,
        defense_tokens = {}
    }
    Squadron:new(wardriver, CYL_L_SQUAD, {
        name = "Wardriver Squadron",
        front = CUSTOM_ASSETS .. "squadrons/cylon/wardriver/wardriver.jpg",
        cost = 16,
        aliases = { "Wardriver Squadron [Nexus]" }
    })
    Squadron:new(wardriver, CYL_L_SQUAD, {
        name = "E-47",
        front = CUSTOM_ASSETS .. "squadrons/cylon/wardriver/e47_wardriver.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/cylon/wardriver/ace_diffuse.jpg",
        defense_tokens = { DEF_EVADE, DEF_SCATTER },
        cost = 21,
        aliases = { "E-47 - Wardriver Squadron [Nexus]" }
    })

    -- vespid bomber
    vespid = {
        mesh = CUSTOM_ASSETS .. "squadrons/cylon/vespid/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/cylon/vespid/diffuse.jpg",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(vespid, CYL_L_SQUAD, {
        name = "Vespid Bomber Squadron",
        front = CUSTOM_ASSETS .. "squadrons/cylon/vespid/vespid.jpg",
        cost = 12,
        aliases = { "Vespid Bomber Squadron [Nexus]" }
    })
    Squadron:new(vespid, CYL_L_SQUAD, {
        name = "Helios-07",
        front = CUSTOM_ASSETS .. "squadrons/cylon/vespid/helios_vespid.jpg",
        diffuse = CUSTOM_ASSETS .. "squadrons/cylon/vespid/ace_diffuse.jpg",
        defense_tokens = { DEF_EVADE, DEF_SCATTER },
        cost = 19,
        aliases = { "Helios-07 - Vespid Bomber Squadron [Nexus]" }
    })


----scum ships
    --neutron star
    Ship:new(MediumShip, SCUM_L_SHIP, {
        name = "Neutron Star-class Bulk Cruiser",
        front = "https://images.swarmada.wiki/images/neutron-star-class-bulk-cruiser-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/neutron_star/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/neutron_star/diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/neutron_star/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "I", "-", "-" } },
        defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT },
        shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
        cost = 79,
        command = 3,
        aliases = { "Neutron Star-class Bulk Cruiser {Scum} [Nexus]" }
    })
    Ship:new(MediumShip, SCUM_L_SHIP, {
        name = "Neutron Star-class Bulk Carrier",
        front = "https://images.swarmada.wiki/images/neutron-star-class-bulk-carrier-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/neutron_star/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/neutron_star/diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/neutron_star/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "I", "-", "-" } },
        defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT },
        shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
        cost = 77,
        command = 3,
        aliases = { "Neutron Star-class Bulk Carrier {Scum} [Nexus]" }
    })

    --marauder
    Ship:new(SmallShip, SCUM_L_SHIP, {
        name = "Marauder Artillery Corvette",
        front = "https://images.swarmada.wiki/images/marauder-artillery-corvette-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/marauder/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/marauder/diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/marauder/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "I", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_REDIRECT, DEF_SALVO},
        shields = { 2, 2, 2, 2 }, -- Front, left, right, rear
        cost = 60,
        command = 2,
        aliases = { "Marauder Artillery Corvette {Scum} [Nexus]" }
    })
    Ship:new(SmallShip, SCUM_L_SHIP, {
        name = "Marauder Picket Corvette",
        front = "https://images.swarmada.wiki/images/marauder-picket-corvette-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/marauder/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/marauder/diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/marauder/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "I", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_REDIRECT, DEF_SALVO},
        shields = { 2, 2, 2, 2 }, -- Front, left, right, rear
        cost = 55,
        command = 2,
        aliases = { "Marauder Picket Corvette {Scum} [Nexus]" }
    })

    --interceptor iv
    Ship:new(SmallShip, SCUM_L_SHIP, {
        name = "Interceptor IV-class Attack Frigate",
        front = "https://images.swarmada.wiki/images/interceptor-iv-class-attack-frigate-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/interceptor_iv/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/interceptor_iv/diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/interceptor_iv/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "I", "-", "II" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_REDIRECT },
        shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
        cost = 65,
        command = 2,
        aliases = { "Interceptor IV-class Attack Frigate {Scum} [Nexus]" }
    })
    Ship:new(SmallShip, SCUM_L_SHIP, {
        name = "Interceptor IV-class Missile Frigate",
        front = "https://images.swarmada.wiki/images/interceptor-iv-class-missile-frigate-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/interceptor_iv/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/interceptor_iv/diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/interceptor_iv/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "I", "-", "II" } },
        defense_tokens = { DEF_BRACE, DEF_EVADE, DEF_REDIRECT },
        shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
        cost = 62,
        command = 2,
        aliases = { "Interceptor IV-class Missile Frigate {Scum} [Nexus]" }
    })

    --action vi
    Ship:new(SmallShip, SCUM_L_SHIP, {
        name = "Action VI Armed Transports",
        front = "https://images.swarmada.wiki/images/action-vi-armed-transports-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/action_vi/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/action_vi/diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/action_vi/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "-", "I", "I" } },
        defense_tokens = { DEF_SCATTER, DEF_EVADE },
        shields = { 1, 1, 1, 1 }, -- Front, left, right, rear
        cost = 26,
        command = 1,
        aliases = { "Action VI Armed Transports {Scum} [Nexus]" }
    })

    --kandosii
    Ship:new(LargeShip, SCUM_L_SHIP, {
        name = "Kandosii-type Battlecarrier",
        front = "https://images.swarmada.wiki/images/kandosii-battlecarrier-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/kandosii/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/kandosii/kandosii_battle_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/kandosii/ruler.obj",
        maneuver = { { "I" }, { "I", "-" }, { "I", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_REDIRECT, DEF_CONTAIN },
        shields = { 3, 3, 3, 3 }, -- Front, left, right, rear
        cost = 98,
        command = 3,
        aliases = { "Kandosii-type Battlecarrier {Scum} [Nexus]" }
    })
    Ship:new(LargeShip, SCUM_L_SHIP, {
        name = "Kandosii-type Carrier",
        front = "https://images.swarmada.wiki/images/kandosii-carrier-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/kandosii/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/kandosii/kandosii_carrier_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/kandosii/ruler.obj",
        maneuver = { { "I" }, { "I", "-" }, { "I", "-", "I" } },
        defense_tokens = { DEF_BRACE, DEF_BRACE, DEF_REDIRECT, DEF_CONTAIN },
        shields = { 3, 3, 3, 3 }, -- Front, left, right, rear
        cost = 93,
        command = 3,
        aliases = { "Kandosii-type Carrier {Scum} [Nexus]" }
    })

    --keldabe
    Ship:new(LargeShip, SCUM_L_SHIP, {
        name = "Keldabe-class Battleship",
        front = "https://images.swarmada.wiki/images/keldabe-battleship-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/keldabe/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/keldabe/keldabe_battle_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/keldabe/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "-", "I", "I" } },
        defense_tokens = { DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT, DEF_SALVO },
        shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
        cost = 115,
        command = 3,
        aliases = { "Keldabe-class Battleship {Scum} [Nexus]" }
    })
    Ship:new(LargeShip, SCUM_L_SHIP, {
        name = "Keldabe-class Cruiser",
        front = "https://images.swarmada.wiki/images/keldabe-cruiser-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/keldabe/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/keldabe/keldabe_cruiser_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/keldabe/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "-", "I", "I" } },
        defense_tokens = { DEF_BRACE, DEF_REDIRECT, DEF_REDIRECT, DEF_SALVO },
        shields = { 4, 3, 3, 2 }, -- Front, left, right, rear        
        cost = 112,
        command = 3,
        aliases = { "Keldabe-class Cruiser {Scum} [Nexus]" }
    })

    --crusader
    Ship:new(SmallShip, SCUM_L_SHIP, {
        name = "Crusader-class Flak Corvette",
        front = "https://images.swarmada.wiki/images/crusader-class-flak-corvette-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/crusader/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/crusader/crusader_flak_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/crusader/ruler.obj",
        maneuver = { { "II" }, { "I", "II" }, { "II", "I", "I" }, { "I", "-", "I", "I" } },
        defense_tokens = { DEF_EVADE, DEF_EVADE, DEF_REDIRECT },
        shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
        cost = 43,
        command = 1,
        aliases = { "Crusader-class Flak Corvette {Scum} [Nexus]" }
    })
    Ship:new(SmallShip, SCUM_L_SHIP, {
        name = "Crusader-class Support Corvette",
        front = "https://images.swarmada.wiki/images/crusader-class-support-corvette-scum-nexus.webp",
        mesh = CUSTOM_ASSETS .. "ships/scum/crusader/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/scum/crusader/crusader_supp_diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/scum/crusader/ruler.obj",
        maneuver = { { "II" }, { "I", "II" }, { "II", "I", "I" }, { "I", "-", "I", "I" } },
        defense_tokens = { DEF_EVADE, DEF_EVADE, DEF_REDIRECT },
        shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
        cost = 42,
        command = 1,
        aliases = { "Crusader-class Support Corvette {Scum} [Nexus]" }
    })

    Ship:new(SmallShip,SCUM_L_SHIP,{
        name = "C-ROC Gozanti-class Cruisers {Scum}",
        front =     "https://images.swarmada.wiki/images/gozanti-class-cruisers-scum-nexus.webp",
        mesh =      ASSETS_ROOT.."ships/separatist/gozanti/mesh.obj",
        diffuse =   ASSETS_ROOT.."ships/separatist/gozanti/cruiser_diffuse.jpg",
        ruler =     ASSETS_ROOT.."ships/empire/gozanti/ruler.obj",
        maneuver = {{"II"},{"I","I"},{"I","I","-"}},
        defense_tokens = {DEF_SCATTER, DEF_EVADE},
        shields = {1,1,1,1},
        cost = 26,
        aliases = {"C-ROC Gozanti-class Cruisers {Scum}", "C-ROC Gozanti-class Cruisers {Scum} [Nexus]"},
        command = 1
    })


----scum squadrons
    --kihraxz
    kihraxz = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/kihraxz/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/kihraxz/diffuse.jpg",
        health = 4,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(kihraxz, SCUM_L_SQUAD, {
        name = "Kihraxz Fighter Squadron",
        front = "https://images.swarmada.wiki/images/kihraxz-fighter-squadron-scum-nexus.webp",
        cost = 11,
        aliases = { "Kihraxz Fighter Squadron {Scum} [Nexus]" }
    })
    Squadron:new(kihraxz, SCUM_L_SQUAD, {
        name = "Captain Jostero (Scum)",
        front = "https://images.swarmada.wiki/images/captain-jostero-kihraxz-fighter-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/kihraxz/diffuse_ace.jpg",
        defense_tokens = {DEF_SCATTER,DEF_BRACE},
        cost = 17,
        aliases = {"Captain Jostero - Kihraxz Fighter Squadron {Scum} [Nexus]"}
    })
    Squadron:new(kihraxz, SCUM_L_SQUAD, {
        name = "Vaksai (Scum)",
        front = "https://images.swarmada.wiki/images/vaksai-kihraxz-fighter-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/kihraxz/diffuse_ace.jpg",
        cost = 11,
        aliases = {"Vaksai - Kihraxz Fighter Squadron {Scum} [Nexus]"}
    })

    --rihkxyrk
    rihkxyrk = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/rihkxyrk/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/rihkxyrk/diffuse.jpg",
        health = 5,
        move = 3,
        defense_tokens = {}
    }
    Squadron:new(rihkxyrk, SCUM_L_SQUAD, {
        name = "Rihkxyrk Assault Squadron",
        front = "https://images.swarmada.wiki/images/rihkxyrk-assault-squadron-scum-nexus.webp",
        cost = 12,
        aliases = { "Rihkxyrk Assault Squadron {Scum} [Nexus]" }
    })
    Squadron:new(rihkxyrk, SCUM_L_SQUAD, {
        name = "Talonbane Cobra (Scum)",
        front = "https://images.swarmada.wiki/images/talonbane-cobra-rihkxyrk-assault-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/rihkxyrk/diffuse_ace.jpg",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 17,
        aliases = {"Talonbane Cobra - Rihkxyrk Assault Squadron {Scum} [Nexus]"}
    })
    Squadron:new(rihkxyrk, SCUM_L_SQUAD, {
        name = "Blood Razor Gang (Scum)",
        front = "https://images.swarmada.wiki/images/blood-razor-gang-rihkxyrk-assault-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/rihkxyrk/diffuse_ace.jpg",
        cost = 14,
        aliases = {"Blood Razor Gang - Rihkxyrk Assault Squadron {Scum} [Nexus]"}
    })

    --aeg-77 vigo
    aeg77 = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/aeg77/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/aeg77/diffuse.jpg",
        health = 8,
        move = 3,
        defense_tokens = {}
    }
    Squadron:new(aeg77, SCUM_L_SQUAD, {
        name = "AEG-77 Vigo",
        front = "https://images.swarmada.wiki/images/aeg-77-vigo-scum-nexus.webp",
        cost = 22,
        aliases = { "AEG-77 Vigo {Scum} [Nexus]" }
    })
    Squadron:new(aeg77, SCUM_L_SQUAD, {
        name = "Mezine Hinett",
        front = "https://images.swarmada.wiki/images/mezine-hinett-silent-debt-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/aeg77/diffuse_ace.jpg",
        defense_tokens = {DEF_BRACE},
        cost = 23,
        aliases = {"Mezine Hinett - Silent Debt {Scum} [Nexus]"}
    })


    --ugly squadrons
    ugly_sqd = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/ugly_sqd/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/ugly_sqd/diffuse.jpg",
        health = 3,
        move = 3,
    }
    Squadron:new(ugly_sqd, SCUM_L_SQUAD, {
        name = "Ugly Squadrons",
        front = "https://images.swarmada.wiki/images/ugly-squadrons-scum-nexus.webp",
        cost = 7,
        aliases = { "Ugly Squadrons {Scum} [Nexus]" }
    })
    Squadron:new(ugly_sqd, SCUM_L_SQUAD, {
        name = "Kavil",
        front = "https://images.swarmada.wiki/images/kavil-ugly-squadrons-scum-nexus.webp",
        cost = 13,
        defense_tokens = {DEF_BRACE, DEF_SCATTER},
        aliases = { "Kavil - Ugly Squadrons {Scum} [Nexus]" }
    })

    Squadron:new(firespray, SCUM_L_SQUAD, {
        name = "Boba Fett (Scum)",
        front = "https://images.swarmada.wiki/images/boba-fett-slave-i-scum-nexus.webp",
        diffuse =   ASSETS_ROOT.."squadrons/empire/firespray/fett_diffuse.jpg",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 24,
        aliases = {"Boba Fett - Slave I {SCUM} [Nexus]"}
    })
    Squadron:new(firespray, SCUM_L_SQUAD, {
        name = "Hondo Ohnaka (Scum)",
        front = "https://images.swarmada.wiki/images/hondo-ohnaka-slave-i-scum-nexus.webp",
        diffuse =   ASSETS_ROOT.."squadrons/empire/firespray/fett_diffuse.jpg",
        mesh =      ASSETS_ROOT.."squadrons/empire/firespray/bo_gr_ro_model.obj",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 24,
        aliases = {"Hondo Ohnaka - Slave I {SCUM} [Nexus]"}
    })
    Squadron:new(jumpmaster, SCUM_L_SQUAD, {
        name = "Dengar (Scum)",
        front = "https://images.swarmada.wiki/images/dengar-punishing-one-scum-nexus.webp",
        diffuse =   ASSETS_ROOT.."squadrons/empire/jumpmaster/ace_diffuse.jpg",
        defense_tokens = {DEF_BRACE,DEF_SCATTER},
        cost = 20,
        aliases = {"Dengar - Punishing One {SCUM} [Nexus]"}
    })
    Squadron:new(yv666, SCUM_L_SQUAD, {
        name = "Bossk (Scum)",
        front = "https://images.swarmada.wiki/images/bossk-hounds-tooth-scum-nexus.webp",
        mesh =      ASSETS_ROOT.."squadrons/empire/yv666/gr_ro_model.obj",
        diffuse =   ASSETS_ROOT.."squadrons/empire/yv666/ace_diffuse.jpg",
        move = 3,
        defense_tokens = {DEF_BRACE},
        cost = 23,
        aliases = {"Bossk - Hound's Tooth {SCUM} [Nexus]"}
    })
    Squadron:new(yv666, SCUM_L_SQUAD, {
        name = "Greedo (Scum)",
        front = "https://images.swarmada.wiki/images/greedo-manka-hunter-scum-nexus.webp",
        mesh =      ASSETS_ROOT.."squadrons/empire/yv666/gr_ro_model.obj",
        diffuse =   ASSETS_ROOT.."squadrons/empire/yv666/ace_diffuse.jpg",
        move = 2,
        defense_tokens = {DEF_BRACE},
        cost = 18,
        aliases = {"Greedo - Manka Hunter {Scum} [Nexus]","Greedo - YV-666 {SCUM} [Nexus]"}
    })

    --starviper
    starviper = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/starviper/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/starviper/diffuse.jpg",
        health = 6,
        move = 5,
        defense_tokens = {}
    }
    Squadron:new(starviper, SCUM_L_SQUAD, {
        name = "StarViper Squadron",
        front = "https://images.swarmada.wiki/images/starviper-squadron-scum-nexus.webp",
        cost = 15,
        aliases = { "StarViper Squadron {SCUM} [Nexus]" }
    })
    Squadron:new(starviper, SCUM_L_SQUAD, {
        name = "Tyber Zann (Scum)",
        front = "https://images.swarmada.wiki/images/tyber-zann-twilek-dancer-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/starviper/diffuse_ace.jpg",
        defense_tokens = {DEF_BRACE,DEF_EVADE},
        cost = 20,
        aliases = {"Tyber Zann - Twilek Dancer {SCUM} [Nexus]"}
    })
    Squadron:new(starviper, SCUM_L_SQUAD, {
        name = "Guri (Scum)",
        front = "https://images.swarmada.wiki/images/guri-virago-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/starviper/diffuse_ace.jpg",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 20,
        aliases = {"Guri - Virago {SCUM} [Nexus]"}
    })
    Squadron:new(starviper, SCUM_L_SQUAD, {
        name = "Black Sun Assasin (Scum)",
        front = "https://images.swarmada.wiki/images/black-sun-assassin-starviper-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/starviper/diffuse_ace.jpg",
        cost = 16,
        aliases = {"Black Sun Assassin - StarViper Squadron {SCUM} [Nexus]"}
    })

    --skipray
    skipray = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/skipray/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/skipray/diffuse.jpg",
        health = 7,
        move = 2,
        defense_tokens = {}
    }
    Squadron:new(skipray, SCUM_L_SQUAD, {
        name = "GAT-12 Skipray Blastboat",
        front = "https://images.swarmada.wiki/images/gat-12-skipray-blastboat-scum-nexus.webp",
        cost = 16,
        aliases = {"GAT-12 Skipray Blastboat [Nexus]", "GAT-12 Skipray Blastboat {SCUM} [Nexus]" }
    })
    Squadron:new(skipray, SCUM_L_SQUAD, {
        name = "Miktiss (Scum)",
        front = "https://images.swarmada.wiki/images/miktiss-gat-12-skipray-blastboat-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/skipray/diffuse_ace.jpg",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 22,
        aliases = {"Miktiss - GAT-12 Skipray Blastboat [Nexus]","Miktiss - GAT-12 Skipray Blastboat {SCUM} [Nexus]"}
    })
    Squadron:new(skipray, SCUM_L_SQUAD, {
        name = "GAT-12P (Scum)",
        front = "https://images.swarmada.wiki/images/gat-12p-gat-12-skipray-blastboat-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/skipray/diffuse_ace.jpg",
        cost = 16,
        aliases = {"GAT-12P - GAT-12 Skipray Blastboat [Nexus]","GAT-12P - GAT-12 Skipray Blastboat {SCUM} [Nexus]"}
    })

    --st70 razor crest
    st70 = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/st70/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/st70/diffuse.jpg",
        health = 6,
        move = 3,
        defense_tokens = {}
    }
    Squadron:new(st70, SCUM_L_SQUAD, {
        name = "ST-70 Assault Ship",
        front = "https://images.swarmada.wiki/images/st-70-assault-ship-scum-nexus.webp",
        cost = 13,
        aliases = {"ST-70 Assault Ship [Nexus]", "ST-70 Assault Ship {SCUM} [Nexus]" }
    })
    Squadron:new(st70, SCUM_L_SQUAD, {
        name = 'Din Djarin (Scum)',
        front = "https://images.swarmada.wiki/images/din-djarin-razor-crest-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/st70/diffuse_ace.jpg",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 24,
        aliases = {'Din Djarin - Razor Crest [Nexus]','Din Djarin - ST-70 Assault Ship {SCUM} [Nexus]'}
    })

    --mando gauntlet
    mando_gauntlet = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/gauntlet/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/gauntlet/gauntlet_scum.jpg",
        health = 7,
        move = 4,
        defense_tokens = {}
    }
    Squadron:new(mando_gauntlet, SCUM_L_SQUAD, {
        name = "Mandalorian Gauntlet Fighter (Scum)",
        front = "https://images.swarmada.wiki/images/mandalorian-gauntlet-fighter-scum-nexus.webp",
        cost = 17,
        aliases = { "Mandalorian Gauntlet Fighter {SCUM} [Nexus]" }
    })
    Squadron:new(mando_gauntlet, SCUM_L_SQUAD, {
        name = 'Bo-Katan Kryze (Scum)',
        front = "https://images.swarmada.wiki/images/bo-katan-kryze-mandalorian-gauntlet-fighter-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/gauntlet/gauntlet_scum_ace.jpg",
        defense_tokens = {DEF_BRACE},
        cost = 21,
        aliases = {'Bo-Katan Kryze - Mandalorian Gauntlet Fighter {SCUM} [Nexus]'}
    })
    Squadron:new(mando_gauntlet, SCUM_L_SQUAD, {
        name = 'Death Watch (Scum)',
        front = "https://images.swarmada.wiki/images/death-watch-mandalorian-gauntlet-fighter-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/gauntlet/gauntlet_scum_ace.jpg",
        cost = 20,
        aliases = {'Death Watch - Mandalorian Gauntlet Fighter {SCUM} [Nexus]'}
    })
    Squadron:new(mando_gauntlet, SCUM_L_SQUAD, {
        name = 'The Armorer (Scum)',
        front = "https://images.swarmada.wiki/images/the-armorer-mandalorian-gauntlet-fighter-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/gauntlet/gauntlet_scum_ace.jpg",
        defense_tokens = {DEF_BRACE},
        cost = 24,
        aliases = {'The Armorer - Mandalorian Gauntlet Fighter {SCUM} [Nexus]'}
    })
    Squadron:new(mando_gauntlet, SCUM_L_SQUAD, {
        name = 'Maul (Scum)',
        front = "https://images.swarmada.wiki/images/maul-nightbrother-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/gauntlet/gauntlet_scum_ace.jpg",
        defense_tokens = {DEF_BRACE},
        cost = 24,
        aliases = {'Maul - Mandalorian Gauntlet Fighter {Scum} [Nexus]','Maul - Nightbrother {SCUM} [Nexus]'}
    })

    --mando fang fighters
    mando_fang_fighters = {
        mesh = CUSTOM_ASSETS .. "squadrons/scum/fang_fighter/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/fang_fighter/fang_fighter_scum.jpg",
        health = 4,
        move = 5,
        defense_tokens = {}
    }
    Squadron:new(mando_fang_fighters, SCUM_L_SQUAD, {
        name = "Mandalorian Fang Fighter Squadron(Scum)",
        front = "https://images.swarmada.wiki/images/mandalorian-fang-fighter-squadron-scum-nexus.webp",
        cost = 16,
        aliases = { "Mandalorian Fang Fighter Squadron {SCUM} [Nexus]" }
    })
    Squadron:new(mando_fang_fighters, SCUM_L_SQUAD, {
        name = "Clan Rook (Scum)",
        front = "https://images.swarmada.wiki/images/clan-rook-mandalorian-fang-fighter-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/fang_fighter/fang_fighter_scum_genique.jpg",
        cost = 18,
        aliases = { "Clan Rook - Mandalorian Fang Fighter Squadron {SCUM} [Nexus]" }
    })
    Squadron:new(mando_fang_fighters, SCUM_L_SQUAD, {
        name = "Fenn Rau (Scum)",
        front = "https://images.swarmada.wiki/images/fenn-rau-mandalorian-fang-fighter-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/fang_fighter/fang_fighter_scum_ace.jpg",
        defense_tokens = {DEF_BRACE, DEF_SCATTER},
        cost = 23,
        aliases = { "Fenn Rau - Mandalorian Fang Fighter Squadron {SCUM} [Nexus]" }
    })
    Squadron:new(mando_fang_fighters, SCUM_L_SQUAD, {
        name = "Gar Saxon (Scum)",
        front = "https://images.swarmada.wiki/images/gar-saxon-mandalorian-fang-fighter-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/fang_fighter/fang_fighter_scum_ace.jpg",
        defense_tokens = {DEF_BRACE, DEF_SCATTER},
        cost = 22,
        aliases = { "Gar Saxon - Mandalorian Fang Fighter Squadron {SCUM} [Nexus]" }
    })
    Squadron:new(mando_fang_fighters, SCUM_L_SQUAD, {
        name = "Kad Solus (Scum)",
        front = "https://images.swarmada.wiki/images/kad-solus-mandalorian-fang-fighter-squadron-scum-nexus.webp",
        diffuse = CUSTOM_ASSETS .. "squadrons/scum/fang_fighter/fang_fighter_scum_ace.jpg",
        defense_tokens = {DEF_BRACE, DEF_SCATTER},
        cost = 22,
        aliases = { "Kad Solus - Mandalorian Fang Fighter Squadron {SCUM} [Nexus]" }
    })

    -- RR Squadrons
    Squadron:new(yt1300, SCUM_L_SQUAD, {
        name = "Han Solo (Scum)",
        front =     "https://images.swarmada.wiki/images/han-solo-millennium-falcon-scum-nexus.webp",
        diffuse =   ASSETS_ROOT.."squadrons/rebel/yt1300/ace_diffuse.jpg",
        mesh =      ASSETS_ROOT.."squadrons/rebel/yt1300/gr_ro_model.obj",
        move = 3,
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 24,
        aliases = {"Han Solo - Millennium Falcon {Scum} [Nexus]"}
    })
    Squadron:new(yt1300, SCUM_L_SQUAD, {
        name = "Lando Calrissian (Scum)",
        front =     "https://images.swarmada.wiki/images/lando-calrissian-millennium-falcon-scum-nexus.webp",
        diffuse =   ASSETS_ROOT.."squadrons/rebel/yt1300/ace_diffuse.jpg",
        mesh =      ASSETS_ROOT.."squadrons/rebel/yt1300/gr_ro_model.obj",
        move = 3,
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 24,
        aliases = {"Lando Calrissian - Millennium Falcon {Scum} [Nexus]"}
    })
    Squadron:new(yt2400, SCUM_L_SQUAD, {
        name = "Dash Rendar (Scum)",
        front =     "https://images.swarmada.wiki/images/dash-rendar-outrider-scum-nexus.webp",
        diffuse =   ASSETS_ROOT.."squadrons/rebel/yt2400/ace_diffuse.jpg",
        mesh =      ASSETS_ROOT.."squadrons/rebel/yt2400/bo_ro_model.obj",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 24,
        aliases = {"Dash Rendar - Outrider {Scum} [Nexus]"}
    })
    Squadron:new(scurrg, SCUM_L_SQUAD, {
        name = "Nym (Scum)",
        front =     "https://images.swarmada.wiki/images/nym-havoc-scum-nexus.webp",
        diffuse =   ASSETS_ROOT.."squadrons/rebel/scurrg/ace_diffuse.jpg",
        mesh =      ASSETS_ROOT.."squadrons/rebel/scurrg/bo_gr_model.obj",
        defense_tokens = {DEF_BRACE,DEF_BRACE},
        cost = 21,
        aliases = {"Nym - Havoc {Scum} [Nexus]"}
    })



----new republic ships
Ship:new(SmallShip, NR_L_SHIP, {
    name = "CR90 Corvette A {NR}",
    front =     "https://images.swarmada.wiki/images/cr90-corvette-a-new-republic-nexus.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/cr90/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/new_rep/cr90a/cr90A_nr_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/cr90/ruler.obj",
    maneuver = {{"II"},{"I","II"},{"-","I","II"},{"-","I","I","II"}},
    defense_tokens = {DEF_EVADE, DEF_EVADE, DEF_REDIRECT},
    shields = {2,2,2,1},
    cost = 46,
    aliases = {"CR90 Corvette A {NR} [Nexus]","CR90 Corvette A {NR} [Legends]"},
    command = 1
})
Ship:new(SmallShip, NR_L_SHIP, {
    name = "Corona-class Escort Frigate",
    front = "https://images.swarmada.wiki/images/corona-class-escort-frigate-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/corona/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/corona/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/corona/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_EVADE, DEF_BRACE},
    shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
    cost = 52,
    command = 2,
    aliases = { "Corona-class Escort Frigate {NR} [Nexus]", "Corona-class Escort Frigate {NR} [Legends]" }
})
Ship:new(SmallShip, NR_L_SHIP, {
    name = "Corona-class Support Frigate",
    front = "https://images.swarmada.wiki/images/corona-class-support-frigate-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/corona/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/corona/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/corona/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_EVADE, DEF_BRACE},
    shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
    cost = 50,
    command = 2,
    aliases = { "Corona-class Support Frigate {NR} [Nexus]", "Corona-class Support Frigate {NR} [Legends]" }
})

Ship:new(LargeShip, NR_L_SHIP, {
    name = "Endurance-class Fleet Carrier",
    front = "https://images.swarmada.wiki/images/endurance-class-fleet-carrier-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/endurance/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/endurance/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/endurance/ruler.obj",
    maneuver = { { "I" }, { "I", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_SALVO, DEF_BRACE, DEF_REDIRECT},
    shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
    cost = 90,
    command = 3,
    aliases = { "Endurance-class Fleet Carrier {NR} [Nexus]", "Endurance-class Fleet Carrier {NR} [Legends]" }
})
Ship:new(LargeShip, NR_L_SHIP, {
    name = "Nebula-class Star Destroyer",
    front = "https://images.swarmada.wiki/images/nebula-class-star-destroyer-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/nebula/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/nebula/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/nebula/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "-", "I", "I" } },
    defense_tokens = { DEF_CONTAIN, DEF_SALVO, DEF_BRACE, DEF_REDIRECT},
    shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
    cost = 105,
    command = 3,
    aliases = { "Nebula-class Star Destroyer {NR} [Nexus]", "Nebula-class Star Destroyer {NR} [Legends]" }
})

Ship:new(LargeShip, NR_L_SHIP, {
    name = "MC90 Battle Cruiser",
    front = "https://images.swarmada.wiki/images/mc90-battle-cruiser-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/mc90/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/mc90/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/mc90/ruler.obj",
    maneuver = { { "I" }, { "I", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT},
    shields = { 5, 4, 4, 3 }, -- Front, left, right, rear
    cost = 114,
    command = 3,
    aliases = { "MC90 Battle Cruiser {NR} [Nexus]","MC90 Battle Cruiser {NR} [Legends]" }
})
Ship:new(LargeShip, NR_L_SHIP, {
    name = "MC90 Command Cruiser",
    front = "https://images.swarmada.wiki/images/mc90-command-cruiser-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/mc90/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/mc90/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/mc90/ruler.obj",
    maneuver = { { "I" }, { "I", "I" } },
    defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT},
    shields = { 5, 4, 4, 3 }, -- Front, left, right, rear
    cost = 107,
    command = 3,
    aliases = { "MC90 Command Cruiser {NR} [Nexus]","MC90 Command Cruiser {NR} [Legends]" }
})

Ship:new(MediumShip, NR_L_SHIP, {
    name = "Bothan Assault Cruiser",
    front = "https://images.swarmada.wiki/images/bothan-assault-cruiser-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/bothan/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/bothan/assault-diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/bothan/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_SALVO, DEF_REDIRECT, DEF_BRACE},
    shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
    cost = 77,
    command = 2,
    aliases = { "Bothan Assault Cruiser {NR} [Nexus]" }
})
Ship:new(MediumShip, NR_L_SHIP, {
    name = "Bothan Missile Cruiser",
    front = "https://images.swarmada.wiki/images/bothan-missile-cruiser-new-republic-nexus.webp",
    mesh = CUSTOM_ASSETS .. "ships/new_rep/bothan/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/new_rep/bothan/missile-diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/new_rep/bothan/ruler.obj",
    maneuver = { { "I" }, { "I", "I" }, { "I", "-", "I" } },
    defense_tokens = { DEF_SALVO, DEF_REDIRECT, DEF_BRACE},
    shields = { 4, 3, 3, 2 }, -- Front, left, right, rear
    cost = 72,
    command = 2,
    aliases = { "Bothan Missile Cruiser {NR} [Nexus]" }
})

----new republic squadrons
defender_NR = {
    mesh = CUSTOM_ASSETS .. "squadrons/new_rep/defender/mesh.obj",
    health = 3,
    move = 4,
    defense_tokens = {}
}
Squadron:new(defender_NR, NR_L_SQUAD, {
    name = "Defender Starfighter Squadron",
    front = "https://images.swarmada.wiki/images/defender-starfighter-squadron-new-republic-nexus.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/new_rep/defender/defender_base_texture.webp",
    cost = 8,
    aliases = {"Defender Starfighter Squadron {NR} [Nexus]" }
})
Squadron:new(defender_NR, NR_L_SQUAD, {
    name = "Mara Jade",
    front = "https://images.swarmada.wiki/images/mara-jade-defender-starfighter-squadron-new-republic-nexus.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/new_rep/defender/defender_ace_texture.webp",
    cost = 15,
    aliases = {"Mara Jade - Defender Starfighter Squadron {NR} [Nexus]" },
    defense_tokens = {DEF_BRACE, DEF_SCATTER}
})

kwing = {
    mesh = CUSTOM_ASSETS .. "squadrons/new_rep/kwing/mesh.obj",
    health = 7,
    move = 2,
    defense_tokens = {}
}
Squadron:new(kwing, NR_L_SQUAD, {
    name = "K-wing Squadron",
    front = "https://images.swarmada.wiki/images/k-wing-squadron-new-republic-nexus.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/new_rep/kwing/diffuse.jpg",
    cost = 18,
    aliases = {"K-wing Squadron {NR} [Nexus]", "K-wing Squadron [Nexus]" }
})
Squadron:new(kwing, NR_L_SQUAD, {
    name = "Miranda Doni",
    front = "https://images.swarmada.wiki/images/miranda-doni-k-wing-squadron-new-republic-nexus.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/new_rep/kwing/ace_diffuse.jpg",
    cost = 23,
    aliases = {"Miranda Doni - K-wing Squadron {NR} [Nexus]", "Miranda Doni - K-wing Squadron [Nexus]" },
    defense_tokens = {DEF_BRACE, DEF_BRACE}
})

Squadron:new(xwing, NR_L_SQUAD, {
	name = "X-wing Squadron {NR}",
    front =     "https://images.swarmada.wiki/images/x-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/xwing_diffuse.jpg",
    cost = 13,
    aliases = {'X-wing Squadron {NR} [Nexus]'}
})
Squadron:new(xwing, NR_L_SQUAD, {
	name = "Wedge Antilles {NR}",
    front =     "https://images.swarmada.wiki/images/wedge-antilles-x-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/xwing_ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 19,
    aliases = {"Wedge Antilles - X-wing Squadron {NR} [Nexus]"}
})
Squadron:new(xwing, NR_L_SQUAD, {
	name = "Tycho Celchu {NR}",
    front =     "https://images.swarmada.wiki/images/tycho-celchu-x-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/xwing_ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 18,
    aliases = {"Tycho Celchu - X-wing Squadron {NR} [Nexus]"}
})
Squadron:new(xwing, NR_L_SQUAD, {
	name = "Luke Skywalker (X-wing) {NR}",
    front =     "https://images.swarmada.wiki/images/luke-skywalker-x-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/xwing_ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 18,
    aliases = {"Luke Skywalker - X-wing Squadron {NR} [Nexus]"}
})

Squadron:new(ewing, NR_L_SQUAD, {
	name = "E-wing Squadron {NR}",
    front =     "https://images.swarmada.wiki/images/e-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/ewing_diffuse.jpg",
    cost = 14,
    aliases = {'E-wing Squadron {NR} [Nexus]'}
})
Squadron:new(ewing, NR_L_SQUAD, {
	name = "Corran Horn {NR}",
    front =     "https://images.swarmada.wiki/images/corran-horn-e-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/ewing_ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 20,
    aliases = {"Corran Horn - E-wing Squadron {NR} [Nexus]"}
})
Squadron:new(ewing, NR_L_SQUAD, {
	name = "Gavin Darklighter {NR}",
    front =     "https://images.swarmada.wiki/images/gavin-darklighter-e-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/ewing_ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 21,
    aliases = {"Gavin Darklighter - E-wing Squadron {NR} [Nexus]"}
})
Squadron:new(ewing, NR_L_SQUAD, {
	name = "Luke Skywalker (E-wing) {NR}",
    front =     "https://images.swarmada.wiki/images/luke-skywalker-e-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/ewing_ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 23,
    aliases = {"Luke Skywalker - E-wing Squadron {NR} [Nexus]"}
})

Squadron:new(bwing, NR_L_SQUAD, {
	name = "B-wing Squadron {NR}",
    front =     "https://images.swarmada.wiki/images/b-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/bwing_diffuse.jpg",
    cost = 14,
    aliases = {'B-Wing Squadron {NR} [Nexus]'}
})
Squadron:new(bwing, NR_L_SQUAD, {
	name = "Keyan Farlander {NR}",
    front =     "https://images.swarmada.wiki/images/keyan-farlander-b-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/bwing_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 18,
    aliases = {'Keyan Farlander - B-Wing Squadron {NR} [Nexus]'}
})

Squadron:new(awing, NR_L_SQUAD, {
	name = "A-wing Squadron {NR}",
    front =     "https://images.swarmada.wiki/images/a-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/awing_diffuse.jpg",
    cost = 11,
    aliases = {'A-wing Squadron {NR} [Nexus]'}
})
Squadron:new(awing, NR_L_SQUAD, {
	name = "Pash Cracken (A-wing) {NR}",
    front =     "https://images.swarmada.wiki/images/pash-cracken-a-wing-squadron-new-republic-nexus.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/new_rep/dup/awing_ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 18,
    aliases = {"Pash Cracken - A-wing Squadron {NR} [Nexus]"}
})

----first order ships/squadrons

Ship:new(LargeShip, FO_L_SHIP, {
    name = "Resurgent I-class Star Destroyer",
    front = CUSTOM_ASSETS .. "ships/first_order/resurgent/resurgent.jpg",
    mesh = CUSTOM_ASSETS .. "ships/first_order/resurgent/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/first_order/resurgent/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/first_order/resurgent/ruler.obj",
    maneuver = { { "I" }, { "I", "I" },{"-","I","I"} },
    defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_SALVO},
    shields = { 5, 4, 4, 3 }, -- Front, left, right, rear
    cost = 130,
    command = 3,
    aliases = { "Resurgent I-class Star Destroyer {FO} [Nexus]" }
})

Ship:new(MediumShip, FO_L_SHIP, {
    name = "Maxima A-class Heavy Cruiser",
    front = CUSTOM_ASSETS .. "ships/first_order/maxima/maxima.jpg",
    mesh = CUSTOM_ASSETS .. "ships/first_order/maxima/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/first_order/maxima/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/first_order/maxima/ruler.obj",
    maneuver = { { "II" }, { "I", "I" },{"I","I","-"} },
    defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE},
    shields = { 3, 3, 3, 1 }, -- Front, left, right, rear
    cost = 78,
    command = 3,
    aliases = { "Maxima A-class Heavy Cruiser {FO} [Nexus]" }
})

Ship:new(SmallShip, FO_L_SHIP, {
    name = "Dissident-class Light Cruiser",
    front = CUSTOM_ASSETS .. "ships/first_order/dissident/dissident.jpg",
    mesh = CUSTOM_ASSETS .. "ships/first_order/dissident/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/first_order/dissident/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/first_order/dissident/ruler.obj",
    maneuver = { { "II" }, { "II", "I" },{"II","I","-"},{"II","I","-","-"} },
    defense_tokens = { DEF_REDIRECT, DEF_EVADE, DEF_EVADE},
    shields = { 2, 2, 2, 1 }, -- Front, left, right, rear
    cost = 45,
    command = 1,
    aliases = { "Dissident-class Light Cruiser {FO} [Nexus]" }
})

tie_fo = {
    mesh = CUSTOM_ASSETS .. "squadrons/first_order/tie_fo/mesh.obj",
    health = 4,
    move = 4,
    defense_tokens = {}
}
Squadron:new(tie_fo, FO_L_SQUAD, {
    name = "TIE/fo Fighter Squadron",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_fo/tie_fo.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_fo/diffuse.jpg",
    cost = 9,
    aliases = { "TIE/fo Fighter Squadron {FO} [Nexus]" }
})
Squadron:new(tie_fo, FO_L_SQUAD, {
    name = "Commander Malarus",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_fo/malarus.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_fo/ace_diffuse.jpg",
    cost = 16,
    aliases = { "Commander Malarus - TIE/fo Fighter Squadron {FO} [Nexus]" },
    defense_tokens = {DEF_SCATTER, DEF_BRACE}
})

tie_se = {
    mesh = CUSTOM_ASSETS .. "squadrons/first_order/tie_se/mesh.obj",
    health = 5,
    move = 4,
    defense_tokens = {}
}
Squadron:new(tie_se, FO_L_SQUAD, {
    name = "TIE/se Fighter Squadron",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_se/tie_se.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_se/diffuse.jpg",
    cost = 10,
    aliases = { "TIE/se Fighter Squadron {FO} [Nexus]" }
})
Squadron:new(tie_se, FO_L_SQUAD, {
    name = "Jul Jerjerrod",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_se/malarus.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_se/ace_diffuse.jpg",
    cost = 16,
    aliases = { "Jul Jerjerrod - TIE/se Fighter Squadron {FO} [Nexus]" },
    defense_tokens = {DEF_BRACE, DEF_BRACE}
})

tie_vn = {
    mesh = CUSTOM_ASSETS .. "squadrons/first_order/tie_vn/mesh.obj",
    health = 6,
    move = 5,
    defense_tokens = {}
}
Squadron:new(tie_vn, FO_L_SQUAD, {
    name = "TIE/vn Silencer Squadron",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_vn/tie_vn.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_vn/diffuse.jpg",
    cost = 17,
    aliases = { "TIE/vn Silencer Squadron {FO} [Nexus]" }
})
Squadron:new(tie_vn, FO_L_SQUAD, {
    name = "Kylo Ren",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_vn/malarus.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_vn/ace_diffuse.jpg",
    cost = 26,
    aliases = { "Kylo Ren - TIE/vn Silencer Squadron {FO} [Nexus]" },
    defense_tokens = {DEF_BRACE, DEF_BRACE}
})

tie_wi = {
    mesh = CUSTOM_ASSETS .. "squadrons/first_order/tie_wi/mesh.obj",
    health = 3,
    move = 5,
    defense_tokens = {}
}
Squadron:new(tie_wi, FO_L_SQUAD, {
    name = "TIE/wi Whisper Squadron",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_wi/tie_wi.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_wi/diffuse.jpg",
    cost = 12,
    aliases = { "TIE/wi Whisper Squadron {FO} [Nexus]" }
})
Squadron:new(tie_wi, FO_L_SQUAD, {
    name = "Wrath",
    front = CUSTOM_ASSETS .. "squadrons/first_order/tie_wi/malarus.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/first_order/tie_wi/ace_diffuse.jpg",
    cost = 16,
    aliases = { "Wrath - TIE/wi Whisper Squadron {FO} [Nexus]" },
    defense_tokens = {DEF_SCATTER, DEF_BRACE}
})

----resistance ships/squadrons

Ship:new(LargeShip, RESIST_L_SHIP, {
    name = "MC85 Star Cruiser",
    front = CUSTOM_ASSETS .. "ships/resist/mc85/mc85.jpg",
    mesh = CUSTOM_ASSETS .. "ships/resist/mc85/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/resist/mc85/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/resist/mc85/ruler.obj",
    maneuver = { { "I" }, { "I", "I" },{"-","I","I"} },
    defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT},
    shields = { 5, 4, 4, 4 }, -- Front, left, right, rear
    cost = 140,
    command = 3,
    aliases = { "MC85 Star Cruiser {Resist} [Nexus]" }
})

Ship:new(SmallShip, RESIST_L_SHIP, {
    name = "Free Virgillia-class Bunkerbuster",
    front = CUSTOM_ASSETS .. "ships/resist/free-virgillia/free-virgillia.jpg",
    mesh = CUSTOM_ASSETS .. "ships/resist/free-virgillia/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/resist/free-virgillia/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/resist/free-virgillia/ruler.obj",
    maneuver = { { "II" }, { "I", "II" },{"-","I","II"} },
    defense_tokens = { DEF_REDIRECT, DEF_CONTAIN, DEF_BRACE, DEF_REDIRECT},
    shields = { 4, 2, 2, 3 }, -- Front, left, right, rear
    cost = 65,
    command = 2,
    aliases = { "Free Virgillia-class Bunkerbuster {Resist} [Nexus]" }
})

Ship:new(SmallShip, RESIST_L_SHIP, {
    name = "Nebulon-C Escort Frigate",
    front = CUSTOM_ASSETS .. "ships/resist/neb-c/neb-c.jpg",
    mesh = CUSTOM_ASSETS .. "ships/resist/neb-c/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "ships/resist/neb-c/diffuse.jpg",
    ruler = CUSTOM_ASSETS .. "ships/resist/neb-c/ruler.obj",
    maneuver = { { "I" }, { "I", "II" },{"-","I","II"} },
    defense_tokens = { DEF_EVADE, DEF_BRACE, DEF_BRACE},
    shields = { 3, 2, 2, 2 }, -- Front, left, right, rear
    cost = 58,
    command = 2,
    aliases = { "Nebulon-C Escort Frigate {Resist} [Nexus]" }
})

bsf17 = {
    mesh = CUSTOM_ASSETS .. "squadrons/resist/bsf17/mesh.obj",
    health = 8,
    move = 2,
    defense_tokens = {}
}
Squadron:new(bsf17, RESIST_L_SQUAD, {
    name = "B/SF-17 Starfortress",
    front = CUSTOM_ASSETS .. "squadrons/resist/bsf17/bsf17.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/bsf17/diffuse.jpg",
    cost = 21,
    aliases = { "B/SF-17 Starfortress {Resist} [Nexus]" }
})
Squadron:new(bsf17, RESIST_L_SQUAD, {
    name = "Paige Tico",
    front = CUSTOM_ASSETS .. "squadrons/resist/bsf17/paige-tico.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/bsf17/ace_diffuse.jpg",
    cost = 25,
    aliases = { "Paige Tico - B/SF-17 Starfortress {Resist} [Nexus]" },
    defense_tokens = {DEF_BRACE}
})

t70_xwing = {
    mesh = CUSTOM_ASSETS .. "squadrons/resist/t70_xwing/mesh.obj",
    health = 5,
    move = 3,
    defense_tokens = {}
}
Squadron:new(t70_xwing, RESIST_L_SQUAD, {
    name = "T-70 X-wing Squadron",
    front = CUSTOM_ASSETS .. "squadrons/resist/t70_xwing/t70_xwing.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/t70_xwing/diffuse.jpg",
    cost = 13,
    aliases = { "T-70 X-wing Squadron {Resist} [Nexus]" }
})
Squadron:new(t70_xwing, RESIST_L_SQUAD, {
    name = "Poe Dameron",
    front = CUSTOM_ASSETS .. "squadrons/resist/t70_xwing/paige-tico.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/t70_xwing/ace_diffuse.jpg",
    cost = 20,
    aliases = { "Poe Dameron - T-70 X-wing Squadron {Resist} [Nexus]" },
    defense_tokens = {DEF_BRACE, DEF_BRACE}
})

nr2_ywing = {
    mesh = CUSTOM_ASSETS .. "squadrons/resist/nr2_ywing/mesh.obj",
    health = 6,
    move = 4,
    defense_tokens = {}
}
Squadron:new(nr2_ywing, RESIST_L_SQUAD, {
    name = "BTA-NR2 Y-wing Squadron",
    front = CUSTOM_ASSETS .. "squadrons/resist/nr2_ywing/nr2_ywing.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/nr2_ywing/diffuse.jpg",
    cost = 12,
    aliases = { "BTA-NR2 Y-wing Squadron {Resist} [Nexus]" }
})
Squadron:new(nr2_ywing, RESIST_L_SQUAD, {
    name = "Zorii Bliss",
    front = CUSTOM_ASSETS .. "squadrons/resist/nr2_ywing/paige-tico.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/nr2_ywing/ace_diffuse.jpg",
    cost = 19,
    aliases = { "Zorii Bliss - BTA-NR2 Y-wing Squadron {Resist} [Nexus]" },
    defense_tokens = {DEF_BRACE, DEF_BRACE}
})

rz2_awing = {
    mesh = CUSTOM_ASSETS .. "squadrons/resist/rz2_awing/mesh.obj",
    health = 4,
    move = 5,
    defense_tokens = {}
}
Squadron:new(rz2_awing, RESIST_L_SQUAD, {
    name = "RZ-2 A-wing Squadron",
    front = CUSTOM_ASSETS .. "squadrons/resist/rz2_awing/rz2_awing.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/rz2_awing/diffuse.jpg",
    cost = 11,
    aliases = { "RZ-2 A-wing Squadron {Resist} [Nexus]" }
})
Squadron:new(rz2_awing, RESIST_L_SQUAD, {
    name = "Tallissan Lintra",
    front = CUSTOM_ASSETS .. "squadrons/resist/rz2_awing/paige-tico.jpg",
    diffuse = CUSTOM_ASSETS .. "squadrons/resist/rz2_awing/ace_diffuse.jpg",
    cost = 16,
    aliases = { "Tallissan Lintra - RZ-2 A-wing Squadron {Resist} [Nexus]" },
    defense_tokens = {DEF_BRACE}
})

----proxy ships/squadrons
    
    diy_squad = {
        front =     CUSTOM_ASSETS.."diy/DIY_squad_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/squadron/mesh.obj",
        cost = 1,
        health = 4,
        move = 5,
        defense_tokens = {}
    }
    Squadron:new(diy_squad, PROXY_SQUAD, {
        name = "Homebrew Generic Squadron",
        diffuse =   CUSTOM_ASSETS.."diy/squadron/gen_diffuse.jpg",
        aliases = {"Homebrew Generic Squadron [Proxy]"},
    })
    Squadron:new(diy_squad, PROXY_SQUAD, {
        name = "Homebrew NTA Squadron",
        diffuse =   CUSTOM_ASSETS.."diy/squadron/nta_diffuse.jpg",
        aliases = {"Homebrew NTA Squadron [Proxy]"},
    })
    Squadron:new(diy_squad, PROXY_SQUAD, {
        name = "Homebrew Ace Squadron",
        diffuse =   CUSTOM_ASSETS.."diy/squadron/ace_diffuse.jpg",
        aliases = {"Homebrew Ace Squadron [Proxy]"},
        defense_tokens = {DEF_BRACE, DEF_EVADE, DEF_SCATTER}
    })

    Ship:new(SmallShip,PROXY_SHIP, {
        name = "Homebrew Small Ship",
        front =     CUSTOM_ASSETS.."diy/DIY_ship_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/small/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."diy/small/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."diy/small/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I","I"},{"I","I","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_EVADE,DEF_SALVO,DEF_SCATTER},
        shields = {1,1,1,1},
        cost = 1,
        aliases = {"Homebrew Small Ship [Proxy]"},
        command = 2
    })
    Ship:new(MediumShip,PROXY_SHIP, {
        name = "Homebrew Medium Ship",
        front =     CUSTOM_ASSETS.."diy/DIY_ship_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/med/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."diy/med/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."diy/med/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I","I"},{"I","I","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_EVADE,DEF_SALVO,DEF_SCATTER},
        shields = {1,1,1,1},
        cost = 1,
        aliases = {"Homebrew Medium Ship [Proxy]"},
        command = 3
    })
    Ship:new(LargeShip,PROXY_SHIP,{
        name = "Homebrew Large Ship",
        front =     CUSTOM_ASSETS.."diy/DIY_ship_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/large/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."diy/large/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."diy/large/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I","I"},{"I","I","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_EVADE,DEF_SALVO,DEF_SCATTER},
        shields = {1,1,1,1},
        cost = 1,
        aliases = {"Homebrew Large Ship [Proxy]"},
        command = 4
    })
    Ship:new(HugeShip,PROXY_SHIP,{
        name = "Homebrew Huge Ship",
        front =     CUSTOM_ASSETS.."diy/DIY_ship_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/huge/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."diy/huge/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."diy/huge/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I","I"},{"I","I","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_EVADE,DEF_SALVO,DEF_SCATTER},
        shields = {1,1,1,1,1,1},
        cost = 1,
        aliases = {"Homebrew Huge Ship [Proxy]"},
        command = 4
    })
    Ship:new(ShortHugeShip,PROXY_SHIP,{
        name = "Homebrew Short-Huge Ship",
        front =     CUSTOM_ASSETS.."diy/DIY_ship_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/shorthuge/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."diy/shorthuge/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."diy/shorthuge/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I","I"},{"I","I","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_EVADE,DEF_SALVO,DEF_SCATTER},
        shields = {1,1,1,1,1,1},
        cost = 1,
        aliases = {"Homebrew Short-Huge Ship [Proxy]"},
        command = 4
    })
    Ship:new(WideHugeShip,PROXY_SHIP,{
        name = "Homebrew Wide-Huge Ship",
        front =     CUSTOM_ASSETS.."diy/DIY_ship_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/widehuge/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."diy/widehuge/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."diy/widehuge/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I","I"},{"I","I","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_EVADE,DEF_SALVO,DEF_SCATTER},
        shields = {1,1,1,1,1,1},
        cost = 1,
        aliases = {"Homebrew Wide-Huge Ship [Proxy]"},
        command = 4
    })
    Ship:new(MegaWideHugeShip,PROXY_SHIP,{
        name = "Homebrew Mega-Wide-Huge Ship",
        front =     CUSTOM_ASSETS.."diy/DIY_ship_card.jpg",
        mesh =      CUSTOM_ASSETS.."diy/megawidehuge/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."diy/megawidehuge/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."diy/megawidehuge/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I","I"},{"I","I","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_EVADE,DEF_SALVO,DEF_SCATTER},
        shields = {1,1,1,1,1,1},
        cost = 1,
        aliases = {"Homebrew Mega-Wide-Huge Ship [Proxy]"},
        command = 4
    })

    Ship:new(MediumShip,PROXY_SHIP,{
        name = "Ton-Falk-class Escort Carrier",
        front =     CUSTOM_ASSETS.."ships/empire/ton-falk/ton-falk-card.jpg",
        mesh =      CUSTOM_ASSETS.."ships/empire/ton-falk/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."ships/empire/ton-falk/diffuse.jpg",
        ruler =     ASSETS_ROOT.."ships/empire/quasar/ruler.obj",
        maneuver = {{"II"},{"I","I"},{"-","I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT},
        shields = {2,2,2,1},
        cost = 54,
        aliases = {"Ton-Falk-class Escort Carrier [Proxy]"},
        command = 2
    })
    Ship:new(MediumShip,PROXY_SHIP, {
        name = "Cantwell-class Arrestor Cruiser",
        front =     CUSTOM_ASSETS.."ships/empire/cantwell/cantwell-interdictor-proxy.jpg",
        mesh =      CUSTOM_ASSETS.."ships/empire/cantwell/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."ships/empire/cantwell/diffuse.jpg",
        ruler =     CUSTOM_ASSETS.."ships/empire/interdictor/ruler.obj",
        maneuver = {{"I"},{"I","I"}},
        defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
        shields = {3,2,2,2},
        cost = 93,
        aliases = {"Cantwell-class Arrestor Cruiser [Proxy]"},
        command = 2
    })
    Ship:new(LargeShip,PROXY_SHIP,{
        name = "Aggressor-class Star Destroyer",
        front =     CUSTOM_ASSETS.."ships/scum/aggressor/aggressor-proxy-card.jpg",
        mesh =      CUSTOM_ASSETS.."ships/scum/aggressor/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."ships/scum/aggressor/diffuse.jpg",
        ruler =     ASSETS_ROOT.."ships/empire/onager/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I",'-'}},
        defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_SALVO},
        shields = {5,2,2,1},
        cost = 116,
        aliases = {"Aggressor-class Star Destroyer [Proxy]"},
        command = 3
    })
    Ship:new(LargeShip,PROXY_SHIP,{
        name = "Conqueror-class Star Destroyer",
        front =     CUSTOM_ASSETS.."ships/empire/conqueror/conqueror-proxy-card.jpg",
        mesh =      CUSTOM_ASSETS.."ships/empire/conqueror/mesh.obj",
        diffuse =   CUSTOM_ASSETS.."ships/empire/conqueror/diffuse.jpg",
        ruler =     ASSETS_ROOT.."ships/empire/onager/ruler.obj",
        maneuver = {{"I"},{"I","I"},{"I","I",'-'}},
        defense_tokens = {DEF_BRACE, DEF_REDIRECT, DEF_SALVO},
        shields = {5,2,2,1},
        cost = 120,
        aliases = {"Conqueror-class Star Destroyer [Proxy]"},
        command = 3
    })

    Squadron:new(PROXY_SQUAD, {
        name = "TIE Hunter Squadron",
        front =     CUSTOM_ASSETS.."squadrons/empire/tie_hunter/tie-hunter-proxy.jpg",
        diffuse =   CUSTOM_ASSETS.."squadrons/empire/tie_hunter/diffuse.jpg",
        mesh =      CUSTOM_ASSETS.."squadrons/empire/tie_hunter/mesh.obj",
        cost = 13,
        aliases = {"TIE Hunter Squadron [Proxy]"},
        health = 5,
        move = 4,
        defense_tokens = {}
    })

----#include defs/separatist/squadrons

-- Base Armada Upgrades
---CUSTOM_ASSETS.."cards/.updated/upgrades/.jpg"

----#include defs/cards/commander
Commander = {
    type="Commander",
    back = CUSTOM_ASSETS.."cards/commander/back.jpg"
}
--rebel
Rebel = {
    factions={"Rebellion"}
}
Card:new(Commander,Rebel,{name="Admiral Ackbar",  front="https://images.swarmada.wiki/images/admiral-ackbar-commander.webp", cost=38})
Card:new(Commander,Rebel,{name="Admiral Raddus",  front="https://images.swarmada.wiki/images/admiral-raddus-commander.webp", cost=26})
Card:new(Commander,Rebel,{name="Commander Sato",  front="https://images.swarmada.wiki/images/commander-sato-commander.webp", cost=27})
Card:new(Commander,Rebel,{name="Garm Bel Iblis",  front="https://images.swarmada.wiki/images/garm-bel-iblis-commander.webp", cost=25})
Card:new(Commander,Rebel,{name="General Cracken",  front="https://images.swarmada.wiki/images/general-cracken-commander.webp", cost=26})
Card:new(Commander,Rebel,{name="General Dodonna",  front="https://images.swarmada.wiki/images/general-dodonna-commander.webp", cost=20})
Card:new(Commander,Rebel,{name="General Madine",  front="https://images.swarmada.wiki/images/general-madine-commander-errata.webp", cost=30})
Card:new(Commander,Rebel,{name="General Rieekan",  front="https://images.swarmada.wiki/images/general-rieekan-commander.webp", cost=34})
Card:new(Commander,Rebel,{name="Kyrsta Agate",  front="https://images.swarmada.wiki/images/kyrsta-agate-commander.webp", cost=25})
Card:new(Commander,Rebel,{name="Leia Organa",  front="https://images.swarmada.wiki/images/leia-organa-commander.webp", cost=28})
Card:new(Commander,Rebel,{name="Mon Mothma",  front="https://images.swarmada.wiki/images/mon-mothma-commander.webp", cost=27})
Card:new(Commander,Rebel,{name="General Draven",  front="https://images.swarmada.wiki/images/general-draven-commander-errata.webp", cost=20})

Empire = {
    factions={"Empire"}
}
--imperial
Card:new(Commander,Empire,{name="Admiral Konstantine",  front="https://images.swarmada.wiki/images/admiral-konstantine-commander.webp", cost=23})
Card:new(Commander,Empire,{name="Admiral Motti",  front="https://images.swarmada.wiki/images/admiral-motti-commander.webp", cost=24})
Card:new(Commander,Empire,{name="Admiral Ozzel",  front="https://images.swarmada.wiki/images/admiral-ozzel-commander.webp", cost=20})
Card:new(Commander,Empire,{name="Admiral Piett",  front="https://images.swarmada.wiki/images/admiral-piett-commander.webp", cost=22})
Card:new(Commander,Empire,{name="Admiral Screed",  front="https://images.swarmada.wiki/images/admiral-screed-commander-errata.webp", cost=24})
Card:new(Commander,Empire,{name="Admiral Sloane",  front="https://images.swarmada.wiki/images/admiral-sloane-commander.webp", cost=24})
Card:new(Commander,Empire,{name="Darth Vader",  front="https://images.swarmada.wiki/images/darth-vader-commander-errata.webp", cost=34})
Card:new(Commander,Empire,{name="Emperor Palpatine",  front="https://images.swarmada.wiki/images/emperor-palpatine-commander.webp", cost=35})
Card:new(Commander,Empire,{name="General Romodi",  front="https://images.swarmada.wiki/images/general-romodi-commander.webp", cost=28})
Card:new(Commander,Empire,{name="General Tagge",  front="https://images.swarmada.wiki/images/general-tagge-commander.webp", cost=25})
Card:new(Commander,Empire,{name="Grand Admiral Thrawn",  front="https://images.swarmada.wiki/images/grand-admiral-thrawn-commander.webp", cost=32})
Card:new(Commander,Empire,{name="Grand Moff Tarkin",  front="https://images.swarmada.wiki/images/grand-moff-tarkin-commander.webp", cost=28})
Card:new(Commander,Empire,{name="Moff Jerjerrod",  front="https://images.swarmada.wiki/images/moff-jerjerrod-commander.webp", cost=23})

Republic = {
    factions={"Republic"}
}
--republic
Card:new(Commander,Republic,{name="Bail Organa",  front="https://images.swarmada.wiki/images/bail-organa-commander.webp", cost=28})
Card:new(Commander,Republic,{name="Obi-Wan Kenobi",  front="https://images.swarmada.wiki/images/obi-wan-kenobi-commander-errata.webp", cost=22, aliases = {"Obi Wan Kenobi"}})
Card:new(Commander,Republic,{name="Luminara Unduli",  front="https://images.swarmada.wiki/images/luminara-unduli-commander.webp", cost=25})
Card:new(Commander,Republic,{name="Admiral Tarkin",  front="https://images.swarmada.wiki/images/admiral-tarkin-commander.webp", cost=30})
Card:new(Commander,Republic,{name="Admiral Yularen", front="https://images.swarmada.wiki/images/admiral-yularen-commander.webp", cost=24})
Card:new(Commander,Republic,{name="Plo Koon", front="https://images.swarmada.wiki/images/plo-koon-commander.webp", cost=26})
Card:new(Commander,Republic,{name="Anakin Skywalker",  front="https://images.swarmada.wiki/images/anakin-skywalker-commander-errata.webp", cost=27})

Separatist = {
    factions={"Separatist"}
}
--separatist
Card:new(Commander,Separatist,{name="Count Dooku",  front="https://images.swarmada.wiki/images/count-dooku-commander-errata.webp", cost=27})
Card:new(Commander,Separatist,{name="Kraken",  front="https://images.swarmada.wiki/images/kraken-commander.webp", cost=30})
Card:new(Commander,Separatist,{name="General Grievous",  front="https://images.swarmada.wiki/images/general-grievous-commander.webp", cost=20})
Card:new(Commander,Separatist,{name="Admiral Trench", front="https://images.swarmada.wiki/images/admiral-trench-commander-errata.webp", cost=32})
Card:new(Commander,Separatist,{name="Mar Tuuk", front="https://images.swarmada.wiki/images/mar-tuuk-commander.webp", cost=28})
Card:new(Commander,Separatist,{name="TF-1726", front="https://images.swarmada.wiki/images/tf-1726-commander.webp", cost=26})

----#include defs/cards/commander
----#include defs/cards/defensive_retrofit
DefensiveRetrofit = {
    type="DefensiveRetrofit",
    back = CUSTOM_ASSETS.."cards/defretro/back.jpg"
}
CloneWars = {
    factions={"Republic","Separatist"}
}
Card:new(DefensiveRetrofit,CloneWars,{name="Thermal Shields", front="https://images.swarmada.wiki/images/thermal-shields.webp", cost=5})

Card:new(DefensiveRetrofit,{name="Advanced Projectors", front="https://images.swarmada.wiki/images/advanced-projectors.webp", cost=6})
Card:new(DefensiveRetrofit,{name="Cluster Bombs", front="https://images.swarmada.wiki/images/cluster-bombs.webp", cost=5})
Card:new(DefensiveRetrofit,{name="Early Warning System", front="https://images.swarmada.wiki/images/early-warning-system.webp", cost=7})
Card:new(DefensiveRetrofit,{name="Electronic Countermeasures", front="https://images.swarmada.wiki/images/electronic-countermeasures.webp", cost=7})
Card:new(DefensiveRetrofit,{name="Reactive Gunnery", front="https://images.swarmada.wiki/images/reactive-gunnery.webp", cost=4})
Card:new(DefensiveRetrofit,{name="Redundant Shields", front="https://images.swarmada.wiki/images/redundant-shields.webp", cost=8})
Card:new(DefensiveRetrofit,{name="Reinforced Blast Doors", front="https://images.swarmada.wiki/images/reinforced-blast-doors.webp", cost=5})

----#include defs/cards/defensive_retrofit
----#include defs/cards/experimental_retrofit
ExperimentalRetrofit = {
    type="ExperimentalRetrofit",
    back = CUSTOM_ASSETS.."cards/exp/back.jpg"
}
Card:new(ExperimentalRetrofit,{name="G-8 Experimental Projector", front="https://i.imgur.com/DUzGkon.jpg", cost=8})
Card:new(ExperimentalRetrofit,{name="G7-X Grav Well Projector", front="https://i.imgur.com/BaMEJzl.jpg", cost=2})
Card:new(ExperimentalRetrofit,{name="Grav Shift Reroute", front=CUSTOM_ASSETS.."cards/.amg2025/gsr.jpg", cost=2})
Card:new(ExperimentalRetrofit,{name="Targeting Scrambler", front="https://i.imgur.com/KoUrM8N.jpg", cost=5})

----#include defs/cards/experimental_retrofit
----#include defs/cards/fleet_command
FleetCommand = {
    type="FleetCommand",
    back = CUSTOM_ASSETS.."cards/fleetcom/back.jpg"
}
CloneWars = {
    factions={"Republic","Separatist"}
}
Card:new(FleetCommand,{name="All Fighters, Follow Me!", front="https://images.swarmada.wiki/images/all-fighters-follow-me.webp", cost=5})
Card:new(FleetCommand,{name="Entrapment Formation!", front="https://images.swarmada.wiki/images/entrapment-formation.webp", cost=5})
Card:new(FleetCommand,{name="Intensify Firepower!", front="https://images.swarmada.wiki/images/intensify-firepower.webp", cost=6})
Card:new(FleetCommand,{name="Shields to Maximum!", front="https://images.swarmada.wiki/images/shields-to-maximum.webp", cost=6})
Card:new(FleetCommand,{name="Take Evasive Action!", front="https://images.swarmada.wiki/images/take-evasive-action.webp", cost=6})

Card:new(FleetCommand,Republic,{name="Mercy Mission", front="https://images.swarmada.wiki/images/mercy-mission-errata.webp", cost=5})
Card:new(FleetCommand,Separatist,{name="Jedi Hostage", front="https://images.swarmada.wiki/images/jedi-hostage.webp", cost=3})
Card:new(FleetCommand,CloneWars,{name="Hot Landing", front="https://images.swarmada.wiki/images/hot-landing.webp", cost=3})

----#include defs/cards/fleet_command
----#include defs/cards/fleet_support
FleetSupport = {
    type="FleetSupport",
    back = CUSTOM_ASSETS.."cards/fleetsup/back.jpg"
}
Card:new(FleetSupport,{name="Bomber Command Center", front="https://images.swarmada.wiki/images/bomber-command-center.webp", cost=8})
Card:new(FleetSupport,{name="Comms Net", front="https://images.swarmada.wiki/images/comms-net.webp", cost=2})
Card:new(FleetSupport,{name="Jamming Field", front="https://images.swarmada.wiki/images/jamming-field.webp", cost=2})
Card:new(FleetSupport,{name="Munitions Resupply", front="https://images.swarmada.wiki/images/munitions-resupply.webp", cost=3})
Card:new(FleetSupport,{name="Parts Resupply", front="https://images.swarmada.wiki/images/parts-resupply.webp", cost=3})
Card:new(FleetSupport,{name="Repair Crews", front="https://images.swarmada.wiki/images/repair-crews-errata.webp", cost=3})
Card:new(FleetSupport,{name="Slicer Tools", front="https://images.swarmada.wiki/images/slicer-tools-errata.webp", cost=7})

----#include defs/cards/fleet_support
----#include defs/cards/ion_cannons
IonCannons = {
    type="IonCannons",
    back = CUSTOM_ASSETS.."cards/ion/back.jpg"
}
Card:new(IonCannons,{name="Heavy Ion Emplacements", front="https://images.swarmada.wiki/images/heavy-ion-emplacements.webp", cost=9})
Card:new(IonCannons,{name="High-Capacity Ion Turbines", front="https://images.swarmada.wiki/images/high-capacity-ion-turbines-errata.webp", cost=6})
Card:new(IonCannons,{name="Ion Cannon Batteries", front="https://images.swarmada.wiki/images/ion-cannon-batteries.webp", cost=5})
Card:new(IonCannons,{name="Leading Shots", front="https://images.swarmada.wiki/images/leading-shots-errata.webp", cost=5})
Card:new(IonCannons,{name="MS-1 Ion Cannons", front="https://i.imgur.com/WJpPDTH.jpg", cost=2, aliases={"MS-1 Ion Cannon"}})
Card:new(IonCannons,{name="NK-7 Ion Cannons", front="https://images.swarmada.wiki/images/nk-7-ion-cannons-errata.webp", cost=6})
Card:new(IonCannons,{name="Overload Pulse", front="https://images.swarmada.wiki/images/overload-pulse-errata.webp", cost=6})
Card:new(IonCannons,{name="SW-7 Ion Batteries", front="https://images.swarmada.wiki/images/sw-7-ion-batteries.webp", cost=5})
Card:new(IonCannons,{name="Point Defense Ion Cannons", front="https://images.swarmada.wiki/images/point-defense-ion-cannons-errata.webp", cost=6})

----#include defs/cards/ion_cannons
----#include defs/cards/offensive_retrofit
OffensiveRetrofit = {
    type="OffensiveRetrofit",
    back = CUSTOM_ASSETS.."cards/offretro/back.jpg"
}
--republic
Card:new(OffensiveRetrofit,Republic,{name="Hyperspace Rings", front="https://images.swarmada.wiki/images/hyperspace-rings.webp", cost=3})
Card:new(OffensiveRetrofit,Republic,{name="SPHA-T", front="https://images.swarmada.wiki/images/spha-t.webp", cost=7})

--separatist
Card:new(OffensiveRetrofit,Separatist,{name="Hyperwave Signal Boost", front="https://images.swarmada.wiki/images/hyperwave-signal-boost.webp", cost=3})
Card:new(OffensiveRetrofit,Separatist,{name="B2 Rocket Troopers", front="https://images.swarmada.wiki/images/b2-rocket-troopers.webp", cost=7})

--generic
Card:new(OffensiveRetrofit,{name="Advanced Transponder Net", front="https://images.swarmada.wiki/images/advanced-transponder-net.webp", cost=5}) --modification)
Card:new(OffensiveRetrofit,{name="Boosted Comms", front="https://images.swarmada.wiki/images/boosted-comms.webp", cost=4})
Card:new(OffensiveRetrofit,{name="Disposable Capacitors", front="https://images.swarmada.wiki/images/disposable-capacitors.webp", cost=3})
Card:new(OffensiveRetrofit,{name="Expanded Hangar Bay", front="https://images.swarmada.wiki/images/expanded-hangar-bay.webp", cost=5})
Card:new(OffensiveRetrofit,{name="Flag Bridge", front="https://images.swarmada.wiki/images/flag-bridge.webp", cost=0}) --modification)
Card:new(OffensiveRetrofit,{name="Hardened Bulkheads", front="https://images.swarmada.wiki/images/hardened-bulkheads.webp", cost=5})
Card:new(OffensiveRetrofit,{name="Phylon Q7 Tractor Beams", front="https://images.swarmada.wiki/images/phylon-q7-tractor-beams.webp", cost=6})
Card:new(OffensiveRetrofit,{name="Point-Defense Reroute", front="https://images.swarmada.wiki/images/point-defense-reroute.webp", cost=5})
Card:new(OffensiveRetrofit,{name="Proximity Mines", front="https://images.swarmada.wiki/images/proximity-mines.webp", cost=4})
Card:new(OffensiveRetrofit,{name="Quad Laser Turrets", front="https://images.swarmada.wiki/images/quad-laser-turrets.webp", cost=5})
Card:new(OffensiveRetrofit,{name="Rapid Launch Bays", front="https://images.swarmada.wiki/images/rapid-launch-bays-errata.webp", cost=6})
Card:new(OffensiveRetrofit,{name="Reserve Hangar Deck", front="https://images.swarmada.wiki/images/reserve-hangar-deck-errata.webp", cost=4})
Card:new(OffensiveRetrofit,{name="Flak Guns", front="https://images.swarmada.wiki/images/flak-guns.webp", cost=3})

----#include defs/cards/offensive_retrofit
----#include defs/cards/officer
Officer = {
    type="Officer",
    back = CUSTOM_ASSETS.."cards/officer/back.jpg"
}
-- Rebels
Card:new(Officer,Rebel,{name="Adar Tallon", front="https://images.swarmada.wiki/images/adar-tallon-officer.webp", cost=10})
Card:new(Officer,Rebel,{name="Ahsoka Tano", front="https://images.swarmada.wiki/images/ahsoka-tano-officer-rebel.webp", cost=2})
-- Card:new(Officer,Rebel,{name="Bail Organa", front=""})
Card:new(Officer,Rebel,{name="Captain Rex", front="https://images.swarmada.wiki/images/captain-rex-officer.webp", cost=5})
Card:new(Officer,Rebel,{name="Ezra Bridger", front="https://images.swarmada.wiki/images/ezra-bridger-officer.webp", cost=3})
Card:new(Officer,Rebel,{name="General Draven", front="https://images.swarmada.wiki/images/general-draven-officer.webp", cost=3})
Card:new(Officer,Rebel,{name="Kyrsta Agate", front="https://images.swarmada.wiki/images/kyrsta-agate-officer.webp", cost=5})
Card:new(Officer,Rebel,{name="Lando Calrissian", front="https://images.swarmada.wiki/images/lando-calrissian-officer.webp", cost=4})
Card:new(Officer,Rebel,{name="Leia Organa", front="https://images.swarmada.wiki/images/leia-organa-officer.webp", cost=3})
Card:new(Officer,Rebel,{name="Major Derlin", front="https://images.swarmada.wiki/images/major-derlin-officer.webp", cost=7})
Card:new(Officer,Rebel,{name="Raymus Antilles", front="https://images.swarmada.wiki/images/raymus-antilles-officer.webp", cost=7, aliases={"Ray Antilles"}})
Card:new(Officer,Rebel,{name="Sabine Wren", front="https://images.swarmada.wiki/images/sabine-wren-officer.webp", cost=4})
Card:new(Officer,Rebel,{name="Toryn Farr", front="https://images.swarmada.wiki/images/toryn-farr-officer.webp", cost=7})
Card:new(Officer,Rebel,{name="Walex Blissex", front="https://images.swarmada.wiki/images/walex-blissex-officer.webp", cost=5})
Card:new(Officer,Rebel,{name="Wedge Antilles", front="https://images.swarmada.wiki/images/wedge-antilles-officer.webp", cost=4})

--Imperial
Card:new(Officer,Empire,{name="Admiral Chiraneau", front="https://images.swarmada.wiki/images/admiral-chiraneau-officer.webp", cost=10})
Card:new(Officer,Empire,{name="Admiral Montferrat", front="https://images.swarmada.wiki/images/admiral-montferrat-officer.webp", cost=5})
Card:new(Officer,Empire,{name="Admiral Ozzel", front="https://images.swarmada.wiki/images/admiral-ozzel-officer.webp", cost=2})
Card:new(Officer,Empire,{name="Admiral Titus", front="https://images.swarmada.wiki/images/admiral-titus-officer.webp", cost=2})
Card:new(Officer,Empire,{name="Agent Kallus", front="https://images.swarmada.wiki/images/agent-kallus-officer.webp", cost=3})
Card:new(Officer,Empire,{name="Captain Brunson", front="https://images.swarmada.wiki/images/captain-brunson-officer.webp", cost=9})
Card:new(Officer,Empire,{name="Captain Needa", front="https://images.swarmada.wiki/images/captain-needa-officer.webp", cost=2})
Card:new(Officer,Empire,{name="Commandant Aresko", front="https://images.swarmada.wiki/images/commandant-aresko-officer.webp", cost=7})
Card:new(Officer,Empire,{name="Commander Beck", front="https://images.swarmada.wiki/images/commander-beck-officer.webp", cost=3})
Card:new(Officer,Empire,{name="Commander Gherant", front="https://images.swarmada.wiki/images/commander-gherant-officer.webp", cost=2})
Card:new(Officer,Empire,{name="Commander Vanto", front="https://images.swarmada.wiki/images/commander-vanto-officer.webp", cost=7})
Card:new(Officer,Empire,{name="Commander Woldar", front="https://images.swarmada.wiki/images/commander-woldar-officer.webp", cost=4})
Card:new(Officer,Empire,{name="Darth Vader", front="https://images.swarmada.wiki/images/darth-vader-officer-errata.webp", cost=4})
Card:new(Officer,Empire,{name="Director Isard", front="https://images.swarmada.wiki/images/director-isard-officer.webp", cost=3})
Card:new(Officer,Empire,{name="Director Krennic", front="https://images.swarmada.wiki/images/director-krennic-officer.webp", cost=8})
Card:new(Officer,Empire,{name="Emperor Palpatine", front="https://images.swarmada.wiki/images/emperor-palpatine-officer.webp", cost=3})
-- Card:new(Officer,Empire,{name="Governor Pryce", front="https://images.swarmada.wiki/images/governor-pryce-officer-errata.webp"})
Card:new(Officer,Empire,{name="Iden Versio", front="https://images.swarmada.wiki/images/iden-versio-officer.webp", cost=6})
Card:new(Officer,Empire,{name="Instructor Goran", front="https://images.swarmada.wiki/images/instructor-goran-officer.webp", cost=7})
Card:new(Officer,Empire,{name="Lira Wessex", front="https://images.swarmada.wiki/images/lira-wessex-officer.webp", cost=2})
Card:new(Officer,Empire,{name="Minister Tua", front="https://images.swarmada.wiki/images/minister-tua-officer.webp", cost=2})
Card:new(Officer,Empire,{name="Reeva Demesne", front="https://images.swarmada.wiki/images/reeva-demesne-officer.webp", cost=4})
Card:new(Officer,Empire,{name="Taskmaster Grint", front="https://images.swarmada.wiki/images/taskmaster-grint-officer.webp", cost=5})
Card:new(Officer,Empire,{name="The Grand Inquisitor", front="https://images.swarmada.wiki/images/the-grand-inquisitor-officer.webp", cost=4})
Card:new(Officer,Empire,{name="Wulff Yularen", front="https://i.imgur.com/dvWsOm8.jpg", cost=7})
Card:new(Officer,Empire,{name="Governor Pryce", front="https://images.swarmada.wiki/images/governor-pryce-officer-errata.webp", cost=6})

--republic
Card:new(Officer,Republic,{name="Clone Captain Zak", front="https://images.swarmada.wiki/images/clone-captain-zak-officer.webp", cost=5})
Card:new(Officer,Republic,{name="Clone Navigation Officer", front="https://images.swarmada.wiki/images/clone-navigation-officer.webp", cost=4})
Card:new(Officer,Republic,{name="Barriss Offee", front="https://images.swarmada.wiki/images/barriss-offee-officer.webp", cost=6})
Card:new(Officer,Republic,{name="Adi Gallia", front="https://images.swarmada.wiki/images/adi-gallia-officer.webp", cost=3})
Card:new(Officer,Republic,{name="Clone Captain Silver", front="https://images.swarmada.wiki/images/clone-captain-silver-officer.webp", cost=4})
Card:new(Officer,Republic,{name="Clone Cmdr. Wolffe", front=CUSTOM_ASSETS.."cards/.amg2025/wolffe.jpg", cost=6, aliases={"Clone Commander Wolffe"}})
Card:new(Officer,Republic,{name="Ahsoka Tano", front="https://images.swarmada.wiki/images/ahsoka-tano-officer-republic.webp", cost=6})

--separatist
Card:new(Officer,Separatist,{name="Rune Haako", front="https://images.swarmada.wiki/images/rune-haako-officer.webp", cost=4})
Card:new(Officer,Separatist,{name="Wat Tambor", front="https://images.swarmada.wiki/images/wat-tambor-officer.webp", cost=9})
Card:new(Officer,Separatist,{name="T-Series Tactical Droid", front="https://images.swarmada.wiki/images/t-series-tactical-droid-officer.webp", cost=4})
Card:new(Officer,Separatist,{name="Shu Mai", front="https://images.swarmada.wiki/images/shu-mai-officer.webp", cost=4})
Card:new(Officer,Separatist,{name="TI-99", front="https://images.swarmada.wiki/images/ti-99-officer.webp", cost=4})
Card:new(Officer,Separatist,{name="Tikkes", front="https://images.swarmada.wiki/images/tikkes-officer.webp", cost=2})
Card:new(Officer,Separatist,{name="San Hill", front="https://images.swarmada.wiki/images/san-hill-officer-errata.webp", cost=3})
Card:new(Officer,Separatist,{name="Passel Argente", front="https://images.swarmada.wiki/images/passel-argente-officer.webp", cost=6})
Card:new(Officer,Separatist,{name="Asajj Ventress", front="https://images.swarmada.wiki/images/asajj-ventress-officer-errata.webp", cost=2})

--generic
Card:new(Officer,{name="Chart Officer", front="https://images.swarmada.wiki/images/chart-officer.webp", cost=2})
Card:new(Officer,{name="Damage Control Officer", front="https://images.swarmada.wiki/images/damage-control-officer-errata.webp", cost=3})
Card:new(Officer,{name="Defense Liaison", front="https://images.swarmada.wiki/images/defense-liaison-officer.webp", cost=3})
Card:new(Officer,{name="Engineering Captain", front="https://images.swarmada.wiki/images/engineering-captain-officer.webp", cost=6})
Card:new(Officer,{name="Expert Shield Tech", front="https://images.swarmada.wiki/images/expert-shield-tech-officer.webp", cost=5})
Card:new(Officer,{name="Flight Commander", front="https://images.swarmada.wiki/images/flight-commander-officer.webp", cost=3})
Card:new(Officer,{name="Hondo Ohnaka", front="https://images.swarmada.wiki/images/hondo-ohnaka-officer.webp", cost=2})
Card:new(Officer,{name="Intel Officer", front="https://images.swarmada.wiki/images/intel-officer.webp", cost=7})
Card:new(Officer,{name="Navigation Officer", front="https://images.swarmada.wiki/images/navigation-officer.webp", cost=6})
Card:new(Officer,{name="Skilled First Officer", front="https://images.swarmada.wiki/images/skilled-first-officer.webp", cost=1})
-- Card:new(Officer,{name="Strategic Adviser", front=""})
Card:new(Officer,{name="Support Officer", front="https://images.swarmada.wiki/images/support-officer-errata.webp", cost=2})
Card:new(Officer,{name="Tactical Expert", front="https://images.swarmada.wiki/images/tactical-expert-officer.webp", cost=6})
Card:new(Officer,{name="Veteran Captain", front="https://images.swarmada.wiki/images/veteran-captain-officer-errata.webp", cost=2})
Card:new(Officer,{name="Weapons Liaison", front="https://images.swarmada.wiki/images/weapons-liaison-officer.webp", cost=3})
Card:new(Officer,{name="Wing Commander", front="https://images.swarmada.wiki/images/wing-commander-officer.webp", cost=6})

----#include defs/cards/officer
----#include defs/cards/ordnance
Ordnance = {
    type="Ordnance",
    back = CUSTOM_ASSETS.."cards/ord/back.jpg"
}
Card:new(Ordnance,{name="Assault Concussion Missiles", front="https://images.swarmada.wiki/images/assault-concussion-missiles.webp", cost=5})
Card:new(Ordnance,{name="Assault Proton Torpedoes", front="https://images.swarmada.wiki/images/assault-proton-torpedoes.webp", cost=4})
Card:new(Ordnance,{name="Expanded Launchers", front="https://images.swarmada.wiki/images/expanded-launchers-errata.webp", cost=8})
Card:new(Ordnance,{name="External Racks", front="https://images.swarmada.wiki/images/external-racks.webp", cost=4})
Card:new(Ordnance,{name="Flechette Torpedoes", front="https://images.swarmada.wiki/images/flechette-torpedoes.webp", cost=3})
Card:new(Ordnance,{name="Ordnance Pods", front="https://images.swarmada.wiki/images/ordnance-pods.webp", cost=3})
Card:new(Ordnance,{name="Rapid Reload", front="https://images.swarmada.wiki/images/rapid-reload-errata.webp", cost=4})
Card:new(Ordnance,{name="Wide-Area Barrage", front="https://images.swarmada.wiki/images/wide-area-barrage.webp", cost=2})

----#include defs/cards/ordnance
----#include defs/cards/superweapon
SuperWeapon = {
    type="SuperWeapon",
    back = CUSTOM_ASSETS.."cards/super/back.jpg"
}
Card:new(SuperWeapon,Rebel,{name="Magnite Crystal Tractor Beam Array", front="https://i.imgur.com/2YpzXNT.jpg", cost=10})
Card:new(SuperWeapon,Empire,{name="Orbital Bombardment Particle Cannons", front="https://i.imgur.com/t9VRV0n.jpg", cost=5}) --modification)
Card:new(SuperWeapon,Empire,{name="Superheavy Composite Beam Turbolasers", front="https://i.imgur.com/a7AycPb.jpg", cost=7}) --modification)

----#include defs/cards/superweapon
----#include defs/cards/support_team
SupportTeam = {
    type="SupportTeam",
    back = CUSTOM_ASSETS.."cards/support/back.jpg"
}
--separatist
Card:new(SupportTeam,Separatist,{name="Battle Droid Reserves", front="https://images.swarmada.wiki/images/battle-droid-reserves.webp", cost=4})

--generic
Card:new(SupportTeam,{name="Auxiliary Shields Team", front="https://images.swarmada.wiki/images/auxiliary-shields-team.webp", cost=3})
Card:new(SupportTeam,{name="Engine Techs", front="https://images.swarmada.wiki/images/engine-techs.webp", cost=8})
Card:new(SupportTeam,{name="Engineering Team", front="https://images.swarmada.wiki/images/engineering-team-errata.webp", cost=3})
Card:new(SupportTeam,{name="Fighter Coordination Team", front="https://images.swarmada.wiki/images/fighter-coordination-team.webp", cost=3})
Card:new(SupportTeam,{name="Medical Team", front="https://images.swarmada.wiki/images/medical-team.webp", cost=1})
Card:new(SupportTeam,{name="Nav Team", front="https://images.swarmada.wiki/images/nav-team-errata.webp", cost=4})
Card:new(SupportTeam,{name="Projection Experts", front="https://images.swarmada.wiki/images/projection-experts.webp", cost=6})

----#include defs/cards/support_team
----#include defs/cards/title
Title = {
    type="Title",
    back = CUSTOM_ASSETS.."cards/title/back.jpg"
}
--rebel
Card:new(Title,Rebel,{name="Bright Hope", front="https://images.swarmada.wiki/images/bright-hope-title.webp", cost=2})
Card:new(Title,Rebel,{name="Quantum Storm", front="https://images.swarmada.wiki/images/quantum-storm-title.webp", cost=1})

Card:new(Title,Rebel,{name="Dodonna's Pride", front="https://images.swarmada.wiki/images/dodonnas-pride-title-errata.webp", cost=4, aliases={"Dodonnas Pride"}})
Card:new(Title,Rebel,{name="Jaina's Light", front="https://images.swarmada.wiki/images/jainas-light-title-errata.webp", cost=5, aliases={"Jainas Light"}})
Card:new(Title,Rebel,{name="Liberator", front="https://images.swarmada.wiki/images/liberator-title.webp", cost=2})
Card:new(Title,Rebel,{name="Tantive IV", front="https://images.swarmada.wiki/images/tantive-iv-title.webp", cost=3})

Card:new(Title,Rebel,{name="Garel's Honor", front="https://images.swarmada.wiki/images/garels-honor-title.webp", cost=4, aliases={"Garels Honor"}})
Card:new(Title,Rebel,{name="Task Force Antilles", front="https://images.swarmada.wiki/images/task-force-antilles-title.webp", cost=3})
Card:new(Title,Rebel,{name="Task Force Organa", front="https://images.swarmada.wiki/images/task-force-organa-title.webp", cost=1})

Card:new(Title,Rebel,{name="Redemption", front="https://images.swarmada.wiki/images/redemption-title-errata.webp", cost=5})
Card:new(Title,Rebel,{name="Salvation", front="https://images.swarmada.wiki/images/salvation-title.webp", cost=7})
Card:new(Title,Rebel,{name="Vanguard", front="https://images.swarmada.wiki/images/vanguard-title.webp", cost=4})
Card:new(Title,Rebel,{name="Yavaris", front="https://images.swarmada.wiki/images/yavaris-title.webp", cost=5})

Card:new(Title,Rebel,{name="Phoenix Home", front="https://images.swarmada.wiki/images/phoenix-home-title.webp", cost=3})

Card:new(Title,Rebel,{name="Admonition", front="https://images.swarmada.wiki/images/admonition-title-errata.webp", cost=10})
Card:new(Title,Rebel,{name="Foresight", front="https://images.swarmada.wiki/images/foresight-title-errata.webp", cost=10})

Card:new(Title,Rebel,{name="Gallant Haven", front="https://images.swarmada.wiki/images/gallant-haven-title.webp", cost=8})
Card:new(Title,Rebel,{name="Paragon", front="https://images.swarmada.wiki/images/paragon-title.webp", cost=5})

Card:new(Title,Rebel,{name="Defiance", front="https://images.swarmada.wiki/images/defiance-title.webp", cost=5})
Card:new(Title,Rebel,{name="Home One", front="https://images.swarmada.wiki/images/home-one-title-errata.webp", cost=5})
Card:new(Title,Rebel,{name="Independence", front="https://images.swarmada.wiki/images/independence-title.webp", cost=8})

Card:new(Title,Rebel,{name="Endeavor", front="https://images.swarmada.wiki/images/endeavor-title.webp", cost=4})
Card:new(Title,Rebel,{name="Liberty", front="https://images.swarmada.wiki/images/liberty-title.webp", cost=3})
Card:new(Title,Rebel,{name="Mon Karren", front="https://images.swarmada.wiki/images/mon-karren-title.webp", cost=6})

Card:new(Title,Rebel,{name="Aspiration", front="https://images.swarmada.wiki/images/aspiration-title.webp", cost=3})
Card:new(Title,Rebel,{name="Profundity", front="https://images.swarmada.wiki/images/profundity-title.webp", cost=7})

Card:new(Title,Rebel,{name="Mon Calamari Exodus Fleet", front="https://images.swarmada.wiki/images/mon-calamari-exodus-fleet-title.webp", cost=5})

Card:new(Title,Rebel,{name="Amity", front="https://images.swarmada.wiki/images/amity-title.webp", cost=6})
Card:new(Title,Rebel,{name="Concord", front="https://images.swarmada.wiki/images/concord-title.webp", cost=12})
Card:new(Title,Rebel,{name="Unity", front="https://images.swarmada.wiki/images/unity-title.webp", cost=10})
--imperial
Card:new(Title,Empire,{name="Suppressor", front="https://images.swarmada.wiki/images/suppressor-title.webp", cost=4})
Card:new(Title,Empire,{name="Vector", front="https://images.swarmada.wiki/images/vector-title.webp", cost=2})

Card:new(Title,Empire,{name="Impetuous", front="https://images.swarmada.wiki/images/impetuous-title.webp", cost=4})
Card:new(Title,Empire,{name="Instigator", front="https://images.swarmada.wiki/images/instigator-title.webp", cost=4})
Card:new(Title,Empire,{name="Corvus", front="https://images.swarmada.wiki/images/corvus-title.webp", cost=2})

Card:new(Title,Empire,{name="Centicore", front="https://images.swarmada.wiki/images/centicore-title.webp", cost=3})
Card:new(Title,Empire,{name="Hand of Justice", front="https://images.swarmada.wiki/images/hand-of-justice-title-errata.webp", cost=2})

Card:new(Title,Empire,{name="Demolisher", front="https://images.swarmada.wiki/images/demolisher-title.webp", cost=10})
Card:new(Title,Empire,{name="Insidious", front="https://images.swarmada.wiki/images/insidious-title.webp", cost=3})

Card:new(Title,Empire,{name="Pursuant", front="https://images.swarmada.wiki/images/pursuant-title.webp", cost=2})
Card:new(Title,Empire,{name="Squall", front="https://images.swarmada.wiki/images/squall-title-errata.webp", cost=7})
Card:new(Title,Empire,{name="Stronghold", front="https://images.swarmada.wiki/images/stronghold-title-errata.webp", cost=3})

Card:new(Title,Empire,{name="Corrupter", front="https://images.swarmada.wiki/images/corrupter-title-errata.webp", cost=3})
Card:new(Title,Empire,{name="Dominator", front="https://images.swarmada.wiki/images/dominator-title-errata.webp", cost=7})
Card:new(Title,Empire,{name="Harrow", front="https://images.swarmada.wiki/images/harrow-title.webp", cost=3})
Card:new(Title,Empire,{name="Warlord", front="https://images.swarmada.wiki/images/warlord-title.webp", cost=8})

Card:new(Title,Empire,{name="Interdictor", front="https://images.swarmada.wiki/images/interdictor-title.webp", cost=3})

Card:new(Title,Empire,{name="Cataclysm", front="https://images.swarmada.wiki/images/cataclysm-title.webp", cost=5})
Card:new(Title,Empire,{name="Rakehell", front="https://images.swarmada.wiki/images/rakehell-title.webp", cost=4})
Card:new(Title,Empire,{name="Sunder", front="https://images.swarmada.wiki/images/sunder-title.webp", cost=10})

Card:new(Title,Empire,{name="Avenger", front="https://images.swarmada.wiki/images/avenger-title.webp", cost=5})
Card:new(Title,Empire,{name="Chimaera", front="https://images.swarmada.wiki/images/chimaera-title.webp", cost=4})
Card:new(Title,Empire,{name="Devastator", front="https://images.swarmada.wiki/images/devastator-title.webp", cost=10})
Card:new(Title,Empire,{name="Relentless", front="https://images.swarmada.wiki/images/relentless-title.webp", cost=3})
Card:new(Title,Empire,{name="Sovereign", front="https://images.swarmada.wiki/images/sovereign-title.webp", cost=4})

Card:new(Title,Empire,{name="Seventh Fleet Star Destroyer", front="https://images.swarmada.wiki/images/seventh-fleet-star-destroyer-title.webp", cost=5})

Card:new(Title,Empire,{name="Annihilator", front="https://images.swarmada.wiki/images/annihilator-title.webp", cost=8})
Card:new(Title,Empire,{name="Eclipse", front="https://images.swarmada.wiki/images/eclipse-title.webp", cost=3})
Card:new(Title,Empire,{name="Executor", front="https://images.swarmada.wiki/images/executor-title.webp", cost=2})
Card:new(Title,Empire,{name="Ravager", front="https://images.swarmada.wiki/images/ravager-title.webp", cost=4})

--republic
Card:new(Title,Republic,{name="Radiant VII", front="https://images.swarmada.wiki/images/radiant-vii-title.webp", cost=1})
Card:new(Title,Republic,{name="Swift Return", front="https://images.swarmada.wiki/images/swift-return-title.webp", cost=3})

Card:new(Title,Republic,{name="Implacable", front="https://images.swarmada.wiki/images/implacable-title.webp", cost=4})
Card:new(Title,Republic,{name="Nevoota Bee", front="https://images.swarmada.wiki/images/nevoota-bee-title.webp", cost=5})

--separatist
Card:new(Title,Separatist,{name="Beast of Burden", front="https://images.swarmada.wiki/images/beast-of-burden-title.webp", cost=6})
Card:new(Title,Separatist,{name="Foreman's Labor", front="https://images.swarmada.wiki/images/foremans-labor-title.webp", cost=5, aliases = {"Foremans Labor"}})

Card:new(Title,Separatist,{name="Sa Nalaor", front="https://images.swarmada.wiki/images/sa-nalaor-title.webp", cost=5})
Card:new(Title,Separatist,{name="Tide of Progress XII", front="https://images.swarmada.wiki/images/tide-of-progress-xii-title.webp", cost=2})

Card:new(Title,Separatist,{name="Invisible Hand", front="https://images.swarmada.wiki/images/invisible-hand-title-errata.webp", cost=8, aliases = {"Invisible-hand"}})
Card:new(Title,Separatist,{name="Invincible", front="https://images.swarmada.wiki/images/invincible-title.webp", cost=5})
Card:new(Title,Separatist,{name="Lucid Voice", front="https://images.swarmada.wiki/images/lucid-voice-title-errata.webp", cost=6})

Card:new(Title,Separatist,{name="Patriot Fist", front="https://images.swarmada.wiki/images/patriot-fist-title.webp", cost=6})
Card:new(Title,Separatist,{name="Nova Defiant", front="https://images.swarmada.wiki/images/nova-defiant-title.webp", cost=4})
Card:new(Title,Separatist,{name="Gilded Aegis", front="https://images.swarmada.wiki/images/gilded-aegis-title.webp", cost=5})

Card:new(Title,Republic,{name="TB-73", front="https://images.swarmada.wiki/images/tb-73-title.webp", cost=5})
Card:new(Title,Republic,{name="FB-88", front="https://images.swarmada.wiki/images/fb-88-title.webp", cost=4})

Card:new(Title,Republic,{name="Tranquility", front="https://images.swarmada.wiki/images/tranquility-title.webp", cost=7})
Card:new(Title,Republic,{name="Triumphant", front="https://images.swarmada.wiki/images/triumphant-title.webp", cost=5})
Card:new(Title,Republic,{name="Resolute", front="https://images.swarmada.wiki/images/resolute-title-errata.webp", cost=4})

----#include defs/cards/title
----#include defs/cards/turbolaser
Turbolaser = {
    type="Turbolaser",
    back = CUSTOM_ASSETS.."cards/turbo/back.jpg"
}
CloneWars = {
    factions={"Republic","Separatist"}
}
--Republic/Separatist
Card:new(Turbolaser,CloneWars,{name="Swivel-Mount Batteries", front="https://images.swarmada.wiki/images/swivel-mount-batteries.webp", cost=8}) --modification)

--generic
Card:new(Turbolaser,{name="Dual Turbolaser Turrets", front="https://images.swarmada.wiki/images/dual-turbolaser-turrets-errata.webp", cost=4}) --modification)
Card:new(Turbolaser,{name="Enhanced Armament", front="https://images.swarmada.wiki/images/enhanced-armament.webp", cost=10}) --modification)
Card:new(Turbolaser,{name="H9 Turbolasers", front="https://images.swarmada.wiki/images/h9-turbolasers.webp", cost=8}) --modification)
Card:new(Turbolaser,{name="Heavy Fire Zone", front="https://images.swarmada.wiki/images/heavy-fire-zone-errata.webp", cost=2})
Card:new(Turbolaser,{name="Heavy Turbolaser Turrets", front="https://images.swarmada.wiki/images/heavy-turbolaser-turrets-errata.webp", cost=4})
Card:new(Turbolaser,{name="Linked Turbolaser Towers", front="https://images.swarmada.wiki/images/linked-turbolaser-towers-errata.webp", cost=7})
Card:new(Turbolaser,{name="Quad Battery Turrets", front="https://images.swarmada.wiki/images/quad-battery-turrets.webp", cost=5}) --modification)
Card:new(Turbolaser,{name="Quad Turbolaser Cannons", front="https://images.swarmada.wiki/images/quad-turbolaser-cannons.webp", cost=10}) --modification)
Card:new(Turbolaser,{name="Slaved Turrets", front="https://images.swarmada.wiki/images/slaved-turrets.webp", cost=6}) --modification)
Card:new(Turbolaser,{name="Spinal Armament", front="https://images.swarmada.wiki/images/spinal-armament.webp", cost=9}) --modification)
Card:new(Turbolaser,{name="Turbolaser Reroute Circuits", front="https://images.swarmada.wiki/images/turbolaser-reroute-circuits.webp", cost=7})
Card:new(Turbolaser,{name="XI7 Turbolasers", front="https://images.swarmada.wiki/images/xi7-turbolasers.webp", cost=6})
Card:new(Turbolaser,{name="XX-9 Turbolasers", front="https://images.swarmada.wiki/images/xx-9-turbolasers-errata.webp", cost=2})
Card:new(Turbolaser,{name="DBY-827 Heavy Turbolaser", front=CUSTOM_ASSETS.."cards/.updated/upgrades/dby-827-heavy-turbolasers.jpg", cost=3, aliases = {"DBY-827 Heavy Turbolasers"}})

----#include defs/cards/turbolaser
----#include defs/cards/weapons_team_and_offensive_retrofit
WeaponsTeamAndOffensiveRetrofit = {
    type="WeaponsTeamAndOffensiveRetrofit",
    back = CUSTOM_ASSETS.."cards/wepoff/back.jpg"
}
--rebel
Card:new(WeaponsTeamAndOffensiveRetrofit,Rebel,{name="Cham Syndulla", front=CUSTOM_ASSETS.."cards/.amg2025/cham.jpg", cost=5})
Card:new(WeaponsTeamAndOffensiveRetrofit,Rebel,{name="Jyn Erso", front="https://i.imgur.com/PJTbNuK.jpg", cost=4})
Card:new(WeaponsTeamAndOffensiveRetrofit,Rebel,{name="Shriv Suurgav", front=CUSTOM_ASSETS.."cards/.amg2025/shriv.jpg", cost=4, aliases = {"Shriv Surgaav"}})

--imperial
Card:new(WeaponsTeamAndOffensiveRetrofit,Empire,{name="Darth Vader", front="https://i.imgur.com/8Xu7fJp.jpg", cost=3})

--generic
Card:new(WeaponsTeamAndOffensiveRetrofit,{name="Boarding Engineers", front="https://i.imgur.com/iIj1jTC.jpg", cost=2})
Card:new(WeaponsTeamAndOffensiveRetrofit,{name="Boarding Troopers", front="https://i.imgur.com/U9MB7cI.jpg", cost=3})

----#include defs/cards/weapons_team_and_offensive_retrofit
----#include defs/cards/weapons_team
WeaponsTeam = {
    type="WeaponsTeam",
    back = CUSTOM_ASSETS.."cards/wepteam/back.jpg"
}

--rebel
Card:new(WeaponsTeam,Rebel,{name="Caitken and Shollan", front="https://images.swarmada.wiki/images/caitken-and-shollan.webp", cost=6})

--imperial
Card:new(WeaponsTeam,Empire,{name="Gunnery Chief Varnillian", front="https://images.swarmada.wiki/images/gunnery-chief-varnillian.webp", cost=6})

--republic
Card:new(WeaponsTeam,Republic,{name="Clone Gunners", front="https://images.swarmada.wiki/images/clone-gunners.webp", cost=4})

--generic
Card:new(WeaponsTeam,{name="Fire-Control Team", front="https://images.swarmada.wiki/images/fire-control-team.webp", cost=2})
Card:new(WeaponsTeam,{name="Flight Controllers", front="https://images.swarmada.wiki/images/flight-controllers.webp", cost=6})
Card:new(WeaponsTeam,{name="Gunnery Team", front="https://images.swarmada.wiki/images/gunnery-team.webp", cost=7})
Card:new(WeaponsTeam,{name="Local Fire Control", front="https://images.swarmada.wiki/images/local-fire-control.webp", cost=4})
Card:new(WeaponsTeam,{name="Ordnance Experts", front="https://images.swarmada.wiki/images/ordnance-experts.webp", cost=4})
Card:new(WeaponsTeam,{name="Ruthless Strategists", front="https://images.swarmada.wiki/images/ruthless-strategists.webp", cost=4})
Card:new(WeaponsTeam,{name="Sensor Team", front="https://images.swarmada.wiki/images/sensor-team.webp", cost=5})
Card:new(WeaponsTeam,{name="Veteran Gunners", front="https://images.swarmada.wiki/images/veteran-gunners.webp", cost=5})
Card:new(WeaponsTeam,{name="Weapons Battery Techs", front="https://images.swarmada.wiki/images/weapons-battery-techs-errata.webp", cost=4})

-- CUSTOM CONTENT

Empire_L = { factions = { "!Empire" } }
Rebel_L = { factions = { "!Rebellion" } }
Republic_L = { factions = { "!Republic" } }
Separatist_L = { factions = { "!Separatist" } }
CloneWars_L = { factions = { "!Republic", "!Separatist" } }
Scum_L = { factions = { "Scum" } }
NR_L = { factions = { "New Republic" } }

UNSC = { factions = { "UNSC" } }
Covenant = { factions = { "Covenant" } }
Halo = { factions = { "UNSC", "Covenant" } }

Colonial = { factions = { "Colonial" } }
Cylon = { factions = { "Cylon" } }
BSG = { factions = { "Colonial", "Cylon" } }

-- Commander = { type = "Commander", back = CUSTOM_ASSETS .. "cards/commander/back.jpg" }
-- DefensiveRetrofit = { type = "DefensiveRetrofit", back = CUSTOM_ASSETS .. "cards/defretro/back.jpg" }
-- FleetCommand = { type = "FleetCommand", back = CUSTOM_ASSETS .. "cards/fleetcom/back.jpg" }
-- FleetSupport = { type = "FleetSupport", back = CUSTOM_ASSETS .. "cards/fleetsup/back.jpg" }
-- IonCannons = { type = "IonCannons", back = CUSTOM_ASSETS .. "cards/ion/back.jpg" }
-- OffensiveRetrofit = { type = "OffensiveRetrofit", back = CUSTOM_ASSETS .. "cards/offretro/back.jpg" }
-- Officer = { type = "Officer", back = CUSTOM_ASSETS .. "cards/officer/back.jpg" }
-- SuperWeapon = { type = "SuperWeapon", back = CUSTOM_ASSETS .. "cards/super/back.jpg" }
-- SupportTeam = { type = "SupportTeam", back = CUSTOM_ASSETS .. "cards/support/back.jpg" }
-- Title = { type = "Title", back = CUSTOM_ASSETS .. "cards/title/back.jpg" }
-- WeaponsTeam = { type = "WeaponsTeam", back = CUSTOM_ASSETS .. "cards/wepteam/back.jpg" }

----------- Armada Nexus Upgrades

-- Subjugator
Card:new(SuperWeapon, Separatist_L,{ name = "Ion Pulse Emitter", front = "https://images.swarmada.wiki/images/ion-pulse-emitter-nexus.webp", cost = 7, aliases = { "Ion Pulse Emitter [Nexus]" } })
Card:new(SuperWeapon, Separatist_L,{ name = "Ionic Plasma Rotors", front = "https://images.swarmada.wiki/images/ionic-plasma-rotors-nexus.webp", cost = 6, aliases = { "Ionic Plasma Rotors [Nexus]" } })
Card:new(SuperWeapon, Separatist_L,{ name = "Kyber Beam Cannon", front = "https://images.swarmada.wiki/images/kyber-beam-cannon-nexus.webp", cost = 5, aliases = { "Kyber Beam Cannon [Nexus]" } })
Card:new(SuperWeapon, Separatist_L,{ name = "Kyber Beam Plasma Refit", front = "https://images.swarmada.wiki/images/kyber-beam-plasma-refit-nexus.webp", cost = 7, aliases = { "Kyber Beam Plasma Refit [Nexus]" } })
Card:new(Title, Separatist_L,{ name = "Devastation", front = "https://images.swarmada.wiki/images/devastation-title-nexus.webp", cost = 7, aliases = { "Devastation [Nexus]" } })
Card:new(Title, Separatist_L,{ name = "Malevolence", front = "https://images.swarmada.wiki/images/malevolence-title-nexus.webp", cost = 7, aliases = { "Malevolence [Nexus]" } })
Card:new(Title, Separatist_L,{ name = "Ruination", front = "https://images.swarmada.wiki/images/ruination-title-nexus.webp", cost = 5, aliases = { "Ruination [Nexus]" } })
Card:new(Title, Separatist_L,{ name = "Subjugator", front = "https://images.swarmada.wiki/images/subjugator-title-nexus.webp", cost = 6, aliases = { "Subjugator [Nexus]" } })

-- Dreadnaughts
Card:new(Title, Republic_L,{ name = "Judicial Fleet", front = "https://images.swarmada.wiki/images/judicial-fleet-title-nexus.webp", cost = 4, aliases = { "Judicial Fleet [Nexus]" } })
Card:new(Title, Republic_L,{ name = "Katana Fleet", front = "https://images.swarmada.wiki/images/katana-fleet-title-nexus.webp", cost = 3, aliases = { "Katana Fleet [Nexus]" } })
Card:new(Title, Republic_L,{ name = "Rendili's Sword", front = "https://images.swarmada.wiki/images/rendilis-sword-title-nexus.webp", cost = 8, aliases = { "Rendili's Sword [Nexus]" } })
Card:new(Title, Republic_L,{ name = "Claymore of Bonadan", front = "https://images.swarmada.wiki/images/claymore-of-bonadan-title-nexus.webp", cost = 5, aliases = { "Claymore of Bonadan [Nexus]" } })

-- MC40a
Card:new(Title, Rebel_L,{ name = "Condor", front = "https://images.swarmada.wiki/images/condor-title-nexus.webp", cost = 7, aliases = { "Condor [Nexus]" } })
Card:new(Title, Rebel_L,{ name = "Shadow", front = "https://images.swarmada.wiki/images/shadow-title-nexus.webp", cost = 5, aliases = { "Shadow [Nexus]" } })

-- Lancer
Card:new(Title, Empire_L,{ name = "Furious", front = "https://images.swarmada.wiki/images/furious-title-nexus.webp", cost = 4, aliases = { "Furious [Nexus]" } })
Card:new(Title, Empire_L,{ name = "Blue Hawk", front = "https://images.swarmada.wiki/images/blue-hawk-title-nexus.webp", cost = 4, aliases = { "Blue Hawk [Nexus]" } })
Card:new(Title, Empire_L,{ name = "Pulsar", front = "https://images.swarmada.wiki/images/pulsar-title-nexus.webp", cost = 4, aliases = { "Pulsar [Nexus]" } })


-- Empire Upgrades
Card:new(Officer, Empire_L,{ name = "General Romodi (Officer)", front = "https://images.swarmada.wiki/images/general-romodi-officer-nexus.webp", cost = 3, aliases = { "General Romodi [Nexus]" } })
Card:new(Officer, Empire_L,{ name = "Dedra Meero (Officer)", front = "https://images.swarmada.wiki/images/dedra-meero-officer-nexus.webp", cost = 3, aliases = { "Dedra Meero [Nexus]" } })
Card:new(Turbolaser, Empire_L,{ name = "Precision Turbolaser Turrets", front = "https://images.swarmada.wiki/images/precision-turbolaser-turrets-nexus.webp", cost = 5, aliases = { "Precision Turbolaser Turrets [Nexus]" } })

-- Rebel Upgrades
Card:new(Officer, Rebel_L, { name = "Cassian Andor (Officer)", front = "https://images.swarmada.wiki/images/cassian-andor-officer-nexus.webp", cost = 4, aliases = { "Cassian Andor [Nexus]" } })
Card:new(Commander, Rebel_L, { name = "Hera Syndulla (Commander)", front = "https://images.swarmada.wiki/images/hera-syndulla-commander-nexus.webp", cost = 22, aliases = { "Hera Syndulla [Nexus]" } })

-- Separatist Upgrades
Card:new(OffensiveRetrofit, Separatist_L,{ name = "External Droid Storage", front = "https://images.swarmada.wiki/images/external-droid-storage-nexus.webp", cost = 4, aliases = { "External Droid Storage [Nexus]" } })
Card:new(Commander, Separatist_L,{ name = "Linwodo", front = "https://images.swarmada.wiki/images/linwodo-commander-nexus.webp", cost = 23, aliases = { "Linwodo [Nexus]" } })

-- Republic Upgrades
Card:new(Commander, Republic_L,{ name = "Admiral Kilian", front = "https://images.swarmada.wiki/images/admiral-kilian-commander-nexus.webp", cost = 33, aliases = { "Admiral Kilian [Nexus]" } })
Card:new(Officer, Republic_L,{ name = "Depa Billaba (Officer)", front = "https://images.swarmada.wiki/images/depa-billaba-officer-nexus.webp", cost = 3, aliases = { "Depa Billaba [Nexus]" } })
Card:new(Officer, Republic_L,{ name = "Padme Amidala (Officer)", front = "https://images.swarmada.wiki/images/padme-amidala-officer-nexus.webp", cost = 3, aliases = { "Padme Amidala [Nexus]" } })
Card:new(Title, Republic_L,{ name = "Deliverance", front = "https://images.swarmada.wiki/images/deliverance-title-nexus.webp", cost = 5, aliases = { "Deliverance [Nexus]" } })

Card:new(Turbolaser, { name = "AG-2G Quad Laser Cannons", front = "https://images.swarmada.wiki/images/ag-2g-quad-laser-cannons-nexus.webp", cost = 6, aliases = { "AG-2G Quad Laser Cannons [Nexus]" } })


-- Halo Nexus Upgrades
Card:new(Commander, UNSC,{ name = "Captain Keyes", front = "https://images.swarmada.wiki/images/captain-keyes-commander-unsc-nexus.webp", cost = 30, aliases = { "Captain Keyes [Nexus]" } })
Card:new(Commander, UNSC,{ name = "Captain Wallace", front = "https://images.swarmada.wiki/images/captain-wallace-commander-unsc-nexus.webp", cost = 20, aliases = { "Captain Wallace [Nexus]" } })
Card:new(Commander, UNSC,{ name = "Commander Keyes", front = "https://images.swarmada.wiki/images/commander-keyes-commander-unsc-nexus.webp", cost = 27, aliases = { "Commander Keyes [Nexus]" } })
Card:new(Commander, UNSC,{ name = "Lord Hood", front = CUSTOM_ASSETS .. "cards/.halo/com_lordhood.jpg", cost = 30, aliases = { "Lord Hood [Nexus]" } })
Card:new(Commander, Covenant,{ name = "Ardo Moretumee", front = CUSTOM_ASSETS .. "cards/.halo/com_ardomoretumee.jpg", cost = 20, aliases = { "Ardo Moretumee [Nexus]" } })
Card:new(Commander, Covenant,{ name = "Atriox", front = CUSTOM_ASSETS .. "cards/.halo/com_atriox.jpg", cost = 35, aliases = { "Atriox [Nexus]" } })
Card:new(Commander, Covenant,{ name = "Prophet of Truth", front = CUSTOM_ASSETS .. "cards/.halo/com_prophettruth.jpg", cost = 30, aliases = { "Prophet of Truth [Nexus]" } })
Card:new(Commander, Covenant,{ name = "Thel Vadamee", front = CUSTOM_ASSETS .. "cards/.halo/com_thelvadamee.jpg", cost = 25, aliases = { "Thel Vadamee [Nexus]" } })
Card:new(DefensiveRetrofit, UNSC,{ name = "Emergency Thrusters", front = "https://images.swarmada.wiki/images/emergency-thrusters-unsc-nexus.webp", cost = 6, aliases = { "Emergency Thrusters [Nexus]" } })
Card:new(DefensiveRetrofit, UNSC,{ name = "Titanium Armor Plating", front = "https://images.swarmada.wiki/images/titanium-ablative-plating-unsc-nexus.webp", cost = 4, aliases = { "Titanium Armor Plating [Nexus]" } })
Card:new(DefensiveRetrofit, Covenant,{ name = "Reliable Shields", front = CUSTOM_ASSETS .. "cards/.halo/dr_reliableshields.jpg", cost = 9, aliases = { "Reliable Shields [Nexus]" } })
Card:new(FleetCommand, Covenant,{ name = "Jiralhanae Brutality", front = CUSTOM_ASSETS .. "cards/.halo/fc_jirabrutal.jpg", cost = 7, aliases = { "Jiralhanae Brutality [Nexus]" } })
Card:new(FleetCommand, Covenant,{ name = "Sangheili Honor", front = CUSTOM_ASSETS .. "cards/.halo/fc_sanghonor.jpg", cost = 6, aliases = { "Sangehili Honor [Nexus]" } })
Card:new(FleetCommand, Covenant,{ name = "Will of the Prophets", front = CUSTOM_ASSETS .. "cards/.halo/fc_wotp.jpg", cost = 8, aliases = { "Will of the Prophets [Nexus]" } })
Card:new(IonCannons, Covenant,{ name = "Overcharged Plasma Cells", front = CUSTOM_ASSETS .. "cards/.halo/ic_overplascells.jpg", cost = 9, aliases = { "Overcharged Plasma Cells [Nexus]" } })
Card:new(IonCannons, UNSC,{ name = "Sustain Motor Missiles", front = "https://images.swarmada.wiki/images/sustain-motor-missiles-unsc-nexus.webp", cost = 6, aliases = { "Sustain Motor Missiles [Nexus]" } })
Card:new(OffensiveRetrofit, Covenant,{ name = "Plasma Lance", front = CUSTOM_ASSETS .. "cards/.halo/or_plasmalance.jpg", cost = 10, aliases = { "Plasma Lance [Nexus]" } })
Card:new(Officer, Halo,{ name = "Combat Coordinator", front = CUSTOM_ASSETS .. "cards/.halo/off_combatcoord.jpg", cost = 5, aliases = { "Combat Coordinator [Nexus]" } })
Card:new(Officer, Halo,{ name = "Logistics Coordinator", front = CUSTOM_ASSETS .. "cards/.halo/off_logicoord.jpg", cost = 5, aliases = { "Logistics Coordinator [Nexus]" } })
Card:new(Officer, UNSC,{ name = "Cortana (Officer)", front = CUSTOM_ASSETS .. "cards/.halo/off_cortana.jpg", cost = 8, aliases = { "Cortana (Officer) [Nexus]" } })
Card:new(Officer, UNSC,{ name = "Avery Johnson (Officer)", front = "https://images.swarmada.wiki/images/avery-johnson-officer-unsc-nexus.webp", cost = 5, aliases = { "Avery Johnson (Officer) [Nexus]" } })
Card:new(Officer, UNSC,{ name = "Kristof Jen", front = "https://images.swarmada.wiki/images/kristof-jen-officer-unsc-nexus.webp", cost = 5, aliases = { "Kristof Jen [Nexus]" } })
Card:new(Officer, UNSC,{ name = "Master Chief (Officer)", front = "https://images.swarmada.wiki/images/master-chief-officer-unsc-nexus.webp", cost = 3, aliases = { "Master Chief (Officer) [Nexus]" } })
Card:new(Officer, UNSC,{ name = "Antonio Silva", front = "https://images.swarmada.wiki/images/antonio-silva-officer-unsc-nexus.webp", cost = 6, aliases = { "Antonio Silva [Nexus]" } })
Card:new(Officer, UNSC,{ name = "Smart AI", front = "https://images.swarmada.wiki/images/smart-ai-officer-unsc-nexus.webp", cost = 5, aliases = { "Smart AI [Nexus]" } })
Card:new(Officer, Covenant,{ name = "Lat Ravamee", front = CUSTOM_ASSETS .. "cards/.halo/off_latravamee.jpg", cost = 9, aliases = { "Lat Ravamee [Nexus]" } })
Card:new(Officer, Covenant,{ name = "Maccabeus", front = CUSTOM_ASSETS .. "cards/.halo/off_maccabeus.jpg", cost = 9, aliases = { "Maccabeus [Nexus]" } })
Card:new(Officer, Covenant,{ name = "Prophet of Stewardship", front = CUSTOM_ASSETS .. "cards/.halo/off_prophetsteward.jpg", cost = 2, aliases = { "Prophet of Stewardship [Nexus]" } })
Card:new(Officer, Covenant,{ name = "Rtas Vadumee", front = CUSTOM_ASSETS .. "cards/.halo/off_rtasvadumee.jpg", cost = 4, aliases = { "Rtas Vadumee [Nexus]" } })
Card:new(SuperWeapon, UNSC,{ name = "Quick-Charge Capacitors", front = "https://images.swarmada.wiki/images/quick-charge-capacitors-unsc-nexus.webp", cost = 6, aliases = { "Quick-Charge Capacitors [Nexus]" } })
Card:new(SupportTeam, Covenant,{ name = "Huragok Engineer Team", front = CUSTOM_ASSETS .. "cards/.halo/st_huragokeng.jpg", cost = 3, aliases = { "Huragok Engineer Team [Nexus]" } })

Card:new(Title, UNSC,{ name = "UNSC Pillar of Autumn", front = "https://images.swarmada.wiki/images/unsc-pillar-of-autumn-title-unsc-nexus.webp", cost = 7, aliases = { "UNSC Pillar of Autumn [Nexus]" } })
Card:new(Title, UNSC,{ name = "UNSC Constantinople", front = "https://images.swarmada.wiki/images/unsc-constantinople-title-unsc-nexus.webp", cost = 3, aliases = { "UNSC Constantinople [Nexus]" } })
Card:new(Title, UNSC,{ name = "UNSC Roman Blue", front = "https://images.swarmada.wiki/images/unsc-roman-blue-title-unsc-nexus.webp", cost = 2, aliases = { "UNSC Roman Blue [Nexus]" } })
Card:new(Title, UNSC,{ name = "UNSC Savannah", front = "https://images.swarmada.wiki/images/unsc-savannah-title-unsc-nexus.webp", cost = 8, aliases = { "UNSC Savannah [Nexus]" } })
Card:new(Title, UNSC,{ name = "UNSC Commonwealth", front = "https://images.swarmada.wiki/images/unsc-commonwealth-title-unsc-nexus.webp", cost = 7, aliases = { "UNSC Commonwealth [Nexus]" } })
Card:new(Title, UNSC,{ name = "UNSC In Amber Clad", front = "https://images.swarmada.wiki/images/unsc-in-amber-clad-title-unsc-nexus.webp", cost = 10, aliases = { "UNSC In Amber Clad [Nexus]" } })
Card:new(Title, UNSC,{ name = "UNSC Meriweather Lewis", front = "https://images.swarmada.wiki/images/unsc-meriwether-lewis-title-unsc-nexus.webp", cost = 3, aliases = { "UNSC Meriweather Lewis [Nexus]" } })
Card:new(Title, Covenant,{ name = "Truth and Reconciliation", front = CUSTOM_ASSETS .. "ships/covenant/ccs/title_ccs_truthandreco.jpg", cost = 6, aliases = { "Truth and Reconciliation [Nexus]" } })
Card:new(Title, Covenant,{ name = "Purity of Spirit", front = CUSTOM_ASSETS .. "ships/covenant/ccs/title_ccs_purityspirit.jpg", cost = 5, aliases = { "Purity of Spirit [Nexus]" } })
Card:new(Title, Covenant,{ name = "Ardent Prayer", front = CUSTOM_ASSETS .. "ships/covenant/sdv/title_sdv_ardentprayer.jpg", cost = 4, aliases = { "Ardent Prayer [Nexus]" } })
Card:new(Title, Covenant,{ name = "Elegy's Lament", front = CUSTOM_ASSETS .. "ships/covenant/sdv/title_sdv_elegylament.jpg", cost = 3, aliases = { "Elegy's Lament [Nexus]" } })

Card:new(WeaponsTeam, UNSC,{ name = "Cortana (WT)", front = "https://images.swarmada.wiki/images/cortana-unsc-nexus.webp", cost = 7, aliases = { "Cortana (WT) [Nexus]" } })
Card:new(WeaponsTeam, UNSC,{ name = "UNSC Gunners", front = "https://images.swarmada.wiki/images/unsc-gunners-unsc-nexus.webp", cost = 6, aliases = { "UNSC Gunners [Nexus]" } })

    -- BSG Nexus Upgrades
Card:new(Commander, Colonial,{ name = "William Adama", front = CUSTOM_ASSETS .. "cards/.bsg/com_william_adama.jpg", cost = 28, aliases = { "William Adama [Nexus]" } })
Card:new(Commander, Colonial,{ name = "Lucinda Cain", front = CUSTOM_ASSETS .. "cards/.bsg/com_luci_cain.jpg", cost = 38, aliases = { "Lucinda Cain [Nexus]" } })
Card:new(Commander, Colonial,{ name = "Helena Agathon", front = CUSTOM_ASSETS .. "cards/.bsg/com_helena_agathon.jpg", cost = 26, aliases = { "Helena Agathon [Nexus]" } })
Card:new(Commander, Cylon,{ name = "Atropos", front = CUSTOM_ASSETS .. "cards/.bsg/com_atropos.jpg", cost = 30, aliases = { "Atropos [Nexus]" } })
Card:new(Commander, Cylon,{ name = "Clothos", front = CUSTOM_ASSETS .. "cards/.bsg/com_clothos.jpg", cost = 26, aliases = { "Clothos [Nexus]" } })
Card:new(Commander, Cylon,{ name = "Lachesis", front = CUSTOM_ASSETS .. "cards/.bsg/com_lachesis.jpg", cost = 24, aliases = { "Lachesis [Nexus]" } })

Card:new(Officer, Colonial,{ name = "Felix Gaeta", front = CUSTOM_ASSETS .. "cards/.bsg/off_gaeta.jpg", cost = 8, aliases = { "Felix Gaeta [Nexus]" } })
Card:new(Officer, Colonial,{ name = "Lee \"Apollo\" Adama", front = CUSTOM_ASSETS .. "cards/.bsg/off_lee_adama.jpg", cost = 12, aliases = { "Lee \"Apollo\" Adama [Nexus]" } })
Card:new(Officer, Colonial,{ name = "Galen Tyrol", front = CUSTOM_ASSETS .. "cards/.bsg/off_galen.jpg", cost = 5, aliases = { "Galen Tyrol [Nexus]" } })
Card:new(Officer, Colonial,{ name = "Saul Tigh", front = CUSTOM_ASSETS .. "cards/.bsg/off_saul_tigh.jpg", cost = 8, aliases = { "Saul Tigh [Nexus]" } })
Card:new(Officer, Cylon,{ name = "Centurion D-7", front = CUSTOM_ASSETS .. "cards/.bsg/off_cent_d7.jpg", cost = 6, aliases = { "Centurion D-7 [Nexus]" } })
Card:new(Officer, Cylon,{ name = "Epsilon Y16", front = CUSTOM_ASSETS .. "cards/.bsg/off_epsilon_y16.jpg", cost = 6, aliases = { "Epsilon Y16 [Nexus]" } })
Card:new(Officer, Cylon,{ name = "Talos-13", front = CUSTOM_ASSETS .. "cards/.bsg/off_talos_13.jpg", cost = 3, aliases = { "Talos-13 [Nexus]" } })

Card:new(DefensiveRetrofit, Colonial,{ name = "DRADIS", front = CUSTOM_ASSETS .. "cards/.bsg/defretro_dradis.jpg", cost = 4, aliases = { "DRADIS [Nexus]" } })
Card:new(DefensiveRetrofit, Colonial,{ name = "Suppression Barrage", front = CUSTOM_ASSETS .. "cards/.bsg/defretro_supp_barrage.jpg", cost = 8, aliases = { "Suppression Barrage [Nexus]" } })
Card:new(DefensiveRetrofit, Colonial,{ name = "System Reset", front = CUSTOM_ASSETS .. "cards/.bsg/defretro_sys_reset.jpg", cost = 3, aliases = { "System Reset [Nexus]" } })

Card:new(Title, Colonial,{ name = "Galactica", front = CUSTOM_ASSETS .. "cards/.bsg/title_galactica.jpg", cost = 4, aliases = { "Galactica [Nexus]" } })
Card:new(Title, Colonial,{ name = "Columbia", front = CUSTOM_ASSETS .. "cards/.bsg/title_columbia.jpg", cost = 5, aliases = { "Columbia [Nexus]" } })
Card:new(Title, Colonial,{ name = "Adamant", front = CUSTOM_ASSETS .. "cards/.bsg/title_adamant.jpg", cost = 6, aliases = { "Adamant [Nexus]" } })
Card:new(Title, Colonial,{ name = "Hyperion", front = CUSTOM_ASSETS .. "cards/.bsg/title_hyperion.jpg", cost = 7, aliases = { "Hyperion [Nexus]" } })
Card:new(Title, Colonial,{ name = "Hesperides", front = CUSTOM_ASSETS .. "cards/.bsg/title_hesperides.jpg", cost = 1, aliases = { "Hesperides [Nexus]" } })
Card:new(Title, Colonial,{ name = "Herald", front = CUSTOM_ASSETS .. "cards/.bsg/title_herald.jpg", cost = 6, aliases = { "Herald [Nexus]" } })
Card:new(Title, Colonial,{ name = "Icarus", front = CUSTOM_ASSETS .. "cards/.bsg/title_icarus.jpg", cost = 8, aliases = { "Icarus [Nexus]" } })

Card:new(Title, Cylon,{ name = "Arachnid", front = CUSTOM_ASSETS .. "cards/.bsg/title_arachnid.jpg", cost = 6, aliases = { "Arachnid [Nexus]" } })
Card:new(Title, Cylon,{ name = "Defiant", front = CUSTOM_ASSETS .. "cards/.bsg/title_defiant.jpg", cost = 4, aliases = { "Defiant [Nexus]" } })
Card:new(Title, Cylon,{ name = "Crucible", front = CUSTOM_ASSETS .. "cards/.bsg/title_crucible.jpg", cost = 5, aliases = { "Crucible [Nexus]" } })
Card:new(Title, Cylon,{ name = "Thanatos", front = CUSTOM_ASSETS .. "cards/.bsg/title_thanatos.jpg", cost = 5, aliases = { "Thanatos [Nexus]" } })
Card:new(Title, Cylon,{ name = "Dagger", front = CUSTOM_ASSETS .. "cards/.bsg/title_dagger.jpg", cost = 3, aliases = { "Dagger [Nexus]" } })
Card:new(Title, Cylon,{ name = "Falchion", front = CUSTOM_ASSETS .. "cards/.bsg/title_falchion.jpg", cost = 3, aliases = { "Falchion [Nexus]" } })

Card:new(OffensiveRetrofit, Colonial,{ name = "Magnetic Launch Tubes", front = CUSTOM_ASSETS .. "cards/.bsg/offretro_mag_tubes.jpg", cost = 9, aliases = { "Magnetic Launch Tubes [Nexus]" } })
Card:new(OffensiveRetrofit, Colonial,{ name = "Long Range Salvo", front = CUSTOM_ASSETS .. "cards/.bsg/offretro_long_salvo.jpg", cost = 6, aliases = { "Long Range Salvo [Nexus]" } })
Card:new(OffensiveRetrofit, Cylon,{ name = "Cylon Virus", front = CUSTOM_ASSETS .. "cards/.bsg/offretro_cylon_virus.jpg", cost = 8, aliases = { "Cylon Virus [Nexus]" } })

Card:new(Turbolaser, Cylon,{ name = "Cluster Munitions", front = CUSTOM_ASSETS .. "cards/.bsg/turbo_cluster_munitions.jpg", cost = 7, aliases = { "Cluster Munitions [Nexus]" } })
Card:new(Turbolaser, Cylon,{ name = "Curved Trajectory Launch", front = CUSTOM_ASSETS .. "cards/.bsg/turbo_curved_launch.jpg", cost = 6, aliases = { "Curved Trajectory Launch [Nexus]" } })

Card:new(WeaponsTeamAndOffensiveRetrofit, Cylon,{ name = "Centurion Boarding Unit", front = CUSTOM_ASSETS .. "cards/.bsg/wepoff_centurrion.jpg", cost = 3, aliases = { "Centurion Boarding Unit [Nexus]" } })



----Scum Upgrades
Card:new(Commander, Scum_L,{ name = "Hondo Ohnaka (Commander)", front = "https://images.swarmada.wiki/images/hondo-ohnaka-commander-scum-nexus.webp", cost = 22, aliases = { "Hondo Ohnaka {Scum} [Nexus]" } })
Card:new(Commander, Scum_L,{ name = "Darth Maul (Commander)", front = "https://images.swarmada.wiki/images/maul-commander-scum-nexus.webp", cost = 25, aliases = { "Darth Maul {Scum} [Nexus]" } })
Card:new(Commander, Scum_L,{ name = "Prince Xizor (Commander)", front = "https://images.swarmada.wiki/images/prince-xizor-commander-scum-nexus.webp", cost = 30, aliases = { "Prince Xizor {Scum} [Nexus]" } })
Card:new(Commander, Scum_L,{ name = "Jerid Sykes (Commander)", front = "https://images.swarmada.wiki/images/jerid-sykes-commander-scum-nexus.webp", cost = 28, aliases = { "Jerid Sykes {Scum} [Nexus]" } })
Card:new(Commander, Scum_L,{ name = "Tyber Zann (Commander)", front = "https://images.swarmada.wiki/images/tyber-zann-commander-scum-nexus.webp", cost = 30, aliases = { "Tyber Zann {Scum} [Nexus]" } })
Card:new(Commander, Scum_L,{ name = "Pre Vizsla (Commander)", front = "https://images.swarmada.wiki/images/pre-vizsla-commander-scum-nexus.webp", cost = 34, aliases = { "Pre Vizsla {Scum} [Nexus]" } })

Card:new(Officer, Scum_L,{ name = "Jiro (Officer)", front = "https://images.swarmada.wiki/images/jiro-officer-scum-nexus.webp", cost = 6, aliases = { "Jiro {Scum} [Nexus]" } })
Card:new(Officer, Scum_L,{ name = "Savage Oppress (Officer)", front = "https://images.swarmada.wiki/images/savage-oppress-officer-scum-nexus.webp", cost = 5, aliases = { "Savage Oppress {Scum} [Nexus]" } })
Card:new(Officer, Scum_L,{ name = "Ziton Moj (Officer)", front = "https://images.swarmada.wiki/images/ziton-moj-officer-scum-nexus.webp", cost = 5, aliases = { "Ziton Moj {Scum} [Nexus]" } })
Card:new(Officer, Scum_L,{ name = "Urai Fen (Officer)", front = "https://images.swarmada.wiki/images/urai-fen-officer-scum-nexus.webp", cost = 3, aliases = { "Urai Fen {Scum} [Nexus]" } })
Card:new(Officer, Scum_L,{ name = "Silri (Officer)", front = "https://images.swarmada.wiki/images/silri-officer-scum-nexus.webp", cost = 2, aliases = { "Silri {Scum} [Nexus]" } })
Card:new(Officer, Scum_L,{ name = "Gar Saxon (Officer)", front = "https://images.swarmada.wiki/images/gar-saxon-officer-scum-nexus.webp", cost = 3, aliases = { "Gar Saxon {Scum} [Nexus]" } })
Card:new(Officer, Scum_L,{ name = "Death Watch Lieutenant (Officer)", front = "https://images.swarmada.wiki/images/death-watch-lieutenant-officer-scum-nexus.webp", cost = 4, aliases = { "Death Watch Lieutenant {Scum} [Nexus]" } })

Card:new(DefensiveRetrofit, Scum_L,{ name = "Smuggler's Cache", front = "https://images.swarmada.wiki/images/smugglers-cache-scum-nexus.webp", cost = 5, aliases = { "Smuggler's Cache {Scum} [Nexus]" } })

Card:new(OffensiveRetrofit, Scum_L,{ name = "Boarding Pods", front = "https://images.swarmada.wiki/images/boarding-pods-scum-nexus.webp", cost = 2, aliases = { "Boarding Pods {Scum} [Nexus]" } })
Card:new(OffensiveRetrofit, Scum_L,{ name = "Shield Leecher", front = "https://images.swarmada.wiki/images/shield-leecher-scum-nexus.webp", cost = 4, aliases = { "Shield Leecher {Scum} [Nexus]" } })
Card:new(OffensiveRetrofit, Scum_L,{ name = "Ambush (Scum)", front = "https://images.swarmada.wiki/images/ambush-scum-nexus.webp", cost = 3, aliases = { "Ambush {Scum} [Nexus]" } })

Card:new(Turbolaser, Scum_L,{ name = "Tibanna Disruptors", front = "https://images.swarmada.wiki/images/tibanna-disruptors-scum-nexus.webp", cost = 5, aliases = { "Tibanna Disruptors {Scum} [Nexus]" } })
Card:new(Ordnance, Scum_L,{ name = "Super-Heavy Concussion Missiles", front = "https://images.swarmada.wiki/images/super-heavy-concussion-missiles-scum-nexus.webp", cost = 6, aliases = { "Super-Heavy Concussion Missiles {Scum} [Nexus]" } })

Card:new(FleetCommand, Scum_L,{ name = "The Big Score", front = "https://images.swarmada.wiki/images/the-big-score-scum-nexus.webp", cost = 4, aliases = { "The Big Score {Scum} [Nexus]" } })

Card:new(WeaponsTeam, Scum_L,{ name = "Gun Captains", front = "https://images.swarmada.wiki/images/gun-captains-scum-nexus.webp", cost = 7, aliases = { "Gun Captains {Scum} [Nexus]" } })
Card:new(WeaponsTeam, Scum_L,{ name = "Magistrate Oro", front = "https://images.swarmada.wiki/images/magistrate-oro-scum-nexus.webp", cost = 5, aliases = { "Magistrate Oro {Scum} [Nexus]" } })

Card:new(SupportTeam, Scum_L,{ name = "Pirate Crew", front = "https://images.swarmada.wiki/images/pirate-crew-scum-nexus.webp", cost = 7, aliases = { "Pirate Crew {Scum} [Nexus]" } })
Card:new(SupportTeam, Scum_L,{ name = "Twi'lek Entertainers", front = "https://images.swarmada.wiki/images/twilek-entertainers-scum-nexus.webp", cost = 2, aliases = {"Twilek Entertainers {Scum} [Nexus]", "Twi'lek Entertainers {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "Charybdis", front = "https://images.swarmada.wiki/images/charybdis-title-scum-nexus.webp", cost = 5, aliases = { "Charybdis {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "Savrip", front = "https://images.swarmada.wiki/images/savrip-title-scum-nexus.webp", cost = 5, aliases = { "Savrip {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "Flatline", front = "https://images.swarmada.wiki/images/flatline-title-scum-nexus.webp", cost = 4, aliases = { "Flatline {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "Poison Moon", front = "https://images.swarmada.wiki/images/poison-moon-title-scum-nexus.webp", cost = 5, aliases = { "Poison Moon {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "Omze's Incredible Traveling Starport", front = "https://images.swarmada.wiki/images/omzes-incredible-traveling-starport-title-scum-nexus.webp", cost = 7, aliases = { "Omze's Incredible Traveling Starport {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "Redhawk", front = "https://images.swarmada.wiki/images/redhawk-title-scum-nexus.webp", cost = 7, aliases = { "Redhawk {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "Vanity Price", front = "https://images.swarmada.wiki/images/vanity-price-title-scum-nexus.webp", cost = 3, aliases = { "Vanity Price {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "Wild Karrde", front = "https://images.swarmada.wiki/images/wild-karrde-title-scum-nexus.webp", cost = 4, aliases = { "Wild Karrde {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "A'Den", front = "https://images.swarmada.wiki/images/aden-title-scum-nexus.webp", cost = 2, aliases = { "A'Den {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "Di'Kut", front = "https://images.swarmada.wiki/images/dikut-title-scum-nexus.webp", cost = 4, aliases = { "Di'Kut {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "Anvil", front = "https://images.swarmada.wiki/images/anvil-title-scum-nexus.webp", cost = 8, aliases = { "Anvil {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "End of Days", front = "https://images.swarmada.wiki/images/end-of-days-title-scum-nexus.webp", cost = 2, aliases = { "End of Days {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "Gratua", front = "https://images.swarmada.wiki/images/gratua-title-scum-nexus.webp", cost = 3, aliases = { "Gratua {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "Parjai IV", front = "https://images.swarmada.wiki/images/parjai-iv-title-scum-nexus.webp", cost = 5, aliases = { "Parjai IV {Scum} [Nexus]" } })

Card:new(Title, Scum_L,{ name = "Broken Horn", front = "https://images.swarmada.wiki/images/broken-horn-title-scum-nexus.webp", cost = 4, aliases = { "Broken Horn {Scum} [Nexus]" } })
Card:new(Title, Scum_L,{ name = "Merchant One", front = "https://images.swarmada.wiki/images/merchant-one-title-scum-nexus.webp", cost = 3, aliases = { "Merchant One {Scum} [Nexus]" } })



----New Republic Upgrades
Card:new(Commander, NR_L,{ name = "Admiral Ackbar {NR}", front = "https://images.swarmada.wiki/images/admiral-ackbar-commander-new-republic-nexus.webp", cost = 32, aliases = { "Admiral Ackbar {NR} [Nexus]" } })
Card:new(Commander, NR_L,{ name = "Etahn A'baht {NR}", front = "https://images.swarmada.wiki/images/etahn-abaht-commander-new-republic-nexus.webp", cost = 25, aliases = { "Etahn A'baht {NR} [Nexus]" } })
Card:new(Commander, NR_L,{ name = "Garm Bel Iblis {NR}", front = "https://images.swarmada.wiki/images/garm-bel-iblis-commander-new-republic-nexus.webp", cost = 30, aliases = { "Garm Bel Iblis {NR} [Nexus]" } })
Card:new(Commander, NR_L,{ name = "Wedge Antilles {NR}", front = "https://images.swarmada.wiki/images/wedge-antilles-commander-new-republic-nexus.webp", cost = 23, aliases = { "Wedge Antilles {NR} [Nexus]" } })
Card:new(Commander, NR_L,{ name = "General Cracken {NR}", front = "https://images.swarmada.wiki/images/general-cracken-commander-new-republic-nexus.webp", cost = 20, aliases = { "General Cracken {NR} [Nexus]" } })
Card:new(Commander, NR_L,{ name = "Traest Kre'fey {NR}", front = "https://images.swarmada.wiki/images/traest-krefey-commander-new-republic-nexus.webp", cost = 22, aliases = { "Traest Ke'fey {NR} [Nexus]" } })

Card:new(Officer, NR_L,{ name = "Areta Bell {NR}", front = "https://images.swarmada.wiki/images/areta-bell-officer-new-republic-nexus.webp", cost = 6, aliases = { "Areta Bell {NR} [Nexus]" } })
Card:new(Officer, NR_L,{ name = "Commodore Turk Brand {NR}", front = "https://images.swarmada.wiki/images/commodore-turk-brand-officer-new-republic-nexus.webp", cost = 5, aliases = { "Commodore Turk Brand {NR} [Nexus]" } })
Card:new(Officer, NR_L,{ name = "Talon Karrde {NR}", front = "https://images.swarmada.wiki/images/talon-karrde-officer-new-republic-nexus.webp", cost = 5, aliases = { "Talon Karrde {NR/Scum} [Nexus]" } })
Card:new(Officer, NR_L,{ name = "New Republic Commodore {NR}", front = "https://images.swarmada.wiki/images/new-republic-commodore-officer-new-republic-nexus.webp", cost = 4, aliases = { "New Republic Commodore {NR} [Nexus]" } })
Card:new(Officer, NR_L,{ name = "Leia Organa Solo {NR}", front = "https://images.swarmada.wiki/images/leia-organa-solo-officer-new-republic-nexus.webp", cost = 3, aliases = { "Leia Organa Solo {NR} [Nexus]" } })
Card:new(Officer, NR_L,{ name = "Cilghal {NR}", front = "https://images.swarmada.wiki/images/cilghal-officer-new-republic-nexus.webp", cost = 6, aliases = { "Cilghal {NR} [Nexus]" } })
Card:new(Officer, NR_L,{ name = "Borsk Fey'lya {NR}", front = "https://images.swarmada.wiki/images/borsk-feylya-officer-new-republic-nexus.webp", cost = 8, aliases = { "Borsk Fey'lya {NR} [Nexus]" } })

Card:new(FleetCommand, NR_L,{ name = "Nova Flare {NR}", front = "https://images.swarmada.wiki/images/nova-flare-new-republic-nexus.webp", cost = 5, aliases = { "Nova Flare {NR} [Nexus]" } })
Card:new(FleetCommand, NR_L,{ name = "Peace Accords {NR}", front = "https://images.swarmada.wiki/images/peace-accords-new-republic-nexus.webp", cost = 5, aliases = { "Peace Accords {NR} [Nexus]" } })
Card:new(WeaponsTeamAndOffensiveRetrofit, NR_L,{ name = "New Republic Infiltrators {NR}", front = "https://images.swarmada.wiki/images/new-republic-infiltrators-new-republic-nexus.webp", cost = 5, aliases = { "New Republic Infiltrators {NR} [Nexus]" } })
Card:new(SupportTeam, NR_L,{ name = "New Republic Fighter Techs {NR}", front = "https://images.swarmada.wiki/images/new-republic-fighter-techs-new-republic-nexus.webp", cost = 5, aliases = { "New Republic Fighter Techs {NR} [Nexus]" } })
Card:new(Ordnance, NR_L,{ name = "Counter-battery Retrofit {NR}", front = "https://images.swarmada.wiki/images/counter-battery-retrofit-new-republic-nexus.webp", cost = 5, aliases = { "Counter-battery Retrofit {NR} [Nexus]" } })

Card:new(Title, NR_L,{ name = "Boldheart {NR}", front = "https://images.swarmada.wiki/images/boldheart-title-new-republic-nexus.webp", cost = 4, aliases = { "Boldheart {NR} [Nexus]" } })
Card:new(Title, NR_L,{ name = "Freedom's Wing {NR}", front = "https://images.swarmada.wiki/images/freedoms-wing-title-new-republic-nexus.webp", cost = 4, aliases = { "Freedom's Wing {NR} [Nexus]" } })

Card:new(Title, NR_L,{ name = "Brilliant {NR}", front = "https://images.swarmada.wiki/images/brilliant-title-new-republic-nexus.webp", cost = 5, aliases = { "Brilliant {NR} [Nexus]" } })
Card:new(Title, NR_L,{ name = "Resolve {NR}", front = "https://images.swarmada.wiki/images/resolve-title-new-republic-nexus.webp", cost = 3, aliases = { "Resolve {NR} [Nexus]" } })

Card:new(Title, NR_L,{ name = "Endurance {NR}", front = "https://images.swarmada.wiki/images/endurance-title-new-republic-nexus.webp", cost = 8, aliases = { "Endurance {NR} [Nexus]" } })
Card:new(Title, NR_L,{ name = "Intrepid {NR}", front = "https://images.swarmada.wiki/images/intrepid-title-new-republic-nexus.webp", cost = 6, aliases = { "Intrepid {NR} [Nexus]" } })
Card:new(Title, NR_L,{ name = "Venture {NR}", front = "https://images.swarmada.wiki/images/venture-title-new-republic-nexus.webp", cost = 3, aliases = { "Venture {NR} [Nexus]" } })

Card:new(Title, NR_L,{ name = "Galactic Voyager {NR}", front = "https://images.swarmada.wiki/images/galactic-voyager-title-new-republic-nexus.webp", cost = 4, aliases = { "Galactic Voyager {NR} [Nexus]" } })
Card:new(Title, NR_L,{ name = "Defiance {NR}", front = "https://images.swarmada.wiki/images/defiance-title-new-republic-nexus.webp", cost = 5, aliases = { "Defiance {NR} [Nexus]" } })
Card:new(Title, NR_L,{ name = "Harbinger {NR}", front = "https://images.swarmada.wiki/images/harbinger-title-new-republic-nexus.webp", cost = 5, aliases = { "Harbinger {NR} [Nexus]" } })

Card:new(Title, NR_L,{ name = "Champion {NR}", front = "https://images.swarmada.wiki/images/champion-title-new-republic-nexus.webp", cost = 3, aliases = { "Champion {NR} [Nexus]" } })
Card:new(Title, NR_L,{ name = "Ralroost {NR}", front = "https://images.swarmada.wiki/images/ralroost-title-new-republic-nexus.webp", cost = 8, aliases = { "Ralroost {NR} [Nexus]" } })



----------- Community Content (formerly ARC)

-- Ships
Ship:new(LargeShip,REPUBLIC_L_SHIP,{
	name = "Venator Star Destroyer Imperator Refit [Community]",
    front =     "https://images.swarmada.wiki/images/venator-star-destroyer-imperator-refit-community.webp",
    mesh =      ASSETS_ROOT.."ships/republic/venator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/venator/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/venator/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 95,
	aliases = {"Venator Star Destroyer Imperator Refit [ARC]", "Venator Star Destroyer Imperator Refit [Community]"},
    command = 3
})
Ship:new(MediumShip,SEPARATIST_L_SHIP,{
	name = "Munificent-class Command Frigate [Community]",
    front =     "https://images.swarmada.wiki/images/munificent-class-command-frigate-community.webp",
    mesh =      ASSETS_ROOT.."ships/separatist/munificent/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/munificent/comms_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/munificent/ruler.obj",
    maneuver = {{"I"},{"I","II"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 74,
	aliases = {"Munificent-class Command Frigate [ARC]", "Munificent-class Command Frigate [Community]"},
    command = 2
})
Ship:new(SmallShip,SEPARATIST_L_SHIP,{
	name = "Quarren Prototype Gunship [Community]",
    front =     "https://images.swarmada.wiki/images/quarren-prototype-gunship-cis-community.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/mc30/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/mc30/torpedo_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/mc30/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","II"},{"-","I","I","-"}},
    defense_tokens = {DEF_EVADE, DEF_EVADE, DEF_REDIRECT, DEF_REDIRECT},
    shields = {3,3,3,2},
    cost = 63,
    aliases = {"Quarren Prototype Gunship [ARC]", "Quarren Prototype Gunship [Community]"},
    command = 2
})
Ship:new(SmallShip,REPUBLIC_L_SHIP,{
	name = "Arquitens-class Light Cruiser [Community]",
    front =     "https://images.swarmada.wiki/images/arquitens-class-light-cruiser-republic-community.webp",
    mesh =      ASSETS_ROOT.."ships/empire/arquitens/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/arquitens/light_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/arquitens/ruler.obj",
    maneuver = {{"II"},{"-","II"},{"-","-","II"}},
    defense_tokens = {DEF_EVADE,DEF_EVADE,DEF_REDIRECT,DEF_CONTAIN},
    shields = {2,2,2,2},
    cost = 49,
    aliases = {"Arquitens-class Light Cruiser [ARC]", "Arquitens-class Light Cruiser [Community]"},
    command = 2
})
Ship:new(SmallShip,REBEL_L_SHIP,{
	name = "Modified Pelta-class Assault Ship [Community]",
    front =     "https://images.swarmada.wiki/images/modified-pelta-class-assault-ship-errata-community.webp",
    mesh =      ASSETS_ROOT.."ships/rebel/pelta/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/rebel/pelta/assault_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/rebel/pelta/ruler.obj",
    maneuver = {{"II"},{"I","I"}},
    defense_tokens = {DEF_EVADE, DEF_BRACE, DEF_REDIRECT},
    shields = {3,2,2,1},
    cost = 52,
    aliases = {"Modified Pelta-class Assault Ship [ARC]", "Modified Pelta-class Assault Ship [Community]"},
    command = 2
})
Ship:new(MediumShip,EMPIRE_L_SHIP,{
	name = "Interdictor Combat Refit [Community]",
    front =     "https://images.swarmada.wiki/images/interdictor-combat-refit-errata-community.webp",
    mesh =      ASSETS_ROOT.."ships/empire/interdictor/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/empire/interdictor/combat_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/interdictor/ruler.obj",
    maneuver = {{"I"},{"I","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_CONTAIN},
    shields = {3,2,2,2},
    cost = 85,
    aliases = {"Interdictor Combat Refit [ARC]", "Interdictor Combat Refit [Community]"},
    command = 2
})
Ship:new(MediumShip,SEPARATIST_L_SHIP,{
	name = "Munificent-class Comms Frigate [Community]",
    front =     "https://images.swarmada.wiki/images/munificent-class-comms-frigate-errata-community.webp",
    -- back =      ASSETS_ROOT.."ships/separatist/munificent/comms_card_orig_back.jpg",
    mesh =      ASSETS_ROOT.."ships/separatist/munificent/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/separatist/munificent/comms_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/separatist/munificent/ruler.obj",
    maneuver = {{"I"},{"I","II"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 65,
	aliases = {"Munificent-class Comms Frigate [ARC]", "Munificent Comms Frigate [ARC]", "Munificent-class Comms Frigate [Community]", "Munificent Comms Frigate [Community]"},
    command = 2
})
Ship:new(MediumShip,REPUBLIC_L_SHIP,{
	name = "Acclamator II-class Assault Ship [Community]",
    front =     "https://images.swarmada.wiki/images/acclamator-ii-class-assault-ship-errata-community.webp",
    mesh =      ASSETS_ROOT.."ships/republic/acclamator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/acclamator/II_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/acclamator/ruler.obj",
    maneuver = {{"I"},{"I","-"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {4,2,2,2},
    cost = 67,
	aliases = {"Acclamator II-class Assault Ship [Community]"},
    command = 3
})
Ship:new(LargeShip,REPUBLIC_L_SHIP,{
	name = "Venator I-class Star Destroyer [Community]",
    front =     "https://images.swarmada.wiki/images/venator-i-class-star-destroyer-errata-community.webp",
    mesh =      ASSETS_ROOT.."ships/republic/venator/mesh.obj",
    diffuse =   ASSETS_ROOT.."ships/republic/venator/I_diffuse.jpg",
    ruler =     ASSETS_ROOT.."ships/republic/venator/ruler.obj",
    maneuver = {{"I"},{"I","I"},{"-","I","-"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_CONTAIN,DEF_SALVO},
    shields = {4,3,3,2},
    cost = 86,
	aliases = {"Venator I-class Star Destroyer [Community]"},
    command = 3
})
Ship:new(MediumShip,REPUBLIC_L_SHIP,{
	name = "Victory I-class Star Destroyer (GAR) [Community]",
    front =     "https://images.swarmada.wiki/images/victory-i-class-star-destroyer-republic-errata-community.webp",
    mesh =      CUSTOM_ASSETS.."ships/empire/victory_update/mesh.obj",
    diffuse =   CUSTOM_ASSETS.."ships/republic/victory/I_diffuse_GAR.jpg",
    ruler =     ASSETS_ROOT.."ships/empire/victory/ruler.obj",
    maneuver = {{"I"},{"-","I"}},
    defense_tokens = {DEF_BRACE,DEF_REDIRECT,DEF_SALVO},
    shields = {3,3,3,1},
    cost = 71,
    aliases = {"Victory I-class Star Destroyer {GAR} [Community]", "Victory I-class Star Destroyer (GAR) [Community]"},
    command = 3
})
Ship:new(SmallShip,REPUBLIC_L_SHIP, {
    name = "Arquitens-class Assault Cruiser (GAR) [Community]",
    front = "https://images.swarmada.wiki/images/arquitens-class-assault-cruiser-community.webp",
    mesh = CUSTOM_ASSETS.."ships/republic/arq_gar/mesh.obj",
    diffuse = CUSTOM_ASSETS.."ships/republic/arq_gar/assault_diffuse.jpg",
    ruler = CUSTOM_ASSETS.."ships/republic/arq_gar/ruler.obj", 
    maneuver = {{"II"},{"-","II"},{"-","-","II"}},
    defense_tokens = {DEF_REDIRECT, DEF_SALVO, DEF_EVADE, DEF_EVADE},
    shields = {2,2,2,2}, -- Front, left, right, rear
    cost = 46,
    aliases = {"Arquitens-class Assault Cruiser [LegacyBeta]", "Arquitens-class Assault Cruiser [Legacy]", "Arquitens-class Assault Cruiser [Community]", "Arquitens-class Assault Cruiser (GAR) [Community]"},
    command = 2
})
Ship:new(SmallShip,REPUBLIC_L_SHIP, {
    name = "Arquitens-class Escort Cruiser (GAR) [Community]",
    front = "https://images.swarmada.wiki/images/arquitens-class-escort-cruiser-community.webp",
    mesh = CUSTOM_ASSETS.."ships/republic/arq_gar/mesh.obj",
    diffuse = CUSTOM_ASSETS.."ships/republic/arq_gar/escort_diffuse.jpg",
    ruler = CUSTOM_ASSETS.."ships/republic/arq_gar/ruler.obj", 
    maneuver = {{"II"},{"-","II"},{"-","-","II"}},
    defense_tokens = {DEF_REDIRECT, DEF_SALVO, DEF_EVADE, DEF_EVADE},
    shields = {2,2,2,2}, -- Front, left, right, rear
    cost = 51,
    aliases = {"Arquitens-class Escort Cruiser [LegacyBeta]", "Arquitens-class Escort Cruiser [Legacy]", "Arquitens-class Escort Cruiser [Community]", "Arquitens-class Escort Cruiser (GAR) [Community]"},
    command = 2
})
Ship:new(SmallShip,SEPARATIST_L_SHIP, {
    name = "Pinnace-class Corsair [Community]",
    front = "https://images.swarmada.wiki/images/pinnace-class-corsair-community.webp",
    mesh = CUSTOM_ASSETS.."ships/separatist/pinnace/mesh.obj",
    diffuse = CUSTOM_ASSETS.."ships/separatist/pinnace/corsair_diffuse.jpg",
    ruler = CUSTOM_ASSETS.."ships/separatist/pinnace/ruler.obj", 
    maneuver = {{"II"},{"II","-"},{"-","II","I"},{"-","II","-","I"}},
    defense_tokens = {DEF_SALVO, DEF_EVADE, DEF_REDIRECT},
    shields = {2,2,2,1}, -- Front, left, right, rear
    cost = 40,
    aliases = {"Pinnace-class Corsair [LegacyBeta]", "Pinnace-class Corsair [Legacy]", "Pinnace-class Corsair [Community]"},
    command = 1
    })
Ship:new(SmallShip,SEPARATIST_L_SHIP, {
    name = "Pinnace-class Corvette [Community]",
    front = "https://images.swarmada.wiki/images/pinnace-class-corvette-community.webp",
    mesh = CUSTOM_ASSETS.."ships/separatist/pinnace/mesh.obj",
    diffuse = CUSTOM_ASSETS.."ships/separatist/pinnace/corvette_diffuse.jpg",
    ruler = CUSTOM_ASSETS.."ships/separatist/pinnace/ruler.obj", 
    maneuver = {{"II"},{"II","-"},{"-","II","I"},{"-","II","-","I"}},
    defense_tokens = {DEF_SALVO, DEF_EVADE, DEF_REDIRECT},
    shields = {2,2,2,1}, -- Front, left, right, rear
    cost = 43,
    aliases = {"Pinnace-class Corvette [LegacyBeta]", "Pinnace-class Corvette [Legacy]", "Pinnace-class Corvette [Legacy]", "Pinnace-class Corvette [Community]"},
    command = 1
    })
    Ship:new(MediumShip, REBEL_L_SHIP, {
        name = "Assault Frigate Mark I Type V [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/assault-frigate-mark-i-type-v-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=62&v=cb3c41155142",
        mesh = CUSTOM_ASSETS .. "ships/rebel/afm1/afm1a_mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/rebel/afm1/afm1a_texture.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "-", "I", "I" } },
        defense_tokens = { DEF_REDIRECT, DEF_SALVO, DEF_BRACE },
        shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
        cost = 62,
        aliases = { "Assault Frigate Mark I Type V [ContentPlaytest]", "Assault Frigate Mark I A [ContentPlaytest]", "Assault Frig. Mk.I A [ContentPlaytest]", "Assault Frigate Mark I Type V [Beta]", "Assault Frigate Mark I A [Beta]", "Assault Frig. Mk.I A [Beta]" },
        command = 3
    })
    Ship:new(MediumShip, REBEL_L_SHIP, {
        name = "Assault Frigate Mark I Type VI [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/assault-frigate-mark-i-type-vi-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=66&v=da9873f3b94a",
        mesh = CUSTOM_ASSETS .. "ships/rebel/afm1/afm1b_mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/rebel/afm1/afm1b_texture.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "II" }, { "I", "I" }, { "-", "I", "I" } },
        defense_tokens = { DEF_REDIRECT, DEF_SALVO, DEF_BRACE },
        shields = { 3, 3, 3, 2 }, -- Front, left, right, rear
        cost = 66,
        aliases = { "Assault Frigate Mark I Type VI [ContentPlaytest]", "Assault Frigate Mark I B [ContentPlaytest]", "Assault Frig. Mk.I B [ContentPlaytest]", "Assault Frigate Mark I Type VI [Beta]", "Assault Frigate Mark I B [Beta]", "Assault Frig. Mk.I B [Beta]" },
        command = 3
    })
    Ship:new(MediumShip, EMPIRE_L_SHIP, {
        name = "Dreadnaught-class Support Refit [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/dreadnaught-class-imperial-refit-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=64&v=002004bbb8f0",
        mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/empire/dread/dread-imperial-diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "I" }, { "I", "I" } },
        defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
        shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
        cost = 64,
        aliases = { "Dreadnaught-class Support Refit [ContentPlaytest]", "Support Refit [ContentPlaytest]", "Dreadnaught Support Refit [ContentPlaytest]", "Dreadnaught-class Imperial Refit [ContentPlaytest]", "Dreadnaught Imperial Refit [ContentPlaytest]", "Dreadnaught-class Support Refit [Beta]", "Support Refit [Beta]", "Dreadnaught Support Refit [Beta]", "Dreadnaught-class Imperial Refit [Beta]", "Dreadnaught Imperial Refit [Beta]" },
        command = 3
    })
    Ship:new(MediumShip, EMPIRE_L_SHIP, {
        name = "Dreadnaught-class Battle Refit [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/dreadnaught-class-katana-refit-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=64&v=d6f78632fdd1",
        mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/empire/dread/dread-katana-diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "I" }, { "I", "I" } },
        defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
        shields = { 3, 2, 2, 1 }, -- Front, left, right, rear
        cost = 64,
        aliases = { "Dreadnaught-class Battle Refit [ContentPlaytest]", "Battle Refit [ContentPlaytest]", "Dreadnaught Battle Refit [ContentPlaytest]", "Dreadnaught-class Katana Refit [ContentPlaytest]", "Dreadnaught Katana Refit [ContentPlaytest]", "Dreadnaught-class Battle Refit [Beta]", "Battle Refit [Beta]", "Dreadnaught Battle Refit [Beta]", "Dreadnaught-class Katana Refit [Beta]", "Dreadnaught Katana Refit [Beta]" },
        command = 3
    })
    Ship:new(MediumShip, REPUBLIC_L_SHIP, {
        name = "Dreadnaught-class Heavy Cruiser [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/dreadnaught-class-judicial-cruiser-republic-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=62&v=eb58e8fa0a40",
        mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/republic/dread_gar/dread-gar-judicial-diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "I" }, { "I", "I" } },
        defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
        shields = { 3, 2, 2, 1 },
        cost = 62,
        aliases = { "Dreadnaught-class Heavy Cruiser [ContentPlaytest]", "Heavy Cruiser [ContentPlaytest]", "Dreadnaught Heavy Cruiser [ContentPlaytest]", "Dreadnaught-class Heavy Cruiser [Beta]", "Heavy Cruiser [Beta]", "Dreadnaught Heavy Cruiser [Beta]" },
        command = 3
    })
    Ship:new(MediumShip, REPUBLIC_L_SHIP, {
        name = "Dreadnaught-class Judicial Cruiser [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/dreadnaught-class-katana-cruiser-republic-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=63&v=572905f7097b",
        mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/republic/dread_gar/dread-gar-heavy-diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "I" }, { "I", "I" } },
        defense_tokens = { DEF_REDIRECT, DEF_BRACE, DEF_BRACE },
        shields = { 3, 2, 2, 1 },
        cost = 63,
        aliases = { "Dreadnaught-class Judicial Cruiser [ContentPlaytest]", "Judicial Cruiser [ContentPlaytest]", "Dreadnaught Judicial Cruiser [ContentPlaytest]", "Dreadnaught-class Katana Cruiser [ContentPlaytest]", "Dreadnaught Katana Cruiser [ContentPlaytest]", "Dreadnaught-class Judicial Cruiser [Beta]", "Judicial Cruiser [Beta]", "Dreadnaught Judicial Cruiser [Beta]", "Dreadnaught-class Katana Cruiser [Beta]", "Dreadnaught Katana Cruiser [Beta]" },
        command = 3
    })
    Ship:new(MediumShip, SEPARATIST_L_SHIP, {
        name = "Pammant-class Dreadnaught Cruiser [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/pammant-class-dreadnaught-cruiser-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=68&v=6dbd2119e9c3",
        mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/republic/dread_gar/dread-gar-judicial-diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "I" }, { "I", "I" }, { "I", "II", "-" } },
        defense_tokens = { DEF_EVADE, DEF_BRACE, DEF_REDIRECT },
        shields = { 3, 2, 2, 1 },
        cost = 68,
        aliases = { "Pammant-class Dreadnaught Cruiser [ContentPlaytest]", "pammant [ContentPlaytest]", "Pammant-class Dreadnaught Cruiser [Beta]", "pammant [Beta]" },
        command = 3
    })
    Ship:new(MediumShip, SEPARATIST_L_SHIP, {
        name = "Minntooine-class Dreadnaught Carrier [ContentPlaytest]",
        front = "https://images.swarmada.wiki/images/minntooine-class-dreadnaught-carrier-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=ship&sf-points=66&v=b885eedca70a",
        mesh = CUSTOM_ASSETS .. "ships/republic/dread_gar/mesh.obj",
        diffuse = CUSTOM_ASSETS .. "ships/republic/dread_gar/dread-gar-judicial-diffuse.jpg",
        ruler = CUSTOM_ASSETS .. "ships/republic/dread_gar/ruler.obj",
        maneuver = { { "I" }, { "I", "-" }, { "I", "I", "-" } },
        defense_tokens = { DEF_EVADE, DEF_BRACE, DEF_REDIRECT },
        shields = { 3, 2, 2, 1 },
        cost = 66,
        aliases = { "Minntooine-class Dreadnaught Carrier [ContentPlaytest]", "minntooine [ContentPlaytest]", "Minntooine-class Dreadnaught Carrier [Beta]", "minntooine [Beta]" },
        command = 3
    })

----------- Content Playtest Upgrades
Veteran = {
    type = "Veteran",
    back = CUSTOM_ASSETS.."cards/officer/back.jpg"
}
EmpireRepublic_L = { factions = { "!Empire", "!Republic" } }

-- Commander
Card:new(Commander, Rebel_L, {name="Admiral Nantz [ContentPlaytest]", front="https://images.swarmada.wiki/images/admiral-nantz-commander-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=36&v=d8b61e30b191", cost=36, aliases = { "Admiral Nantz [ContentPlaytest]", "Nantz [ContentPlaytest]", "Nantz Admiral [ContentPlaytest]", "Admiral Nantz [Beta]", "Nantz [Beta]", "Nantz Admiral [Beta]" }})
Card:new(Commander, Empire_L, {name="Captain Pellaeon [ContentPlaytest]", front="https://images.swarmada.wiki/images/captain-pellaeon-commander-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=23&v=f216ca94201e", cost=23, aliases = { "Captain Pellaeon [ContentPlaytest]", "Pellaeon [ContentPlaytest]", "Captain Pellaeon [Beta]", "Pellaeon [Beta]" }})

-- Defensive Retrofit
Card:new(DefensiveRetrofit, Rebel_L, {name="Evasive Stabilizers [ContentPlaytest]", front="https://images.swarmada.wiki/images/evasive-stabilizers-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=2&v=807ac2dab460", cost=2, aliases = { "Evasive Stabilizers [ContentPlaytest]", "Evasive Stabilizers [Beta]" }})

-- Fleet Support
Card:new(FleetSupport, {name="Combat Information Center [ContentPlaytest]", front="https://images.swarmada.wiki/images/combat-information-center-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=8&v=16aa5d9a9f1f", cost=8, aliases = { "Combat Information Center [ContentPlaytest]", "Combat Information Center [Beta]" }})

-- Ion Cannons
Card:new(IonCannons, {name="Overcharged Ion Emitters [ContentPlaytest]", front="https://images.swarmada.wiki/images/overcharged-ion-emitters-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=8&v=a1f3188e9337", cost=8, aliases = { "Overcharged Ion Emitters [ContentPlaytest]", "Overcharged Ion Emitters [Beta]" }})

-- Offensive Retrofit
Card:new(OffensiveRetrofit, Empire_L, {name="Fighter Ops Center [ContentPlaytest]", front="https://images.swarmada.wiki/images/fighter-ops-center-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=5&v=afa6544a3cc0", cost=5, aliases = { "Fighter Ops Center [ContentPlaytest]", "Fighter Ops Center [Beta]" }})
Card:new(OffensiveRetrofit, Rebel_L, {name="Maneuverability Fins [ContentPlaytest]", front="https://images.swarmada.wiki/images/maneuverability-fins-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=4&v=c0e4193a7291", cost=4, aliases = { "Maneuverability Fins [ContentPlaytest]", "Maneuverability Fins [Beta]" }})

-- Title
Card:new(Title, Empire_L, {name="Abrogator [ContentPlaytest]", front="https://images.swarmada.wiki/images/abrogator-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=7&v=6fe613d79d5a", cost=7, aliases = { "Abrogator [ContentPlaytest]", "Abrogator [Beta]" }})
Card:new(Title, Empire_L, {name="Assailer [ContentPlaytest]", front="https://images.swarmada.wiki/images/assailer-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=5&v=dd310cbff09a", cost=5, aliases = { "Assailer [ContentPlaytest]", "Assailer [Beta]" }})
Card:new(Title, Empire_L, {name="Cerastes [ContentPlaytest]", front="https://images.swarmada.wiki/images/cerastes-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=4&v=63380de26d2e", cost=4, aliases = { "Cerastes [ContentPlaytest]", "Cerastes [Beta]" }})
Card:new(Title, Republic_L, {name="Claymore of Bonadan [ContentPlaytest]", front="https://images.swarmada.wiki/images/claymore-of-bonadan-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=5&v=31c0d4a59b03", cost=5, aliases = { "Claymore of Bonadan [ContentPlaytest]", "Claymore [ContentPlaytest]", "Claymore of Bonadan [Beta]", "Claymore [Beta]" }})
Card:new(Title, Rebel_L, {name="Fleet Group Two [ContentPlaytest]", front="https://images.swarmada.wiki/images/fleet-group-two-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=3&v=c25d9ea45ce6", cost=3, aliases = { "Fleet Group Two [ContentPlaytest]", "Fleet Group Two [Beta]" }})
Card:new(Title, Empire_L, {name="Hoplite [ContentPlaytest]", front="https://images.swarmada.wiki/images/hoplite-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=4&v=7e1a5ea29075", cost=4, aliases = { "Hoplite [ContentPlaytest]", "Hoplite [Beta]" }})
Card:new(Title, Empire_L, {name="Ironclad [ContentPlaytest]", front="https://images.swarmada.wiki/images/ironclad-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=4&v=3829881a2912", cost=4, aliases = { "Ironclad [ContentPlaytest]", "Ironclad [Beta]" }})
Card:new(Title, Republic_L, {name="Judicial Fleet [ContentPlaytest]", front="https://images.swarmada.wiki/images/judicial-fleet-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=3&v=31e253ff01e6", cost=3, aliases = { "Judicial Fleet [ContentPlaytest]", "Judicial [ContentPlaytest]", "Judicial Fleet [Beta]", "Judicial [Beta]" }})
Card:new(Title, Rebel_L, {name="Kalleran Pride [ContentPlaytest]", front="https://images.swarmada.wiki/images/kalleran-pride-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=5&v=3d8bfece4c09", cost=5, aliases = { "Kalleran Pride [ContentPlaytest]", "Kalleran Pride [Beta]" }})
Card:new(Title, EmpireRepublic_L, {name="Katana Fleet [ContentPlaytest]", front="https://images.swarmada.wiki/images/katana-fleet-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=3&v=efdb03fbe88c", cost=3, aliases = { "Katana Fleet [ContentPlaytest]", "Katana Fleet [Beta]" }})
Card:new(Title, Rebel_L, {name="Liberty Star [ContentPlaytest]", front="https://images.swarmada.wiki/images/liberty-star-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=5&v=9cfefcb6e974", cost=5, aliases = { "Liberty Star [ContentPlaytest]", "Liberty Star [Beta]" }})
Card:new(Title, Rebel_L, {name="Lightmaker [ContentPlaytest]", front="https://images.swarmada.wiki/images/lightmaker-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=5&v=234b3f7f6cf6", cost=5, aliases = { "Lightmaker [ContentPlaytest]", "Lightmaker [Beta]" }})
Card:new(Title, Rebel_L, {name="Peregrine [ContentPlaytest]", front="https://images.swarmada.wiki/images/peregrine-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=3&v=becf6afc0358", cost=3, aliases = { "Peregrine [ContentPlaytest]", "Peregrine [Beta]" }})
Card:new(Title, Empire_L, {name="Reprisal [ContentPlaytest]", front="https://images.swarmada.wiki/images/scimitar-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=6&v=97838102d3db", cost=6, aliases = { "Reprisal [ContentPlaytest]", "Scimitar [ContentPlaytest]", "Reprisal [Beta]", "Scimitar [Beta]" }})
Card:new(Title, Empire_L, {name="Seventh Fleet Logistics [ContentPlaytest]", front="https://images.swarmada.wiki/images/7th-fleet-logistics-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=4&v=16603412c43d", cost=4, aliases = { "Seventh Fleet Logistics [ContentPlaytest]", "7th Fleet Logistics [ContentPlaytest]", "Seventh Fleet Logistics [Beta]", "7th Fleet Logistics [Beta]" }})
Card:new(Title, Rebel_L, {name="Sharu's Luck [ContentPlaytest]", front="https://images.swarmada.wiki/images/sharus-luck-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=3&v=eee3af55e2ba", cost=3, aliases = { "Sharu's Luck [ContentPlaytest]", "Sharu's Luck [Beta]" }})
Card:new(Title, Rebel_L, {name="Temperance [ContentPlaytest]", front="https://images.swarmada.wiki/images/temperance-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=6&v=1b3ce3226331", cost=6, aliases = { "Temperance [ContentPlaytest]", "Temperance [Beta]" }})
Card:new(Title, EmpireRepublic_L, {name="Thruster Retrofit [ContentPlaytest]", front="https://images.swarmada.wiki/images/reactor-power-reroute-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=4&v=da0dce75ad18", cost=4, aliases = { "Thruster Retrofit [ContentPlaytest]", "Reactor Power Reroute [ContentPlaytest]", "Thruster Retrofit [Beta]", "Reactor Power Reroute [Beta]" }})
Card:new(Title, Republic_L, {name="Valorum's Blade [ContentPlaytest]", front="https://images.swarmada.wiki/images/valorums-blade-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=3&v=03e13218714a", cost=3, aliases = { "Valorum's Blade [ContentPlaytest]", "Valorum's Blade [Beta]" }})
Card:new(Title, Rebel_L, {name="Virtue's Reward [ContentPlaytest]", front="https://images.swarmada.wiki/images/virtues-reward-title-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=4&v=6a7627b389ed", cost=4, aliases = { "Virtue's Reward [ContentPlaytest]", "Virtue's Reward [Beta]" }})

-- Turbolaser
Card:new(Turbolaser, Republic_L, {name="Type QX-40 Ionized Batteries [ContentPlaytest]", front="https://images.swarmada.wiki/images/type-qx-40-ionized-batteries-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=2&v=cfb45f48f108", cost=2, aliases = { "Type QX-40 Ionized Batteries [ContentPlaytest]", "Type QX-40 Ionized Batteries [Beta]" }})

-- Veteran
Card:new(Veteran, Empire_L, {name="Chief Engineer [ContentPlaytest]", front="https://images.swarmada.wiki/images/chief-engineer-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=0&v=b9d67cdd8c60", cost=0, aliases = { "Chief Engineer [ContentPlaytest]", "Seventh Fleet Engineer [ContentPlaytest]", "Chief Engineer [Beta]", "Seventh Fleet Engineer [Beta]" }})
Card:new(Veteran, Empire_L, {name="Gunnery Sergeant [ContentPlaytest]", front="https://images.swarmada.wiki/images/gunnery-sergeant-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=0&v=182d428adf6d", cost=0, aliases = { "Gunnery Sergeant [ContentPlaytest]", "Seventh Fleet Gunner [ContentPlaytest]", "Gunnery Sergeant [Beta]", "Seventh Fleet Gunner [Beta]" }})
Card:new(Veteran, Empire_L, {name="Head Navigator [ContentPlaytest]", front="https://images.swarmada.wiki/images/head-navigator-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=0&v=d3b48a912387", cost=0, aliases = { "Head Navigator [ContentPlaytest]", "Seventh Fleet Navigator [ContentPlaytest]", "Head Navigator [Beta]", "Seventh Fleet Navigator [Beta]" }})
Card:new(Veteran, Empire_L, {name="Petty Officer [ContentPlaytest]", front="https://images.swarmada.wiki/images/petty-officer-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=0&v=6eb4b0c15d01", cost=0, aliases = { "Petty Officer [ContentPlaytest]", "Petty Chief [ContentPlaytest]", "Seventh Fleet Sergeant [ContentPlaytest]", "Petty Officer [Beta]", "Petty Chief [Beta]", "Seventh Fleet Sergeant [Beta]" }})
Card:new(Veteran, Empire_L, {name="Quartermaster [ContentPlaytest]", front="https://images.swarmada.wiki/images/quartermaster-content-playtest.webp?sf-layout=ce-normal-v1&sf-kind=upgrade&sf-points=0&v=a0dcd1620f38", cost=0, aliases = { "Quartermaster [ContentPlaytest]", "Seventh Fleet Chief [ContentPlaytest]", "Quartermaster [Beta]", "Seventh Fleet Chief [Beta]" }})


-- Squadrons
Squadron:new(xwing, REBEL_L_SQUAD, {
	name = "Luke Skywalker [Community]",
    front =     "https://images.swarmada.wiki/images/luke-skywalker-x-wing-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/xwing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 20,
    aliases = {"Luke Skywalker [ARC]", "Luke Skywalker - X-wing Squadron [ARC]", "Luke Skywalker [Community]", "Luke Skywalker - X-wing Squadron [Community]"}
})
Squadron:new(yt1300, REBEL_L_SQUAD, {
	name = "Han Solo [Community]",
    front =     "https://images.swarmada.wiki/images/han-solo-millennium-falcon-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/yt1300/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/yt1300/gr_ro_model.obj",
    move = 3,
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 24,
    aliases = {"Han Solo [ARC]", "Han Solo - Millennium Falcon [ARC]", "Han Solo [Community]", "Han Solo - Millennium Falcon [Community]"}
})
Squadron:new(adv, EMPIRE_L_SQUAD, {
	name = "Darth Vader - TIE Adv [Community]",
    front =     "https://images.swarmada.wiki/images/darth-vader-tie-advanced-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/adv/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 20,
    aliases = {"Darth Vader - TIE Adv [ARC]", 'Darth Vader - TIE Advanced Squadron [ARC]', "Darth Vader - TIE Adv [Community]", "Darth Vader - TIE Advanced Squadron [Community]"}
})
-- Adept, Counter, Dodge
Squadron:new(delta, REPUBLIC_L_SQUAD, {
	name = "Delta-7 Aethersprite Squadron [Community]",
    front =     "https://images.swarmada.wiki/images/delta-7-aethersprite-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/base_diffuse.jpg",
    cost = 15,
    aliases = {"Delta-7 Aethersprite Squadron [ARC]", 'Delta-7 Aethersprite Squadrons', "Delta-7 Aethersprite", "Delta-7", "Delta-7 Aethersprite Squadron [Community]"}
})
-- Adept, Counter
Squadron:new(delta, REPUBLIC_L_SQUAD, {
	name = "Luminara Unduli [Community]",
    front =     "https://images.swarmada.wiki/images/luminara-unduli-delta-7-aethersprite-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/luminara_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_model.obj",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 20,
    aliases = {"Luminara Unduli [ARC]", "Luminara Unduli - Delta-7 Aethersprite Squadron", "Luminara Unduli [Community]"}
})
-- Adept, Counter
Squadron:new(delta, REPUBLIC_L_SQUAD, {
	name = "Plo Koon [Community]",
    front =     "https://images.swarmada.wiki/images/plo-koon-delta-7-aethersprite-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/plo_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_model.obj",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 21,
    aliases = {"Plo Koon [ARC]", "Plo Koon - Delta-7 Aethersprite Squadron", "Plo Koon [Community]"}
})
--  Relay, Screen
Squadron:new(belbullab, SEPARATIST_L_SQUAD, {
	name = "Belbullab-22 Starfighter Squadron [Community]",
    front =     "https://images.swarmada.wiki/images/belbullab-22-starfighter-squadron-errata-community.webp",
    cost = 14,
    aliases = {"Belbullab-22 Starfighter Squadron [ARC]", 'Belbullab-22 Starfighter Squadrons', "Belbullab-22 Starfighter", "Belbullab-22", "Belbullab-22 Starfighter Squadron [Community]"}
})
Squadron:new(lambda, EMPIRE_L_SQUAD, {
	name = "Lambda-class Shuttle [Community]",
    front =     "https://images.swarmada.wiki/images/lambda-class-shuttle-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/lambda/base_diffuse.jpg",
    cost = 14,
    aliases = {"Lambda-class Shuttle [Community]"}
})
Squadron:new(phantom, EMPIRE_L_SQUAD, {
	name = "TIE Phantom Squadron [Community]",
    front =     "https://images.swarmada.wiki/images/tie-phantom-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/empire/pha/base_diffuse.jpg",
    cost = 13,
    aliases = {"TIE Phantom Squadron [Community]"}
})
Squadron:new(yv666, EMPIRE_L_SQUAD, {
	name = "YV-666 [Community]",
    front =     "https://images.swarmada.wiki/images/yv-666-errata-community.webp",
    cost = 15,
    aliases = {"YV-666 [Community]"}
})
Squadron:new(hwk, REBEL_L_SQUAD, {
	name = "Kanan Jarrus [Community]",
    front =     "https://images.swarmada.wiki/images/kanan-jarrus-hwk-290-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/hwk/ace_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/rebel/hwk/as_cl_ro_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 19,
    aliases = {"Kanan Jarrus - HWK-290 [Community]", "Kanan Jarrus [Community]"}
})
Squadron:new(vcx, REBEL_L_SQUAD, {
	name = "VCX-100 Freighter [Community]",
    front =     "https://images.swarmada.wiki/images/vcx-100-freighter-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/rebel/vcx/base_diffuse.jpg",
    cost = 14,
    aliases = {"VCX-100 Freighter [Community]"}
})
Squadron:new(arc, REPUBLIC_L_SQUAD, {
	name = '"Odd Ball" [Community]',
    front =     "https://images.swarmada.wiki/images/odd-ball-arc-170-starfighter-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/arc/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_EVADE},
    cost = 20,
    aliases = {"Odd Ball - ARC-170 Starfighter Squadron [Community]", "Odd Ball [Community]", "\"Odd Ball\" [Community]"}
})
Squadron:new(ywing_gar, REPUBLIC_L_SQUAD, {
	name = "Matchstick [Community]",
    front =     "https://images.swarmada.wiki/images/matchstick-btl-b-y-wing-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/ywing/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 14,
    aliases = {"Matchstick - BTL-B Y-Wing Squadron [Community]", "Matchstick [Community]"}
})
Squadron:new(delta, REPUBLIC_L_SQUAD, {
	name = "Kit Fisto [Community]",
    front =     "https://images.swarmada.wiki/images/kit-fisto-delta-7-aethersprite-squadron-errata-community.webp",
    diffuse =   ASSETS_ROOT.."squadrons/republic/delta/kit_diffuse.jpg",
    mesh =      ASSETS_ROOT.."squadrons/republic/delta/ad_co_in_model.obj",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 22,
    aliases = {"Kit Fisto - Delta-7 Aethersprite Squadron [Community]", "Kit Fisto [Community]"}
})
Squadron:new(belbullab, SEPARATIST_L_SQUAD, {
	name = "General Grievous [Community]",
    front =     "https://images.swarmada.wiki/images/general-grievous-belbullab-22-starfighter-squadron-errata-community.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/separatist/belbullab/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 22,
    aliases = {"General Grievous - Belbullab-22 Starfighter Squadron [Community]", "General Grievous [Community]"}
})
Squadron:new(belbullab, SEPARATIST_L_SQUAD, {
	name = "Wat Tambor [Community]",
    front =     "https://images.swarmada.wiki/images/wat-tambor-belbullab-22-starfighter-squadron-errata-community.webp",
    diffuse =   CUSTOM_ASSETS.."squadrons/separatist/belbullab/ace_diffuse.jpg",
    mesh =      CUSTOM_ASSETS.."squadrons/separatist/belbullab/es_re_sc_model.obj",
    defense_tokens = {DEF_BRACE,DEF_EVADE},
    cost = 18,
    aliases = {"Wat Tambor - Belbullab-22 Starfighter Squadron [Community]", "Wat Tambor [Community]"}
})
Squadron:new(vulture, SEPARATIST_L_SQUAD, {
	name = "Haor Chall Prototypes [Community]",
    front =     "https://images.swarmada.wiki/images/haor-chall-prototypes-vulture-class-droid-fighter-squadron-errata-community.webp",
    diffuse = ASSETS_ROOT.."squadrons/separatist/vulture/ace_diffuse.jpg",
    defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 13,
    aliases = {"Haor Chall Prototypes - Vulture-class Droid Fighter Squadron [Community]", "Haor Chall Prototypes [Community]"}
})
Squadron:new(yv666, SEPARATIST_L_SQUAD, {
	name = "Moralo Eval {CIS} [Community]",
    front =     "https://images.swarmada.wiki/images/moralo-eval-yv-666-separatist-community.webp",
    mesh =      ASSETS_ROOT.."squadrons/empire/yv666/gr_ro_model.obj",
    diffuse =   ASSETS_ROOT.."squadrons/empire/yv666/ace_diffuse.jpg",
    move = 3,
    defense_tokens = {DEF_BRACE},
    cost = 22,
    aliases = {"Moralo Eval - YV-666 {CIS} [Community]", "Moralo Eval {CIS} [Community]"}
})
star_courier = {
    mesh = CUSTOM_ASSETS .. "squadrons/separatist/sith-infil/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/separatist/sith-infil/diffuse.jpg",
    health = 7,
    move = 3,
    defense_tokens = {}
}
Squadron:new(star_courier, SEPARATIST_L_SQUAD, {
    name = "Star Courier [Community]",
    front = "https://images.swarmada.wiki/images/star-courier-community.webp",
    cost = 17,
    aliases = { "Star Courier [Legacy]", "Star Courier [Community]" }
})
Squadron:new(star_courier, SEPARATIST_L_SQUAD, {
    name = "Darth Maul [Community]",
    front = "https://images.swarmada.wiki/images/darth-maul-scimitar-community.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/separatist/sith-infil/diffuse_ace.jpg",
    defense_tokens = { DEF_BRACE, DEF_EVADE},
    cost = 24,
    aliases = { "Darth Maul - Scimitar [Legacy]", "Darth Maul - Scimitar [Community]", "Darth Maul [Community]" }
})
Squadron:new(star_courier, SEPARATIST_L_SQUAD, {
    name = "Count Dooku [Community]",
    front = "https://images.swarmada.wiki/images/count-dooku-sith-infiltrator-community.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/separatist/sith-infil/diffuse_ace.jpg",
    defense_tokens = { DEF_BRACE },
    cost = 21,
    aliases = { "Count Dooku - Sith Infiltrator [Legacy]", "Count Dooku - Sith Infiltrator [Community]", "Count Dooku [Community]" }
})
g9_rigger = {
    mesh = CUSTOM_ASSETS .. "squadrons/republic/g9_rigger/mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/republic/g9_rigger/diffuse.jpg",
    health = 7,
    move = 3,
    defense_tokens = {}
}
Squadron:new(g9_rigger, REPUBLIC_L_SQUAD, {
    name = "G9 Rigger-class Freighter [Community]",
    front = "https://images.swarmada.wiki/images/g9-rigger-class-freighter-community.webp",
    cost = 14,
    aliases = { "G9 Rigger-class Freighter [Legacy]", "G9 Rigger-class Freighter [Community]" }
})
Squadron:new(g9_rigger, REPUBLIC_L_SQUAD, {
    name = "Anakin Skywalker (Twilight) [Community]",
    front = "https://images.swarmada.wiki/images/anakin-skywalker-twilight-community.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/republic/g9_rigger/diffuse_ace.jpg",
    defense_tokens = { DEF_BRACE, DEF_EVADE },
    cost = 24,
    aliases = { "Anakin Skywalker - Twilight [Legacy]", "Anakin Skywalker - Twilight [Community]", "Anakin Skywalker (Twilight) [Community]" }
})
Squadron:new(g9_rigger, REPUBLIC_L_SQUAD, {
    name = "R2-D2 (Twilight) [Community]",
    front = "https://images.swarmada.wiki/images/r2-d2-twilight-community.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/republic/g9_rigger/diffuse_ace.jpg",
    defense_tokens = { DEF_BRACE },
    cost = 17,
    aliases = { "R2-D2 - Twilight [Legacy]", "R2-D2 - Twilight [Community]", "R2-D2 (Twilight) [Community]" }
})
hmp_gunship = {
    mesh = CUSTOM_ASSETS .. "squadrons/separatist/hmp/plain_mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/separatist/hmp/hmp_texture.jpg",
    health = 5,
    move = 3,
    defense_tokens = {}
}
Squadron:new(hmp_gunship, SEPARATIST_L_SQUAD, {
    name = "HMP Droid Gunship [Community]",
    front = "https://images.swarmada.wiki/images/hmp-droid-gunship-community.webp",
    cost = 13,
    aliases = { "HMP Droid Gunship [Legacy]", "HMP Droid Gunship [Community]" }
})
Squadron:new(hmp_gunship, SEPARATIST_L_SQUAD, {
    name = "DGS-047 [Community]",
    front = "https://images.swarmada.wiki/images/dgs-047-hmp-droid-gunship-community.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/separatist/hmp/hmp_ace_texture.jpg",
    defense_tokens = { DEF_BRACE, DEF_BRACE },
    cost = 18,
    aliases = { "DGS-047 - HMP Droid Gunship [Legacy]", "DGS-047 - HMP Droid Gunship [Community]", "DGS-047 [Community]" }
})
laat_i = {
    mesh = CUSTOM_ASSETS .. "squadrons/republic/laati/plain_mesh.obj",
    diffuse = CUSTOM_ASSETS .. "squadrons/republic/laati/laati_red_texture.jpg",
    health = 6,
    move = 3,
    defense_tokens = {}
}
Squadron:new(laat_i, REPUBLIC_L_SQUAD, {
    name = "LAAT/i Gunship [Community]",
    front = "https://images.swarmada.wiki/images/laat-i-gunship-community.webp",
    cost = 14,
    aliases = { "LAAT/i Gunship [Legacy]", "LAAT/i Gunship [Community]" }
})
Squadron:new(laat_i, REPUBLIC_L_SQUAD, {
    name = "Five-Seven [Community]",
    front = "https://images.swarmada.wiki/images/five-seven-laat-i-gunship-community.webp",
    diffuse = CUSTOM_ASSETS .. "squadrons/republic/laati/laati_ace_texture.jpg",
    defense_tokens = { DEF_BRACE, DEF_BRACE },
    cost = 21,
    aliases = { "Five-Seven - LAAT/i Gunship [Legacy]", "Five-Seven - LAAT/i Gunship [Community]", "Five-Seven [Community]" }
})
Squadron:new(defender, EMPIRE_L_SQUAD, {
    name = "Dark Squadron [Community]",
    front = "https://images.swarmada.wiki/images/dark-squadron-tie-defender-squadron-community.webp",
    --mesh = CUSTOM_ASSETS..".obj",
    diffuse = CUSTOM_ASSETS.."squadrons/empire/def/squad_diffuse.jpg",
    --defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 17,
    aliases = {"Dark Squadron [LegacyBeta]", "Dark Squadron [Legacy]", "Dark Squadron - TIE Defender Squadron [Legacy]", "Dark Squadron [Community]", "Dark Squadron - TIE Defender Squadron [Community]"}
})
Squadron:new(phantom, EMPIRE_L_SQUAD, {
    name = "Shadow Squadron [Community]",
    front = "https://images.swarmada.wiki/images/shadow-squadron-tie-phantom-squadron-community.webp",
    --mesh = CUSTOM_ASSETS..".obj",
    diffuse = CUSTOM_ASSETS.."squadrons/empire/pha/squad_diffuse.jpg",
    --defense_tokens = {DEF_BRACE,DEF_BRACE},
    cost = 15,
    aliases = {"Shadow Squadron [LegacyBeta]", "Shadow Squadron [Legacy]", "Shadow Squadron - TIE Phantom Squadron [Legacy]", "Shadow Squadron [Community]", "Shadow Squadron - TIE Phantom Squadron [Community]"}
})
Squadron:new(ewing, REBEL_L_SQUAD, {
    name = "Nightmare Squadron [Community]",
    front = "https://images.swarmada.wiki/images/nightmare-squadron-e-wing-squadron-community.webp",
    --mesh = CUSTOM_ASSETS..".obj",
    diffuse = CUSTOM_ASSETS.."squadrons/rebel/ewing/squad_diffuse.jpg",
    --defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 15,
    aliases = {"Nightmare Squadron [LegacyBeta]", "Nightmare Squadron [Legacy]", "Nightmare Squadron [LegacyBeta]", "Nightmare Squadron - E-wing Squadron [LegacyBeta]", "Nightmare Squadron - E-wing Squadron [Legacy]", "Nightmare Squadron [Community]", "Nightmare Squadron - E-wing Squadron [Community]"}
})
Squadron:new(z95, REBEL_L_SQUAD, {
    name = "Bandit Squadron [Community]",
    front = "https://images.swarmada.wiki/images/bandit-squadron-z-95-headhunter-squadron-community.webp",
    --mesh = CUSTOM_ASSETS..".obj",
    diffuse = CUSTOM_ASSETS.."squadrons/rebel/z95/squad_diffuse.jpg",
    --defense_tokens = {DEF_BRACE,DEF_SCATTER},
    cost = 9,
    aliases = {"Bandit Squadron [LegacyBeta]", "Bandit Squadron [Legacy]", "Bandit Squadron - Z-95 Headhunter Squadron [LegacyBeta]", "Bandit Squadron - Z-95 Headhunter Squadron [Legacy]", "Bandit Squadron [Community]", "Bandit Squadron - Z-95 Headhunter Squadron [Community]"}
})

-- Upgrades
Card:new(Commander,Rebel_L,{name="Mon Mothma [Community]", front="https://images.swarmada.wiki/images/mon-mothma-commander-errata-community.webp", cost=27, aliases = { "Mon Mothma [ARC]", "Mon Mothma [Community]" }})
Card:new(Commander,Rebel_L,{name="Leia Organa [Community]", front="https://images.swarmada.wiki/images/leia-organa-commander-errata-community.webp", cost=28, aliases = { "Leia Organa [ARC]", "Leia Organa [Community]" }})
Card:new(Commander,Rebel_L,{name="General Draven [Community]", front="https://images.swarmada.wiki/images/general-draven-commander-errata-community.webp", cost=22, aliases = { "General Draven [ARC]", "General Draven [Community]" }})
Card:new(Commander,Rebel_L,{name="Commander Sato [Community]", front="https://images.swarmada.wiki/images/commander-sato-commander-errata-community.webp", cost=25, aliases = { "Commander Sato [ARC]", "Commander Sato [Community]" }})
Card:new(Commander,Empire_L,{name="Emperor Palpatine [Community]", front="https://images.swarmada.wiki/images/emperor-palpatine-commander-errata-community.webp", cost=32, aliases = { "Emperor Palpatine [ARC]", "Emperor Palpatine [Community]" }})
Card:new(Commander,Empire_L,{name="Darth Vader [Community]", front="https://images.swarmada.wiki/images/darth-vader-commander-errata-community.webp", cost=28, aliases = { "Darth Vader [ARC]", "Darth Vader [Community]" }})
Card:new(Commander,Empire_L,{name="Admiral Screed [Community]", front="https://images.swarmada.wiki/images/admiral-screed-commander-errata-community.webp", cost=26, aliases = { "Admiral Screed [ARC]", "Admiral Screed [Community]" }})
Card:new(Commander,Empire_L,{name="Admiral Motti [Community]", front="https://images.swarmada.wiki/images/admiral-motti-commander-errata-community.webp", cost=20, aliases = { "Admiral Motti [ARC]", "Admiral Motti [Community]" }})
Card:new(Commander,Separatist_L,{name="Kraken [Community]", front="https://images.swarmada.wiki/images/kraken-commander-errata-community.webp", cost=24, aliases = { "Kraken [ARC]", "Kraken [Community]" }})
Card:new(Commander,Republic_L,{name="Admiral Tarkin [Community]", front="https://images.swarmada.wiki/images/admiral-tarkin-commander-errata-community.webp", cost=26, aliases = {"Admiral Tarkin [Community]"}})
Card:new(Commander,Republic_L,{name="Plo Koon [Community]", front="https://images.swarmada.wiki/images/plo-koon-commander-errata-community.webp", cost=24, aliases = {"Plo Koon [Community]"}})
Card:new(FleetSupport,{name="Bomber Command Center [Community]", front="https://images.swarmada.wiki/images/bomber-command-center-errata-community.webp", cost=8, aliases = {"Bomber Command Center [Community]"}})
Card:new(IonCannons,{name="Point Defense Ion Cannons [Community]", front="https://images.swarmada.wiki/images/point-defense-ion-cannons-errata-community.webp", cost=6, aliases = {"Point Defense Ion Cannons [Community]"}})
Card:new(OffensiveRetrofit,{name="Flag Bridge [Community]", front="https://images.swarmada.wiki/images/flag-bridge-errata-community.webp", cost=0, aliases = {"Flag Bridge [Community]"}})
Card:new(OffensiveRetrofit,Separatist_L,{name="Hyperwave Signal Boost [Community]", front="https://images.swarmada.wiki/images/hyperwave-signal-boost-errata-community.webp", cost=3, aliases = {"Hyperwave Signal Boost [Community]"}})
Card:new(OffensiveRetrofit,{name="Phylon Q7 Tractor Beams [Community]", front="https://images.swarmada.wiki/images/phylon-q7-tractor-beams-errata-community.webp", cost=6, aliases = {"Phylon Q7 Tractor Beams [Community]"}})
Card:new(Officer,Republic_L,{name="Barriss Offee [Community]", front="https://images.swarmada.wiki/images/barriss-offee-officer-errata-community.webp", cost=3, aliases = {"Barriss Offee [Community]"}})
Card:new(Officer,Republic_L,{name="Clone Commander Wolffe [Community]", front="https://images.swarmada.wiki/images/clone-commander-wolffe-officer-errata-community.webp", cost=4, aliases = {"Clone Cmdr. Wolffe [Community]", "Clone Commander Wolffe [Community]"}})
Card:new(Officer,{name="Damage Control Officer [Community]", front="https://images.swarmada.wiki/images/damage-control-officer-errata-community.webp", cost=4, aliases = {"Damage Control Officer [Community]"}})
Card:new(SupportTeam,{name="Nav Team [Community]", front="https://images.swarmada.wiki/images/nav-team-errata-community.webp", cost=4, aliases = {"Nav Team [Community]"}})
Card:new(Turbolaser,{name="Dual Turbolaser Turrets [Community]", front="https://images.swarmada.wiki/images/dual-turbolaser-turrets-errata-community.webp", cost=4, aliases = {"Dual Turbolaser Turrets [Community]"}})
Card:new(Turbolaser,{name="Slaved Turrets [Community]", front="https://images.swarmada.wiki/images/slaved-turrets-errata-community.webp", cost=6, aliases = {"Slaved Turrets [Community]"}})
Card:new(Commander,Separatist_L,{name="Daultay Dofine [Community]",  front = "https://images.swarmada.wiki/images/daultay-dofine-commander-community.webp", cost=25, aliases={"Daultay Dofine [Legacy]", "Daultay Dofine [Community]"}})
Card:new(Commander,Republic_L,{name="Ki-Adi-Mundi [Community]",  front = "https://images.swarmada.wiki/images/ki-adi-mundi-commander-errata-community.webp", cost=27, aliases={"Ki-Adi-Mundi [Legacy]", "Ki-Adi-Mundi [ARC]", "Ki-Adi-Mundi [Community]"}})
Card:new(Commander,Republic_L,{name="Admiral Coburn [Community]",  front = "https://images.swarmada.wiki/images/admiral-coburn-commander-community.webp", cost=25, aliases={"Admiral Coburn [LegacyBeta]", "Admiral Coburn [Legacy]", "Admiral Coburn [Community]"}})
Card:new(Commander,Separatist_L,{name="Poggle the Lesser [Community]",  front = "https://images.swarmada.wiki/images/poggle-the-lesser-commander-community.webp", cost=20, aliases={"Poggle the Lesser [LegacyBeta]", "Poggle the Lesser [Legacy]", "Poggle the Lesser [Community]"}})
Card:new(Title,Republic_L,{name="Arlionne [Community]",  front = "https://images.swarmada.wiki/images/arlionne-title-community.webp", cost=7, aliases={"Arlionne [LegacyBeta]", "Arlionne [LegacyBeta]", "Arlionne [Legacy]", "Arlionne [Community]"}})
Card:new(Title,Republic_L,{name="Stellar Rise [Community]",  front = "https://images.swarmada.wiki/images/stellar-rise-title-community.webp", cost=2, aliases={"Stellar Rise [LegacyBeta]", "Stellar Rise [LegacyBeta]", "Stellar Rise [Legacy]", "Stellar Rise [Community]"}})
Card:new(Title,Republic_L,{name="Surrogator [Community]",  front = "https://images.swarmada.wiki/images/surrogator-title-community.webp", cost=2, aliases={"Surrogator [LegacyBeta]", "Surrogator [LegacyBeta]", "Surrogator [Legacy]", "Surrogator [Community]"}})
Card:new(Title,Republic_L,{name="Thunder Wasp [Community]",  front = "https://images.swarmada.wiki/images/thunder-wasp-title-community.webp", cost=3, aliases={"Thunder Wasp [LegacyBeta]", "Thunder Wasp [LegacyBeta]", "Thunder Wasp [Legacy]", "Thunder Wasp [Community]"}})
Card:new(Title,Separatist_L,{name="Insatiable [Community]",  front = "https://images.swarmada.wiki/images/insatiable-title-community.webp", cost=3, aliases={"Insatiable [LegacyBeta]", "Insatiable [LegacyBeta]", "Insatiable [Legacy]", "Insatiable [Community]"}})
Card:new(Title,Separatist_L,{name="Petranaki [Community]",  front = "https://images.swarmada.wiki/images/petranaki-title-community.webp", cost=2, aliases={"Petranaki [LegacyBeta]", "Petranaki [LegacyBeta]", "Petranaki [Legacy]", "Petranaki [Community]"}})
Card:new(Title,Separatist_L,{name="Koklivex [Community]",  front = "https://images.swarmada.wiki/images/koklivex-title-community.webp", cost=3, aliases={"Koklivex [LegacyBeta]", "Koklivex [LegacyBeta]", "Koklivex [Legacy]", "Koklivex [Community]"}})
Card:new(Title,Separatist_L,{name="Visgura [Community]",  front = "https://images.swarmada.wiki/images/visgura-title-community.webp", cost=2, aliases={"Visgura [LegacyBeta]", "Visgura [LegacyBeta]", "Visgura [Legacy]", "Visgura [Community]"}})
Card:new(Title,Empire_L,{name="Intrepid [Community]",  front = "https://images.swarmada.wiki/images/intrepid-title-community.webp", cost=4, aliases={"Intrepid [LegacyBeta]", "Intrepid [LegacyBeta]", "Intrepid [Legacy]", "Intrepid [Community]"}})
Card:new(Title,Empire_L,{name="Battle Cruiser [Community]",  front = "https://images.swarmada.wiki/images/battle-cruiser-title-community.webp", cost=2, aliases={"Battle Cruiser [LegacyBeta]", "Battle Cruiser [LegacyBeta]", "Battle Cruiser [Legacy]", "Battle Cruiser [Community]"}})
Card:new(Title,Rebel_L,{name="Nautilian [Community]",  front = "https://images.swarmada.wiki/images/nautilian-title-community.webp", cost=4, aliases={"Nautilian [LegacyBeta]", "Nautilian [LegacyBeta]", "Nautilian [Legacy]", "Nautilian [Community]"}})
Card:new(Title,Rebel_L,{name="Rebel One [Community]",  front = "https://images.swarmada.wiki/images/rebel-one-title-community.webp", cost=6, aliases={"Rebel One [LegacyBeta]", "Rebel One [LegacyBeta]", "Rebel One [Legacy]", "Rebel One [Community]"}})

    -- Armada Legacy (Old) Upgrades
-- Card:new(Commander, Republic_L,{ name = "Admiral Coburn [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/admiral-coburn-commander-old-legacy.jpg", cost = 25, aliases = { "Admiral Coburn [OldLegacy]" } })
-- Card:new(Commander, Republic_L,{ name = "Yoda [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/yoda-commander-old-legacy.jpg", cost = 27, aliases = { "Yoda [OldLegacy]" } })
-- Card:new(Commander, Separatist_L,{ name = "Riff Tamson [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/riff-tamson-commander-old-legacy.jpg", cost = 32, aliases = { "Riff Tamson [OldLegacy]" } })
-- Card:new(Commander, Separatist_L,{ name = "Nute Gunray [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/nute-gunray-commander-old-legacy.jpg", cost = 20, aliases = { "Nute Gunray [OldLegacy]" } })
-- Card:new(Commander, Empire_L,{ name = "Gilad Pellaeon [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/gilad-pellaeon-commander-old-legacy.jpg", cost = 20, aliases = { "Gilad Pellaeon [OldLegacy]" } })
-- Card:new(Commander, Empire_L,{ name = "Admiral Rogriss [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/admiral-rogriss-commander-old-legacy.jpg", cost = 25, aliases = { "Admiral Rogriss [OldLegacy]" } })
-- Card:new(Commander, Rebel_L,{ name = "Admiral Nantz [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/admiral-nantz-commander-old-legacy.jpg", cost = 26, aliases = { "Admiral Nantz [OldLegacy]" } })
-- Card:new(Commander, Rebel_L,{ name = "Han Solo [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/commander/han-solo-commander-old-legacy.jpg", cost = 30, aliases = { "Han Solo [OldLegacy]" } })
-- Card:new(DefensiveRetrofit, Republic_L,{ name = "Cloaking Device [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/defensive-retro/cloaking-device-old-legacy.jpg", cost = 10, aliases = { "Cloaking Device [OldLegacy]" } })
-- Card:new(DefensiveRetrofit, Republic_L,{ name = "Flares [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/defensive-retro/flares-old-legacy.jpg", cost = 5, aliases = { "Flares [OldLegacy]" } })
-- Card:new(ExperimentalRetrofit, Empire_L,{ name = "Cloaking Field [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/experimental-retro/cloaking-field-old-legacy.jpg", cost = 5, aliases = { "Cloaking Field [OldLegacy]" } })
-- Card:new(ExperimentalRetrofit, Empire_L,{ name = "Grav Cone Projector [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/experimental-retro/grav-cone-projector-old-legacy.jpg", cost = 10, aliases = { "Grav Cone Projector [OldLegacy]" } })
-- Card:new(ExperimentalRetrofit, Empire_L,{ name = "Reversed Grav Well Projector [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/experimental-retro/reversed-grav-well-projector-old-legacy.jpg", cost = 2, aliases = { "Reversed Grav Well Projector [OldLegacy]" } })
-- Card:new(OffensiveRetrofit,{ name = "Advanced Guidance System [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/offensive-retro/advanced-guidance-system-old-legacy.jpg", cost = 4, aliases = { "Advanced Guidance System [OldLegacy]" } })
-- Card:new(OffensiveRetrofit,Separatist_L,{ name = "Drill Beak [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/offensive-retro/drill-beak-old-legacy.jpg", cost = 5, aliases = { "Drill Beak [OldLegacy]" } })
-- Card:new(OffensiveRetrofit,Separatist_L,{ name = "Enhanced Propulsion [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/offensive-retro/enhanced-propulsion-old-legacy.jpg", cost = 2, aliases = { "Enhanced Propulsion [OldLegacy]" } })
-- Card:new(OffensiveRetrofit,Separatist_L,{ name = "Reserve Bulk Hangar [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/offensive-retro/reserve-bulk-hangar-old-legacy.jpg", cost = 9, aliases = { "Reserve Bulk Hangar [OldLegacy]" } })
-- Card:new(OffensiveRetrofit,Separatist_L,{ name = "Tractor Tentacles [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/offensive-retro/tractor-tentacles-old-legacy.jpg", cost = 3, aliases = { "Tractor Tentacles [OldLegacy]" } })
-- Card:new(Officer, Republic_L,{ name = "Aayla Secura [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/aayla-secura-officer-old-legacy.jpg", cost = 5, aliases = { "Aayla Secura [OldLegacy]" } })
-- Card:new(Officer, Republic_L,{ name = "Admiral Yularen [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/admiral-yularen-officer-old-legacy.jpg", cost = 7, aliases = { "Admiral Yularen [OldLegacy]" } })
-- Card:new(Officer, Separatist_L,{ name = "K2-B4 [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/k2-b4-officer-old-legacy.jpg", cost = 6, aliases = { "K2-B4 [OldLegacy]" } })
-- Card:new(Officer, Separatist_L,{ name = "Poggle the Lesser [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/poggle-the-lesser-officer-old-legacy.jpg", cost = 6, aliases = { "Poggle the Lesser [OldLegacy]" } })
-- Card:new(Officer, Empire_L,{ name = "Prince Admiral Krennel [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/prince-admiral-krennel-officer-old-legacy.jpg", cost = 6, aliases = { "Prince Admiral Krennel [OldLegacy]" } })
-- Card:new(Officer, Empire_L,{ name = "Joruus C'baoth [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/joruus-cbaoth-officer-old-legacy.jpg", cost = 8, aliases = { "Joruus C'baoth [OldLegacy]" } })
-- Card:new(Officer, Rebel_L,{ name = "Captain Onoma [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/captain-onoma-officer-old-legacy.jpg", cost = 4, aliases = { "Captain Onoma [OldLegacy]" } })
-- Card:new(Officer, Rebel_L,{ name = "Borsk Fey'lya [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/officer/borsk-feylya-officer-old-legacy.jpg", cost = 7, aliases = { "Borsk Fey'lya [OldLegacy]" } })
-- Card:new(Ordnance,{ name = "Long Range Concussion Missiles [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/ordnance/long-range-concussion-missiles-old-legacy.jpg", cost = 4, aliases = { "Long Range Concussion Missiles [OldLegacy]" } })
-- Card:new(Ordnance,{ name = "Tracking Torpedoes [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/ordnance/tracking-torpedoes-old-legacy.jpg", cost = 6, aliases = { "Tracking Torpedoes [OldLegacy]" } })
-- Card:new(SuperWeapon, Separatist_L,{ name = "Interception Protocols [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/super-weapon/interception-protocols-old-legacy.jpg", cost = 5, aliases = { "Interception Protocols [OldLegacy]" } })
-- Card:new(SuperWeapon, Separatist_L,{ name = "Rogue Protocols [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/super-weapon/rogue-protocols-old-legacy.jpg", cost = 10, aliases = { "Rogue Protocols [OldLegacy]" } })
-- Card:new(SuperWeapon, Separatist_L,{ name = "Targeting Protocols [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/super-weapon/targeting-protocols-old-legacy.jpg", cost = 7, aliases = { "Targeting Protocols [OldLegacy]" } })
-- Card:new(SupportTeam, Republic_L,{ name = "Clone Engineers [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/support-team/clone-engineers-old-legacy.jpg", cost = 3, aliases = { "Clone Engineers [OldLegacy]" } })
-- Card:new(SupportTeam, Rebel_L,{ name = "Mon Calamari Shield Techs [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/support-team/mon-calamari-shield-techs-old-legacy.jpg", cost = 5, aliases = { "Mon Calamari Shield Techs [OldLegacy]" } })
-- Card:new(SupportTeam,{ name = "Repair Team [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/support/repair-team-old-legacy.jpg", cost = 2, aliases = { "Repair Team [OldLegacy]" } })
-- Card:new(Title, Republic_L,{ name = "Carrion Spike [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/carrion-spike-title-old-legacy.jpg", cost = 6, aliases = { "Carrion Spike [OldLegacy]" } })
-- Card:new(Title, Republic_L,{ name = "Stellar Rise [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/stellar-rise-title-old-legacy.jpg", cost = 3, aliases = { "Stellar Rise [OldLegacy]" } })
-- Card:new(Title, Republic_L,{ name = "Surrogator [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/surrogator-title-old-legacy.jpg", cost = 5, aliases = { "Surrogator [OldLegacy]" } })
-- Card:new(Title, Separatist_L,{ name = "Neimoidian Grasp [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/neimoidian-grasp-title-old-legacy.jpg", cost = 2, aliases = { "Neimoidian Grasp [OldLegacy]" } })
-- Card:new(Title, Separatist_L,{ name = "Grappler [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/grappler-title-old-legacy.jpg", cost = 3, aliases = { "Grappler [OldLegacy]" } })
-- Card:new(Title, Separatist_L,{ name = "Procurer [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/procurer-title-old-legacy.jpg", cost = 5, aliases = { "Procurer [OldLegacy]" } })
-- Card:new(Title, Separatist_L,{ name = "Profusion [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/profusion-title-old-legacy.jpg", cost = 4, aliases = { "Profusion [OldLegacy]" } })
-- Card:new(Title, Separatist_L,{ name = "Vuuntun Palaa [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/vuuntun-palaa-title-old-legacy.jpg", cost = 7, aliases = { "Vuuntun Palaa [OldLegacy]" } })
-- Card:new(Title, Empire_L,{ name = "Abrogator [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/abrogator-title-old-legacy.jpg", cost = 5, aliases = { "Abrogator [OldLegacy]" } })
-- Card:new(Title, Empire_L,{ name = "Binder [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/binder-title-old-legacy.jpg", cost = 5, aliases = { "Binder [OldLegacy]" } })
-- Card:new(Title, Empire_L,{ name = "Eternal Wrath [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/eternal-wrath-title-old-legacy.jpg", cost = 6, aliases = { "Eternal Wrath [OldLegacy]" } })
-- Card:new(Title, Empire_L,{ name = "Isolator [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/isolator-title-old-legacy.jpg", cost = 6, aliases = { "Isolator [OldLegacy]" } })
-- Card:new(Title, Empire_L,{ name = "Katana Fleet Dreadnaught [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/katana-fleet-dreadnaught-old-legacy.jpg", cost = 2, aliases = { "Katana Fleet Dreadnaught [OldLegacy]" } })
-- Card:new(Title, Empire_L,{ name = "Vendetta [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/vendetta-title-old-legacy.jpg", cost = 6, aliases = { "Vendetta [OldLegacy]" } })
-- Card:new(Title, Rebel_L,{ name = "Allegiant [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/allegiant-title-old-legacy.jpg", cost = 5, aliases = { "Allegiant [OldLegacy]" } })
-- Card:new(Title, Rebel_L,{ name = "Liberty Star [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/liberty-star-title-old-legacy.jpg", cost = 6, aliases = { "Liberty Star [OldLegacy]" } })
-- Card:new(Title, Rebel_L,{ name = "Mon Remonda [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/mon-remonda-title-old-legacy.jpg", cost = 7, aliases = { "Mon Remonda [OldLegacy]" } })
-- Card:new(Title, Rebel_L,{ name = "Remember Alderaan [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/remember-alderaan-title-old-legacy.jpg", cost = 3, aliases = { "Remember Alderaan [OldLegacy]" } })
-- Card:new(Title, Rebel_L,{ name = "Tyrant's Bane [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/title/tyrants-bane-title-old-legacy.jpg", cost = 8, aliases = { "Tyrant's Bane [OldLegacy]" } })
-- Card:new(Turbolaser,{ name = "Light Turbolaser Cannons [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/turbolaser/light-turbolaser-cannons-old-legacy.jpg", cost = 6, aliases = { "Light Turbolaser Cannons [OldLegacy]" } })
-- Card:new(Turbolaser,{ name = "XV9 Turbolasers [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/turbolaser/xv9-turbolasers-old-legacy.jpg", cost = 5, aliases = { "XV9 Turbolasers [OldLegacy]" } })
-- Card:new(WeaponsTeamAndOffensiveRetrofit, Separatist_L,{ name = "Asajj Ventress [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/weapons-team-offensive-retro/asajj-ventress-boarding-team-old-legacy.jpg", cost = 7, aliases = { "Asajj Ventress [OldLegacy]" } })
-- Card:new(WeaponsTeamAndOffensiveRetrofit, Separatist_L,{ name = "BX Commando Droids [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/weapons-team-offensive-retro/bx-commando-droids-boarding-team-old-legacy.jpg", cost = 2, aliases = { "BX Commando Droids [OldLegacy]" } })
-- Card:new(WeaponsTeam,{ name = "Targeting Team [OldLegacy]", front = CUSTOM_ASSETS .. "cards/.oldlegacy/upgrades/weapons-team/targeting-team-old-legacy.jpg", cost = 5, aliases = { "Targeting Team [OldLegacy]" } })


----#include defs/cards/weapons_team

----#include defs/cards/objectives
Objective = {
    type="Objective",
    back = "https://i.imgur.com/6mOLyyo.jpeg"
}

Assault = { category = "Assault" }
Card:new(Assault, Objective, {name="Advanced Gunnery", front=CUSTOM_ASSETS.."cards/.updated/objective/advanced-gunnery.jpg"})
Card:new(Assault, Objective, {name="Blockade Run", front=CUSTOM_ASSETS.."cards/.updated/objective/blockade-run.jpg", victory=20})
Card:new(Assault, Objective, {name="Close-Range Intel Scan", front=CUSTOM_ASSETS.."cards/.updated/objective/close-range-intel-scan.jpg", victory=10})
Card:new(Assault, Objective, {name="Ion Storm", front=CUSTOM_ASSETS.."cards/.updated/objective/ion-storm.jpg", victory=15})
Card:new(Assault, Objective, {name="Marked for Destruction", front=CUSTOM_ASSETS.."cards/.updated/objective/marked-for-destruction.jpg", victory=15})
Card:new(Assault, Objective, {name="Most Wanted", front=CUSTOM_ASSETS.."cards/.amg2025/most-wanted.jpg"})
Card:new(Assault, Objective, {name="Opening Salvo", front=CUSTOM_ASSETS.."cards/.updated/objective/opening-salvo.jpg"})
Card:new(Assault, Objective, {name="Precision Strike", front=CUSTOM_ASSETS.."cards/.updated/objective/precision-strike.jpg", victory=15})
Card:new(Assault, Objective, {name="Rift Assault", front=CUSTOM_ASSETS.."cards/.updated/objective/rift-assault.jpg", victory=10})
Card:new(Assault, Objective, {name="Station Assault", front=CUSTOM_ASSETS.."cards/.updated/objective/station-assault.jpg", victory=40})
Card:new(Assault, Objective, {name="[Ship Card] Unarmed Station", front=CUSTOM_ASSETS.."cards/.updated/objective/unarmed-station.jpeg"})
Card:new(Assault, Objective, {name="Surprise Attack", front=CUSTOM_ASSETS.."cards/.updated/objective/surprise-attack.jpg"})
Card:new(Assault, Objective, {name="Targeting Beacons", front=CUSTOM_ASSETS.."cards/.updated/objective/targeting-beacons.jpg"})

Defense = { category = "Defense" }
Card:new(Defense, Objective, {name="Abandoned Mining Facility", front=CUSTOM_ASSETS.."cards/.updated/objective/abandoned-mining-facility.jpg", victory=10})
Card:new(Defense, Objective, {name="Asteroid Tactics", front=CUSTOM_ASSETS.."cards/.updated/objective/asteroid-tactics.jpg"})
Card:new(Defense, Objective, {name="Capture the VIP", front=CUSTOM_ASSETS.."cards/.updated/objective/capture-the-vip.jpg", victory=50})
Card:new(Defense, Objective, {name="Contested Outpost", front=CUSTOM_ASSETS.."cards/.updated/objective/contested-outpost.jpg", victory=20})
Card:new(Defense, Objective, {name="Fighter Ambush", front=CUSTOM_ASSETS.."cards/.updated/objective/fighter-ambush.jpg", victory=15})
Card:new(Defense, Objective, {name="Fire Lanes", front=CUSTOM_ASSETS.."cards/.updated/objective/fire-lanes.jpg", victory=15})
Card:new(Defense, Objective, {name="Fleet Ambush", front=CUSTOM_ASSETS.."cards/.updated/objective/fleet-ambush.jpg"})
Card:new(Defense, Objective, {name="Fleet in Being", front=CUSTOM_ASSETS.."cards/.updated/objective/fleet-in-being.jpg", victory=15})
Card:new(Defense, Objective, {name="Hyperspace Assault", front=CUSTOM_ASSETS.."cards/.updated/objective/hyperspace-assault.jpg"})
Card:new(Defense, Objective, {name="Jamming Barrier", front=CUSTOM_ASSETS.."cards/.amg2025/jamming-barrier.jpg"})
Card:new(Defense, Objective, {name="Planetary Ion Cannon", front=CUSTOM_ASSETS.."cards/.updated/objective/planetary-ion-cannon.jpg"})
Card:new(Defense, Objective, {name="Rift Ambush", front=CUSTOM_ASSETS.."cards/.updated/objective/rift-ambush.jpg"})

Navigation = { category = "Navigation" }
Card:new(Navigation, Objective, {name="Dangerous Territory", front=CUSTOM_ASSETS.."cards/.updated/objective/dangerous-territory.jpg", victory=15})
Card:new(Navigation, Objective, {name="Doomed Station", front=CUSTOM_ASSETS.."cards/.updated/objective/doomed-station.jpg", victory=20})
Card:new(Navigation, Objective, {name="Hyperspace Migration", front=CUSTOM_ASSETS.."cards/.amg2025/hyperspace-migration.jpg", victory=20})
Card:new(Navigation, Objective, {name="Infested Fields", front=CUSTOM_ASSETS.."cards/.updated/objective/infested-fields.jpg", victory=15})
Card:new(Navigation, Objective, {name="Intel Sweep", front=CUSTOM_ASSETS.."cards/.updated/objective/intel-sweep.jpg"})
Card:new(Navigation, Objective, {name="Minefields", front=CUSTOM_ASSETS.."cards/.updated/objective/minefields.jpg"})
Card:new(Navigation, Objective, {name="Navigational Hazards", front=CUSTOM_ASSETS.."cards/.updated/objective/navigational-hazards.jpg", victory=15})
Card:new(Navigation, Objective, {name="Salvage Run", front=CUSTOM_ASSETS.."cards/.updated/objective/salvage-run.jpg", victory=20})
Card:new(Navigation, Objective, {name="Sensor Net", front=CUSTOM_ASSETS.."cards/.updated/objective/sensor-net.jpg", victory=15})
Card:new(Navigation, Objective, {name="Solar Corona", front=CUSTOM_ASSETS.."cards/.updated/objective/solar-corona.jpg"})
Card:new(Navigation, Objective, {name="Superior Positions", front=CUSTOM_ASSETS.."cards/.updated/objective/superior-positions.jpg", victory=15})
Card:new(Navigation, Objective, {name="Volatile Deposits", front=CUSTOM_ASSETS.."cards/.updated/objective/volatile-deposits.jpg", victory=15})



Special = { category = "Special" }
Card:new(Special, Objective, {name="Base Defense: Armed Station", front=CUSTOM_ASSETS.."cards/.updated/objective/armed-station.jpeg"})
Card:new(Special, Objective, {name="[Ship Card] Armed Station", front="https://i.imgur.com/8bxI1du.jpeg"}) 
Card:new(Special, Objective, {name="Base Defense: Fighter Wing", front="https://i.imgur.com/HSGDnta.png"})
Card:new(Special, Objective, {name="Base Defense: Ion Cannon", front="https://i.imgur.com/qpZfp8c.png"})
Card:new(Special, Objective, {name="Hyperlane Raid", front=CUSTOM_ASSETS.."cards/.amg2025/hyperlane-raid.jpg", victory=15})
Card:new(Special, Objective, {name="Show of Force", front="https://i.imgur.com/GJvRA00.png", victory=20})
--Corellian Conflict
Card:new(Special, Objective, {name="Asteroids", front="https://i.imgur.com/u27Su4O.png"})
Card:new(Special, Objective, {name="Independent Station", front="https://i.imgur.com/I08mCTY.png"})
Card:new(Special, Objective, {name="Nebula Outskirts", front=CUSTOM_ASSETS.."cards/.amg2025/nebula-outskirts.jpg"})
--Rebellion in the Rim
Card:new(Special, Objective, {name="Double Agent", front="https://i.imgur.com/gsxsug1.png", victory=20})
Card:new(Special, Objective, {name="Hired Scum", front="https://i.imgur.com/uSeL1Iv.png"})
Card:new(Special, Objective, {name="Holonet Override", front="https://i.imgur.com/2DnZ1Ha.png", victory=10})
Card:new(Special, Objective, {name="Pilot Defection", front="https://i.imgur.com/p4tl1sP.png", victory=25})
Card:new(Special, Objective, {name="Prototype Recovery", front="https://i.imgur.com/QIaiFWk.png", victory=30})
Card:new(Special, Objective, {name="Recruit Allies", front="https://i.imgur.com/9PqROM7.png"})
Card:new(Special, Objective, {name="Steal Supplies", front="https://i.imgur.com/ytyYixO.png", victory=15})
Card:new(Special, Objective, {name="Volatile Cargo", front="https://i.imgur.com/N0MR24N.png", victory=15})

Card:new(Special, Objective, {name="Low Fuel", front="https://i.imgur.com/L5Vpk1x.jpeg"})
Card:new(Special, Objective, {name="Low Morale", front="https://i.imgur.com/pVL0ttA.jpeg"})
Card:new(Special, Objective, {name="Low Supplies", front="https://i.imgur.com/TdrrOqs.jpeg"})

--Fighter Group Skirmish
Card:new(Special, Objective, {name="Skirmish: Chance Encounter", front= CUSTOM_ASSETS.."misc/fighter_group/Chance_Encounter.jpg"})
Card:new(Special, Objective, {name="Skirmish: Distress Call", front= CUSTOM_ASSETS.."misc/fighter_group/Distress_Call.jpg", victory=15})
Card:new(Special, Objective, {name="Skirmish: Prosepctor's Gambit", front= CUSTOM_ASSETS.."misc/fighter_group/Prospectors_Gambit.jpg", victory=5})
Card:new(Special, Objective, {name="Skirmish: Supply Convoy", front= CUSTOM_ASSETS.."misc/fighter_group/Supply_Convoy.jpg", victory=5})
Card:new(Special, Objective, {name="[Ship Card] Skirmish: Disabled Vessel", front= CUSTOM_ASSETS.."misc/fighter_group/Disabled_Vessel.jpg", aliases = { "Skirmish: Disabled Vessel" }})
Card:new(SuperWeapon, Republic_L,{ name = "Brother in Arms", front = CUSTOM_ASSETS .. "misc/fighter_group/Brother_In_Arms.jpg", cost = 5, aliases = { "Brother in Arms - Leader" } })
Card:new(SuperWeapon, Republic_L,{ name = "Jedi Master", front = CUSTOM_ASSETS .. "misc/fighter_group/Jedi_Master.jpg", cost = 4, aliases = { "Jedi Master - Leader" } })
Card:new(SuperWeapon, Separatist_L,{ name = "Buzz Droids", front = CUSTOM_ASSETS .. "misc/fighter_group/Buzz_Droids.jpg", cost = 4, aliases = { "Buzz Droids - Leader" } })
Card:new(SuperWeapon, Separatist_L,{ name = "Linked Neural Network", front = CUSTOM_ASSETS .. "misc/fighter_group/Linked_Neural_Network.jpg", cost = 7, aliases = { "Linked Neural Network - Leader" } })
Card:new(SuperWeapon, Empire_L,{ name = "Callous Tactician", front = CUSTOM_ASSETS .. "misc/fighter_group/Callous_Tactician.jpg", cost = 4, aliases = { "Callous Tactician - Leader" } })
Card:new(SuperWeapon, Empire_L,{ name = "Weapons System Expert", front = CUSTOM_ASSETS .. "misc/fighter_group/Weapons_System_Expert.jpg", cost = 6, aliases = { "Weapons System Expert - Leader" } })
Card:new(SuperWeapon, Rebel_L,{ name = "Inspiring Leader", front = CUSTOM_ASSETS .. "misc/fighter_group/Inspiring_Leader.jpg", cost = 5, aliases = { "Inspiring Leader - Leader" } })
Card:new(SuperWeapon, Rebel_L,{ name = "Skilled Bombardier", front = CUSTOM_ASSETS .. "misc/fighter_group/Skilled_Bombardier.jpg", cost = 4, aliases = { "Skilled Bombardier - Leader" } })

-- Community Objectives
Card:new(Assault, Objective, {name="Advanced Gunnery [Community]", front="https://images.swarmada.wiki/images/advanced-gunnery-errata-community.webp", aliases = {"Advanced Gunnery [Community]"}})
Card:new(Assault, Objective, {name="Marked for Destruction [Community]", front="https://images.swarmada.wiki/images/marked-for-destruction-errata-community.webp", victory=20, aliases = {"Marked for Destruction [Community]"}})
Card:new(Assault, Objective, {name="Most Wanted [Community]", front="https://images.swarmada.wiki/images/most-wanted-errata-community.webp", aliases = {"Most Wanted [Community]"}})
Card:new(Assault, Objective, {name="Opening Salvo [Community]", front="https://images.swarmada.wiki/images/opening-salvo-errata-community.webp", victory=20, aliases = {"Opening Salvo [Community]"}})
Card:new(Assault, Objective, {name="Targeting Beacons [Community]", front="https://images.swarmada.wiki/images/targeting-beacons-errata-community.webp", aliases = {"Targeting Beacons [Community]"}})
Card:new(Defense, Objective, {name="Fire Lanes [Community]", front="https://images.swarmada.wiki/images/fire-lanes-errata-community.webp", victory=10, aliases = {"Fire Lanes [Community]"}})
Card:new(Defense, Objective, {name="Jamming Barrier [Community]", front="https://images.swarmada.wiki/images/jamming-barrier-errata-community.webp", victory=15, aliases = {"Jamming Barrier [Community]"}})
Card:new(Navigation, Objective, {name="Dangerous Territory [Community]", front="https://images.swarmada.wiki/images/dangerous-territory-errata-community.webp", victory=15, aliases = {"Dangerous Territory [Community]"}})
Card:new(Navigation, Objective, {name="Hyperspace Migration [Community]", front="https://images.swarmada.wiki/images/hyperspace-migration-errata-community.webp", victory=20, aliases = {"Hyperspace Migration [Community]"}})
Card:new(Navigation, Objective, {name="Intel Sweep [Community]", front="https://images.swarmada.wiki/images/intel-sweep-errata-community.webp", aliases = {"Intel Sweep [Community]"}})
Card:new(Navigation, Objective, {name="Navigational Hazards [Community]", front="https://images.swarmada.wiki/images/navigational-hazards-errata-community.webp", victory=15, aliases = {"Navigational Hazards [Community]"}})


----#include defs/cards/objectives
    setRulerMeshes()
    findObjective(true)
    -- drawListSpawnerButtons()
end
function setRulerMeshes()
    for _,ship in ipairs(getAllObjects()) do
        if ship.tag == 'Figurine' then
            for key,ship_def in pairs(SHIPS) do
                --printToAll("Checking Ship Def: "..key,{0,1,1})
                if ship_def.mesh == ship.getCustomObject().mesh then
                    ship.setVar("rulerMesh",ship_def.ruler)
                    --printToAll("set ruler for: "..ship_def.ruler,{0,1,1})
                end
            end
        end
    end
end
-- function drawListSpawnerButtons()
--     for _,listSpawner in ipairs(getAllObjects()) do
--         if listSpawner.getName()=="List Spawner" then
--             Action_CloseListSpawner(listSpawner)
--         end
--     end
-- end
-- function Action_CloseListSpawner(listSpawner)
--     listSpawner.clearButtons()
--     listSpawner.clearInputs()
--     listSpawner.createButton({label = ">", click_function = 'Action_OpenListSpawner', rotation = {0, 0, 0},
--         position = {0.4, 0.4, -5.9}, width = 400, height = 400, font_size = 300, function_owner = self, color={0,1,0}, font_color={0,0,0}})
--
-- end
-- function Action_OpenListSpawner(listSpawner)
--     listSpawner.clearButtons()
--     listSpawner.clearInputs()
--     listSpawner.createButton({label = "<", click_function = 'Action_CloseListSpawner', rotation = {0, 0, 0},
--         position = {-0.4, 0.2, -5.9}, width = 400, height = 400, font_size = 300, function_owner = self, color={1,0,0}, font_color={0,0,0}})
--     listSpawner.createInput({label = "paste list here", input_function = 'Input_UpdateList', rotation = {0, 0, 0},
--         position = {3.2, 0.2, 0}, width = 3000, height = 6000, font_size = 85, function_owner = self, font_color={0,0,0}})
--     listSpawner.createButton({label = "V V V     Spawn!     V V V", click_function = 'Action_SpawnListSpawner', rotation = {0, -90, 0},
--         position = {7, 0.2, 0}, width = 6000, height = 500, font_size = 400, function_owner = self, color={0,1,0}, font_color={0,0,0}})
--     listSpawner.createButton()
-- end
function Input_UpdateList(obj, color, input, stillEditing)
    obj.setVar("list",input)
end
function replace(input, pattern, replace)
    local output = string.gsub(input, pattern, replace)
    -- if output~=input then
    --     printToAll("Applied: '"..pattern.."'. '"..input.."' -> '"..output.."'")
    -- end
    return output
end
A_COLORS = {{1,0,0},
            {1,0.65,0},
            {1,1,0},
            {0.78,0.08,0.52},
            {0.55,0,0},
            {0.94,0.9,0.55},
            {0.87,0.63,0.87},
            {1,0.63,0.87},
            {1,0,1},
            {0.5,0.5,0}}
B_COLORS = {{0.1,0.1,0.44},
            {0.5,1,0},
            {0,0.75,1},
            {0.86,0.86,0.86},
            {0.18,0.55,0.34},
            {0,0,1},
            {0,0.98,0.6},
            {0,1,1},
            {0.48,0.41,0.93},
            {0.18,0.31,0.31}}
function inFleetSpawnArea(listSpawner, obj)
    ll = {1.2,0,-5}
    ur = {109,0,14}
    if math.abs(listSpawner.getPosition()[3])>40 then
        ur = {87, 0, 14}
    end
    return vector.between(listSpawner.positionToLocal(obj.getPosition()), ll, ur)
end
function clearSpawnArea(listSpawner)
    for _,item in ipairs(getAllObjects()) do
        if inFleetSpawnArea(listSpawner,item) and not isDatacard(item) and item.tag~="Scripting" and not string.match(item.getName(),"List Spawner") then
            item.destruct()
        end
    end
end
function isDatacard(object)
    custom = object.getCustomObject()
    return custom ~= nil and (custom.mesh == "https://raw.githubusercontent.com/spacenavy90/ArmadaNexus-TTS/refs/heads/master/SW_armada/assets/misc/datacard.obj" or custom.mesh == ASSETS_ROOT.."misc/datacard.obj" or custom.mesh == "https://pastebin.com/raw/SfxVnnbz")
end
function Action_SpawnListSpawner(player, _, idValue) --listSpawner
    print(player.color)
    listSpawner = findObjectByName("List Spawner ("..player.color..")")
    clearSpawnArea(listSpawner)
    -- local count = 0
    -- for k,v in pairs(SHIPS) do
    --     count = count+1
    -- end
    local list = listSpawner.getVar("list")
    -- print(#list)
    if list==nil or #list==0 then
        printToAll("Paste in fleet to spawn",{1,1,0})
        return
    end
    lines = list:split("\n")
    -- print(#lines)
    -- x = 6
    -- i_y = 0
    -- max_i_y = 3
    -- y_offset = 3.5
    -- x_offset = 2.5

    fleet = {
        objectives = {},
        ships = {},
        squads = {}
    }

    last_ship = nil
    first_line = true
    line_objs = {}
    for _,line in ipairs(lines) do
        if first_line then
            first_line = false
        elseif not line:starts "=" then
            -- print("Parsing line: '"..line.."'")
            orig = line
            line = string.strip(line)
            count = string.match(line, "^•%s+(%d+)%s+x%s+")
            if count==nil then
                count = string.match(line, "^(%d+)%s+")
            end
            -- if count~=nil then
            --     print("Found count: "..tostring(count))
            -- end
            line = replace(line, "^Author:.*","")
            line = replace(line, "^Faction:.*","")
            line = replace(line, "^Commander:.*","")
            line = replace(line, "^Points:.*","")
            line = replace(line, "^Squadrons:.*","")
            line = replace(line, " Objective:",":") -- Shorten "Assault Objective: " to "Assault:"
            line = replace(line, "Assault: ","") -- Remove objective types
            line = replace(line, "Defense: ","") -- Remove objective types
            line = replace(line, "Navigation: ","") -- Remove objective types
            line = replace(line, "%s%+%s%d+%:%s%d+","") -- handle Starhawk-class Mk.II (150 + 84: 234)
            line = replace(line, "[%s ]+%(com%)","") -- remove " (com)" indicator
            line = replace(line, "[%s ]+%(off%)","") -- remove " (off)" indicator
            line = replace(line, "•%s+%d+%s+x%s+","") -- remove "• 2 x " for squadrons
            line = replace(line,"^%d+[%s ]+","") -- remove "2 " for squadrons
            line = replace(line, "^[•%-·][%s ]+","") -- remove all bullets NOTE: THAT IS NOT A NORMAL SPACE!
            -- line = replace(line,"^%-%s+","") -- replace by above
            line = replace(line,"[%s ]+%([%s ]*(%d+)[%s ]+points%)$"," (%1)") -- Shorten " ( 5 points)" -> " (5)"
            line = replace(line,"%[[%s ]+flagship[%s ]+%][%s ]+","") -- remove "[ flagship ]" indicato"
            line = replace(line,"%(%s*(%d+)%s*%)$","(%1)") -- shorten "( 5 )" to "(5)"
            line = string.strip(line) -- remove leading/training spaces
            line = replace(line," +"," ") -- remove all multiple spaces
            line_nocost = string.gsub(line,"[%s ]+%([%s ]*%d+[%s ]*%)$","") -- create version without trailing cost" (5)"
            cost = string.match(line,"[%s ]+%([%s ]*(%d+)[%s ]*%)$")

            if line ~="" then
                def = CARDS[string.lower(line)] or SHIPS[string.lower(line)] or CARDS[string.lower(line_nocost)] or SHIPS[string.lower(line_nocost)]
                if def==nil then
                    def = findDefinitionByName(SHIPS, line, true)
                end
                if def~=nil then
                    if def.type == "Objective" then --IS OBJECTIVE
                        table.insert(fleet.objectives, {def=obj.def})
                    elseif def.maneuver~=nil then --IS SHIP
                        last_ship = {def=def, upgrades = {}}
                        table.insert(fleet.ships, last_ship)
                    elseif def.move~=nil then
                        table.insert(fleet.squads, {def=def, count=tonumber(count)})
                    else --MUST BE UPGRADE????
                        if last_ship==nil then
                            printToAll("Cannot spawn upgrade: "..def.name.." since no ship found?",{1,0,0})
                        else
                            table.insert(last_ship.upgrades, def)
                        end
                    end
                else
                    -- printToAll("No definition found for: '"..line.."'",{1,0,0})
                end
            end
        end
    end

    layout(nil, fleet, listSpawner.getPosition(), listSpawner.getRotation())
end
function createSpawningStructure(lineobjs)
    if lineobjs==nil then return nil end
    fleet = {
        objectives = {},
        ships = {},
        squads = {}
    }
    last_ship = nil
    for _,obj in ipairs(lineobjs) do
        -- if line ~="" then
            -- def = CARDS[string.lower(line)] or SHIPS[string.lower(line)] or CARDS[string.lower(line_nocost)] or SHIPS[string.lower(line_nocost)]
            -- if def==nil then
                -- def = findDefinitionByName(SHIPS, line, true)
            -- end
        if obj.def~=nil then
            if obj.def.type == "Objective" then --IS OBJECTIVE
                table.insert(fleet.objectives, {def=obj.def, card=obj.card})
            elseif obj.def.maneuver~=nil then --IS SHIP
                last_ship = {def=obj.def, upgrades = {}, upgradeCost=0, card=obj.card}
                table.insert(fleet.ships, last_ship)
            elseif obj.def.move~=nil then
                table.insert(fleet.squads, {def=obj.def, count=tonumber(obj.count) or 1, card=obj.card})
            else --MUST BE UPGRADE????
                if last_ship==nil then
                    printToAll("Cannot spawn upgrade: "..obj.def.name.." since no ship found?",{1,0,0})
                else
                    last_ship.upgradeCost = last_ship.upgradeCost+obj.def.cost
                    table.insert(last_ship.upgrades, obj.def)
                end
            end
        else
            -- printToAll("No definition found for: '"..obj.original.."'",{1,0,0})
        end
        -- end
    end
    return fleet
end
-- lines {original="",parse="",cost="", def="",count=nil}
function findDefinitionByName(DEFS, name, fuzzy)
    def = DEFS[string.lower(name)]
    if fuzzy == true then
        printToAll("I can't find: '"..name.."'. Performing deep search...",{1,0,0})
        bestKey = fuzzyStringSearch(name)
        printToAll("The best I can find is: '"..tostring(bestKey).."'")
        def = SHIPS[bestKey]
        if def == nil then
            def = CARDS[bestKey]
        end
    end
    return def
end
function tablelength(T)
  local count = 0
  for _ in pairs(T) do count = count + 1 end
  return count
end
function fuzzyStringSearch(s)
    s = string.lower(s)
    -- print("#NGRAMS"..tablelength(NGRAMS))
    matches = {}
    n = #s
    s = " "..s.." "
    -- print("Searching: '"..s.."'")
    for i = 1,n do
        sub = string.sub(s,i,i+2)
        -- print("Looking for: '"..sub.."'")
        if NGRAMS[sub]~=nil then
            -- print("Potential "..#(NGRAMS[sub]).." matches for: "..sub)
            for _,match in ipairs(NGRAMS[sub]) do
                -- if match=="tie fighter squadron (8)" or match=="hyena-class droid bomber squadron (11)" then
                --     print(sub.." "..match)
                -- end
                if matches[match]==nil then
                    matches[match] = 1
                else
                    matches[match] = matches[match]+1
                end
            end
        end
    end
    bestCount = 0
    best = nil
    for k,v in pairs(matches) do
        if v>bestCount then
            -- print(k.." "..v.." NGRAM matches")
            bestCount=v
            best = k
        end
    end
    return best
end
--{
--    objectives={def,def,def}
--    ships={{def, upgrades:{def, def, def, def, def},{def, upgrades:{def, def, def, def, def}}
--    squads={{def:def, count:1}}
--}
function donothing() end
function layout(player, fleet, pos, rot, base_x, spawn)
    if base_x==nil then
        base_x=0
    end
    if spawn==nil then
        spawn=true
    end
    local x = base_x --9
    local i_y = 0
    local MAX_I_Y = 3
    local Y_OFFSET = 3.5
    local X_OFFSET = 3
    local OBJ_X_GAP = 4.5
    local SHIP_PRE_X_GAP = 2.5
    local SHIP_POST_X_GAP = 7
    local SQUAD_X_GAP = 5.5
    if spacing=="Compact" then --(#fleet.ships * 2 + #fleet.squads) >12 then
        local x = base_x --8
        OBJ_X_GAP = 3.5
        X_OFFSET = 2.1
        SHIP_PRE_X_GAP = 1
        SHIP_POST_X_GAP = 4
        SQUAD_X_GAP = 4
    end
    local MAX_X = 104
    -- print(x)
    for i,obj in ipairs(fleet.objectives) do
        -- printToAll("Objective: "..def.name,{1,1,1})
        if spawn then
            spawnCard(obj.def, pos, {x,0,4-(i-1)*Y_OFFSET}, vector.add(rot,{0,0,180}))
        end
    end
    x = x+OBJ_X_GAP

    if spawn then
        source = getObjectFromGUID(COMMAND_SOURCE)
        command_source_poses = {
            Vector(-1,0,1),
            Vector(1,0,1),
            Vector(1,0,-1),
            Vector(-1,0,-1)
        }
        command_source_rots = { 0, 90, 180, 270 }
        command_source_guids = {
            'e0b0d2',
            'b83199',
            '630f97',
            '0795c1'
        }
        CMD_COLORS = {
            {0.4,0.8,0.4,1.11}, --repair
            {0.8,0.4,0.4,1.11}, --concentrate
            {0.2, 0.4, 0.8,1.11}, --navigate
            {0.8,0.4,0.8,1.11} --squadron
        }
        --CMD_MESHES
        for i=1,4 do
            local obj_parameters = {}
            obj_parameters.position = vector.add(pos,vector.rotate(vector.add(command_source_poses[i],{x-4,4,9.5}),rot[2])) --{x-2,5,9.5}
            -- print(obj_parameters.position[1],",",obj_parameters.position[2],",",obj_parameters.position[3])
            source = getObjectFromGUID(command_source_guids[i])
            command_source = source.clone(obj_parameters)

            command_source.setRotation(vector.add(rot,{0,i*90 + 45,180}))
            command_source.setScale({0.65,0.65,0.65})
            command_source.setColorTint({0.5,0.5,0.5})
            command_source.createButton({label = i, click_function="donothing", font_size=2000, position=vector.add({0,-0.5,0},{0,0,0.6}), rotation={180,-(i*90+45),0}, color={0,0,0,0.9}, font_color=CMD_COLORS[i], width=0, height=0})
            if i==1 then
                command_source.createButton({label = "Press 1-4\nto switch\nCommands", click_function="donothing", font_size=200, position={0,-0.5,2.1}, rotation={180,225,0}, color={0,0,0}, font_color={1,1,1}, width=0, height=0})
            end
        end

        for i,source_guid in ipairs(COMMAND_TOKEN_SOURCES) do
            source = getObjectFromGUID(source_guid)
            local obj_parameters = {}
            obj_parameters.position = vector.add(pos,vector.rotate(vector.add(vector.scale(command_source_poses[i],2.2),{x-4,-1,9.5}),rot[2]))
            -- obj_parameters.position = vector.add(pos,vector.rotate({x,-1,7.5-i*3},rot[2]-180))
            token_source = source.clone(obj_parameters)
            token_source.setRotation(rot+Vector(0,180,0))
        end
    end
    x = x+OBJ_X_GAP
    -- print(x)
    for i,ship in ipairs(fleet.ships) do
        if #ship.def.shields==6 then -- SSD GAP
            x = math.min(x+2, MAX_X)
        end
        i_y = 0
        -- printToAll("Ship: "..ship.def.name,{0,1,1})
        if spawn then
            spawnCard(ship.def, pos, {x,0,3.3}, rot, 1)
        end
        x = math.min(x+SHIP_PRE_X_GAP, MAX_X)
        if #ship.def.shields==6 then -- SSD GAP
            x = math.min(x+2, MAX_X)
        end
        for _,def in ipairs(ship.upgrades) do
            if i_y==0 then x = math.min(x+X_OFFSET, MAX_X) end
            -- printToAll("Upgrade: "..def.name,{1,1,0})
            -- print("("..x..","..i_y..")")
            if spawn then
                spawnCard(def, pos, {x,0,4-i_y*Y_OFFSET}, rot, nil)
            end
            -- print("math.mod("..i_y.."+1, "..MAX_I_Y..") = "..math.mod(i_y+1,MAX_I_Y))
            i_y = math.mod(i_y+1,MAX_I_Y)
        end
        if #ship.upgrades==0 then
            x = math.min(x+2, MAX_X)
        end
        x = math.min(x+SHIP_POST_X_GAP, MAX_X)
    end
    -- print(x)
    for i,squad in ipairs(fleet.squads) do
        -- if squad.count!=nil and squad.count>1 then
        --     printToAll("Squadron: "..squad.count.."x "..squad.def.name,{0,1,0})
        -- else
        --     printToAll("Squadron: "..squad.def.name,{0,1,0})
        -- end
        if spawn then
            spawnCard(squad.def, pos, {x,0,3.3}, rot, squad.count)
        end
        x = math.min(x+SQUAD_X_GAP, MAX_X)
    end
    -- print(x)
    return x
end
function isShipOrSquad(ship)
    name = string.gsub(ship.getName(),"^%d+ x ","")
    def = SHIPS[string.lower(name)]
    return def~=nil
end

function buildFleetFromZone(color)
    local zone = getObjectFromGUID(FLEETZONES[color])
    local listSpawner = findObjectByName("List Spawner ("..color..")")
    local fleetCards = T(zone.getObjects())
                        :Where(|c| c.tag=="Card" and c.getCustomObject().face~=DAMAGE_FACE)
                        :OrderBy(|c| listSpawner.positionToLocal(c.getPosition())[1] - listSpawner.positionToLocal(c.getPosition())[3]/100)
    local lineobjs = linesToLineobjs(fleetCards:Select(|c| c.getName()))
    for i, obj in ipairs(lineobjs) do
        obj['card'] = fleetCards[i]
    end
    local fleet = createSpawningStructure(lineobjs)
    fleet.datacard = T(zone.getObjects()):Where(isDatacard):FirstOrNil()
    if #fleet.ships==0 then
        fleet = nil
    end
    return fleet
end
----#include Armada_Spawner/ScoreManager
FLEETZONES = {
    ['Red'] = '4f3ef2',
    ['Blue'] = '9923b6',
    ['Yellow'] = '4f3ef2',
    ['White'] = '4f3ef2',
    ['Orange'] = '4f3ef2',
    ['Pink'] = '4f3ef2',
    ['Teal'] = '9923b6',
    ['Green'] = '9923b6',
    ['Brown'] = '9923b6',
    ['Purple'] = '9923b6'
}
OPPONENTZONES = {
    ['Red'] = '9923b6',
    ['Blue'] = '4f3ef2',
    ['Yellow'] = '9923b6',
    ['White'] = '9923b6',
    ['Orange'] = '9923b6',
    ['Pink'] = '9923b6',
    ['Teal'] = '4f3ef2',
    ['Green'] = '4f3ef2',
    ['Brown'] = '4f3ef2',
    ['Purple'] = '4f3ef2'
}
OPPONENTCOLORS = {
    ['Red'] = {'Blue','Teal','Green','Brown','Purple'},
    ['Blue'] = {'Red','Yellow','White','Orange','Pink'},
    ['Yellow'] = {'Blue','Teal','Green','Brown','Purple'},
    ['White'] = {'Blue','Teal','Green','Brown','Purple'},
    ['Orange'] = {'Blue','Teal','Green','Brown','Purple'},
    ['Pink'] = {'Blue','Teal','Green','Brown','Purple'},
    ['Teal'] = {'Red','Yellow','White','Orange','Pink'},
    ['Green'] = {'Red','Yellow','White','Orange','Pink'},
    ['Brown'] = {'Red','Yellow','White','Orange','Pink'},
    ['Purple'] = {'Red','Yellow','White','Orange','Pink'}
}

DAMAGE_FACE = CUSTOM_ASSETS.."cards/.updated/damage/armada_damage_deck.png"
function onClick_RefreshScore(player, _, idValue)
    findObjective()
    updateAllScores()
end
function updateAllScores()
    for _,player in pairs(Player.getPlayers()) do
        if player.seated then
            printToAll("Processing fleet for: "..player.steam_name, Color.fromString(player.color))
            FLEETS[player.color] = buildFleetFromZone(player.color)
            if FLEETS[player.color]~= nil then
                processFleetMetrics(player.color)
            end
        end
    end
    for _,player in ipairs(Player.getPlayers()) do
        if player.seated then
            printToAll("Updating score display for: "..player.steam_name, Color.fromString(player.color))
            if FLEETS[player.color]~= nil then
                updateCardCostDisplayText(player.color)
            end
        end
    end
end
function tokenCount(obj)
    local quantity = obj.getQuantity()
    if quantity<1 then
        quantity = 1
    end
    return quantity
end
function hasObjectiveToken(card)
    for _,ship_GUID in ipairs(card.getTable('spawns')) do
        ship = getObjectFromGUID(ship_GUID)
        prev_transforms = ship.getTable('prev_transforms')
        if prev_transforms~=nil and #prev_transforms>0 then
            for _,token in ipairs(prev_transforms[#prev_transforms][3]) do --[3] == move_objects
                if token.getName()=="Objective" then
                    return true
                end
            end
        end
    end
    return false
end
function isObjectiveCard(card)
    def = CARDS[string.lower(card.getName())]
    return def~=nil and def.type=="Objective"
end
function isDamaged(card)
    damage = card.getTable('damage')
    return damage ~=nil and #damage>0
end
function isDamageCard(obj)
    if obj==nil or obj.tag~="Card" then return false end
    local custom = obj.getCustomObject()
    return obj.tag=="Card" and custom~=nil and custom.face==DAMAGE_FACE
end
function isDamageCardOrDeck(obj)
    if obj.tag=="Card" then
        return isDamageCard(obj)
    end
    if obj.tag=="Deck" then
        --TODO: Check if cards are actually damaged?
        return true
        -- for i,card in ipairs(obj.getObjects()) do
        --     print(card.guid)
        --     print(getObjectFromGUID(card.guid))
        --     if isDamageCard(card) then
        --         return true
        --     end
        -- end
    end
    return false
end
function notInPlayArea(s)
    -- out = (s==nil) or (math.abs(s.getPosition()[3])>18) or (math.abs(s.getPosition()[1])>36)
    -- print("Checking if: "..s.getName().." ["..s.getPosition()[1]..","..s.getPosition()[3].."] in Play Area: "..tostring(out))
    return (s==nil) or (math.abs(s.getPosition()[3])>18) or (math.abs(s.getPosition()[1])>36)
end
function isCrippled(fleetitem, color)
    isHugeShip = fleetitem.def.collider == HugeShip.collider
    if not isHugeShip then return false end
    damageCards = allDamageCardsAndDecks(fleetitem.card,color)
    damage = 0
    for _,obj in ipairs(damageCards) do
        if isDamageCard(obj) then
            damage = damage + 1
        end
        if obj.tag=="Deck" then
            --TODO: Check if cards are actually damaged?
            for i,card in ipairs(obj.getObjects()) do
                damage = damage + 1
                -- if isDamageCard(card) then
                --     damage = damage + 1
                -- end
            end
        end
    end
    return damage>=math.ceil(fleetitem.def.hull/2)
end
function isDamaged(card, color)
    return allDamageCardsAndDecks(card,color):Any()
end
function allDamageCardsAndDecks(card, color)
    fleet = FLEETS[color]
    damageCards = T(getObjectFromGUID(FLEETZONES[color]).getObjects()):Where(isDamageCardOrDeck):OrderBy(|c|c.getPosition()[1])
    if #damageCards==0 then
        return T({})
    end
    shipCards = T(fleet.ships):Select(|s|s.card):OrderBy(|c|c.getPosition()[1])
    index = shipCards:IndexOf(card)
    min = -100
    if index>1 then
        min = (shipCards[index-1].getPosition()[1]+card.getPosition()[1])/2
    end
    max = 100
    if index<#shipCards then
        max = (card.getPosition()[1] + shipCards[index+1].getPosition()[1])/2
    end
    return damageCards:Where(|c|c.getPosition()[1]>min and c.getPosition()[1]<max)
end
function processFleetMetrics(color)
    fleet = FLEETS[color]
    fleet.totalCost = 0
    fleet.totalDead = 0
    -- fleet.bonusCost = 0
    fleet.nonFlotillaCount = 0
    fleet.nonFlotillaDead = 0
    fleet.maxPoints = 0
    fleet.secondPlayer = not #T(getObjectFromGUID(FLEETZONES[color]).getObjects()):Where(isObjectiveCard)==3
    for _, fleetitem in ipairs(fleet.ships) do
        -- fleetitem.bonusCost = 0
        fleetitem.totalDead = 0
        fleetitem.totalCost = fleetitem.def.cost + fleetitem.upgradeCost
        fleet.totalCost = fleet.totalCost + fleetitem.totalCost
        -- for _,spawn in ipairs(fleetitem.card.getTable('spawns')) do
        --     print(spawn)
        -- end
        fleetitem.numDead = #T(fleetitem.card.getTable('spawns')):Select(getObjectFromGUID):Where(notInPlayArea)
        if fleetitem.numDead>0 then
            fleetitem.totalDead = fleetitem.totalCost

            -- Objective Tokens
            if DOUBLE_OBJECTIVE_SHIP and fleetitem.def.shields~=nil and hasObjectiveToken(fleetitem.card) then
                fleetitem.totalDead = fleetitem.totalCost+fleetitem.def.cost
                -- fleet.bonusCost = fleet.bonusCost + fleetitem.def.cost
            end
            -- fleet.totalDead = fleet.totalDead + fleetitem.totalDead
        else
            if HALF_SCORE_DAMAGED_SHIP and isDamaged(fleetitem.card, color) then
            -- fleet.bonusCost = fleet.bonusCost + math.ceil(fleetitem.def.cost/2)
            --TODO: Damaged?
            fleetitem.totalDead = math.ceil(fleetitem.totalCost/2)
            end
            if isCrippled(fleetitem, color) then -- Have to add incase you are playing Opening Salvo (Bad choice)
                fleetitem.totalDead = fleetitem.totalDead + math.ceil(fleetitem.totalCost/2)
            end

        end
        fleet.totalDead = fleet.totalDead + fleetitem.totalDead
        if fleetitem.def.cost>30 then
            fleet.nonFlotillaCount = fleet.nonFlotillaCount + 1
            fleet.nonFlotillaDead = fleet.nonFlotillaDead + fleetitem.numDead
        end
    end
    for _, fleetitem in ipairs(fleet.squads) do
        fleetitem.totalCost = fleetitem.def.cost * (fleetitem.count or 0)
        fleet.totalCost = fleet.totalCost + fleetitem.totalCost
        -- for _,spawn in ipairs(fleetitem.card.getTable('spawns')) do
        --     print(spawn)
        -- end
        fleetitem.numDead = #T(fleetitem.card.getTable('spawns')):Select(getObjectFromGUID):Where(notInPlayArea)
        -- print(fleetitem.numDead)
        if fleetitem.numDead>0 then
            fleetitem.totalDead = fleetitem.def.cost*fleetitem.numDead
            fleet.totalDead = fleet.totalDead + fleetitem.totalDead
        else
            fleetitem.totalDead = 0
        end
    end
    if fleet.nonFlotillaCount==fleet.nonFlotillaDead then
        fleet.totalDead = math.ceil(fleet.totalCost/100)*100 --"Max"
    end
    fleet.victoryTokens = T(getObjectFromGUID(FLEETZONES[color]).getObjects()):Where(|t| t.getName()=="Victory"):Select(tokenCount):Sum()

    fleet.objective = fleet.victoryTokens*VICTORY_TOKEN_VALUE
    if MOST_VICTORY_75 then
        if fleet.victoryTokens>T(OPPONENTCOLORS[color]):Select(|c| FLEETS[c].victoryTokens):Sum() then
            fleet.objective = 75
        end
    end
    if Player[color].seated then
        fleet.steam_name = Player[color].steam_name
        fleet.steam_id = Player[color].steam_id
    end
    fleet.color = color
end
function updateCardCostDisplayText(color)
    fleet = FLEETS[color]
    if fleet==nil then
        printToAll("No Ships found for: "..color,{1,0,0})
        return
    end
    -- processFleetMetrics(color)
    for _, fleetitem in ipairs(fleet.ships) do
        updateCardCostDisplay_forCard(fleet, fleetitem)
    end
    for _, fleetitem in ipairs(fleet.squads) do
        updateCardCostDisplay_forCard(fleet, fleetitem)
    end
    scale = Vector(1,1,1)
    offset = Vector(0,0,0)
    anchor = fleet.datacard
    if anchor==nil then
        anchor = fleet.ships[1].card
        offset = Vector(-4,0,2.6)
        if string.match(anchor.getName(),"Star Dread") then
            scale = Vector(0.5,0,1)
            offset = Vector(-8,0,2.6)
        end
    end
    scale = vector.scale(scale,vector.onedividedby(anchor.getScale()))
    --TODO: draw totals on datacard
    editLabel(anchor, 'btn_TotalValue', "("..fleet.totalCost..")", {position = vector.scale(scale,Vector(0, 0.3, 2.5)+offset), scale = scale, font_color={0.5,0.5,0.5}}, SCORE_BTN_TEMPLATE)

    totalDeadLabel = ""
    if fleet.totalDead>0 then totalDeadLabel = "-"..(fleet.totalDead) end
    editLabel(anchor, 'btn_TotalDead', totalDeadLabel, {position = vector.scale(scale,Vector(0, 0.3, 3.5)+offset), scale = scale, font_color={1,0,0}}, SCORE_BTN_TEMPLATE)

    editLabel(anchor, 'btn_Victory', "+"..fleet.objective, {position = vector.scale(scale,Vector(0, 0.3, 4.5)+offset), scale = scale, font_color={1,1,0}}, SCORE_BTN_TEMPLATE)
end
SCORE_BTN_TEMPLATE = {position = Vector(0, 0, 0),
                     scale = {1,1,1}, width = 0, height = 0, font_size = 400, function_owner = self, font_color={0.5,0.5,0.5}}
function updateCardCostDisplay_forCard(fleet, fleetitem)
    if fleetitem.card~=nil then
        -- fleetitem.card.clearButtons()
        if string.match(fleetitem.card.getName(),"Star Dread") then scale = {0.5,0,1} else scale = {1,1,1} end
        scale = vector.scale(scale,vector.onedividedby(fleetitem.card.getScale()))
        detailLabel = ""
        if fleetitem.upgradeCost~=nil and fleetitem.upgradeCost>0 then --FOR SHIPS
            detailLabel = tostring(fleetitem.def.cost).." + "..tostring(fleetitem.upgradeCost)
        elseif fleetitem.count~=nil and fleetitem.count>0  then --FOR SQUADRONS
            detailLabel = fleetitem.count.." x "..fleetitem.def.cost
        end
        editLabel(fleetitem.card, 'btn_Detail', detailLabel, {position = vector.scale(scale,{0, 0.3, 4.2}), scale = scale, font_color={0.5,0.5,0.5}}, SCORE_BTN_TEMPLATE)

        valueLabel = "("..fleetitem.totalCost..")"
        editLabel(fleetitem.card, 'btn_Value', valueLabel, {position = vector.scale(scale,{0, 0.3, 5.2}), scale = scale, font_color={0.5,0.5,0.5}}, SCORE_BTN_TEMPLATE)

        totalDeadLabel = ""
        if fleetitem.totalDead>0 then totalDeadLabel = "-"..tostring(fleetitem.totalDead)  end
        editLabel(fleetitem.card, 'btn_Dead', totalDeadLabel, {position = vector.scale(scale,{0, 0.3, 6.2}), scale = scale, font_color={1,0,0}}, SCORE_BTN_TEMPLATE)
    end
end
function editLabel(item, uid, label, props, defaults)
    local btn = T(item.getButtons()):Where(|t| t.click_function==uid):FirstOrNil()
    if btn~=nil then
        item.editButton(table.merge({index=btn.index, label=label}, props))
    else
        item.createButton(table.merge(defaults, props, {click_function=uid, label=label}))
    end
    -- table.merge()
end
--TODO: onObjectDestroyed?
function updateCardCostDisplay_onFigurineDeath(color)
    --TODO: update objective tokens?
end
function updateCardCostDisplay_onDamage(color) --ondrop damage card
    --TODO: Add Variable Pointing to owning Ship?
end
function updateCardCostDisplay_onVictoryToken(color) --ondrop victory token
    --TODO: Add to array in fleet?
end

----#include Armada_Spawner/ScoreManager
-- function onObjectEnterScriptingZone_spawner(params) -- zone, object
--     onObjectChangeScriptingZone_ScoreManager(params.zone, params.object)
-- end
-- function onObjectLeaveScriptingZone_spawner(params) -- zone, object
--     onObjectChangeScriptingZone_ScoreManager(params.zone, params.object)
-- end
function spawnCard(def, pos, offset, rot, count, spawnModel)
    if spawnModel==nil then spawnModel=true end
    pos =  vector.add(pos,vector.rotate(offset, rot[2]))
    -- scale = {1.37,1,1.37}
    scale = {1,1,1}
    if def.maneuver~=nil then
        scale = {1.88,1,1.88}
    end
    if def.move~=nil then
        scale = {1.37,1,1.37}
    end
    nick = def.name.." ("..def.cost..")"
    if count~=nil and count > 1 then
        nick = count .. " x " .. nick
    end
    if def.type == "Objective" then
        nick = def.name
    end
    local jsonRepresentation = {
      Name = "CardCustom",
      Transform = {
        posX = pos[1],
        posY = pos[2],
        posZ = pos[3],
        rotX = rot[1],
        rotY = rot[2]+180,
        rotZ = rot[3],
        scaleX = scale[1],
        scaleY = scale[2],
        scaleZ = scale[3]
      },
      Nickname = nick,
      Hands = false,
      CardID = 2111,
      CustomDeck = {
        ["21"] = {
          FaceURL = def.front,
          BackURL = def.back,
          NumWidth = 1,
          NumHeight = 1,
          BackIsHidden = true,
          UniqueBack = false,
          Type = 0
        }
      }
    }
    -- if count~=nil and count>1 then
    --     jsonRepresentation['Nickname'] = "["..count.."]"..jsonRepresentation['Nickname']
    -- end
    -- if count~=nil and count>1 then
    --     jsonRepresentation['Description'] = "spawn "..count
    -- elseif  count~=nil and count==1 then
    --     jsonRepresentation['Description'] = "spawn"
    -- end
    if spawnModel then
        spawnObjectJSON({
            json = JSON.encode(jsonRepresentation),
            callback_function = setCardDescriptionToSpawn
        })
    else
        spawnObjectJSON({
            json = JSON.encode(jsonRepresentation),
            -- callback_function = lockCard
        })
    end
end
-- function lockCard(card)
--     card.lock()
-- end
function setCardDescriptionToSpawn(card)
    -- card.lock()
    count = string.match(card.getName(), "^(%d+) x ")
    if count~=nil then
        count = tonumber(count)
        name = string.gsub(card.getName(),"^%d+ x ","")
        -- card.setName(name)
        -- card.clearButtons()
    else
        name = card.getName()
        count = 1
    end
    if SHIPS[string.lower(name)]~=nil then
        Wait.frames(function() card.clearButtons() end, 2)
        spawnShip(name,card.getPosition(),count,card.getRotation()[2],card)
    end
end
function spawnShip(name,pos,count,rotation, card)
    -- printToAll("Spawning: "..name,{1,0,0})
    local ship_def = SHIPS[string.lower(name)]
    spawnDefinition(ship_def,name,pos,count,rotation, card)
end
-- token_offsets = {{-0.86,0,-3.64},{0.86,0,-3.64},{-0.86,0,-4.94},{0.86,0,-4.94},{-0.86,0,-6.24},{0.86,0,-6.24}}
token_offsets = {{-0.86,0,3.54},{0.86,0,3.54},{-0.86,0,4.84},{0.86,0,4.84},{-0.86,0,6.14},{0.86,0,6.14}}
function addSpawn(card, ship)
    Wait.frames(function()
        cardspawns = card.getTable('spawns') or {}
        table.insert(cardspawns,ship.getGUID())
        card.setTable('spawns',cardspawns)
    end, 1)
end
function spawnDefinition(ship_def, name, pos,count,y_rotation, card)
    --local ship_def = SHIPS[name]
    if ship_def~=nil then
    --for _,ship_def in ipairs(SHIPS) do
    --    if ship_def.name == name then
        rotation_offset = 180
        if ship_def.health~=nil and ship_def.move~=nil then
            name = "("..ship_def.health.."/"..ship_def.health..") ["..ship_def.move.."] "..name
            rotation_offset = 0
        end
        local last_ship = nil
        for i=1, count, 1 do
            local obj_parameters = {}
            obj_parameters.type = 'Custom_Model'
            obj_parameters.position = vector.add({pos[1],1+(i-1)*0.3,pos[3]},vector.rotate({0,0,8},y_rotation-180))
            obj_parameters.rotation = {0,y_rotation-rotation_offset,0 }
            local ship = spawnObject(obj_parameters)
            local custom = {}
            custom.mesh = ship_def.mesh
            custom.collider = ship_def.collider
            custom.diffuse = ship_def.diffuse
            custom.convex = ship_def.convex
            custom.type = ship_def.type
            -- print(ship_def.material)
            custom.material = ship_def.material or 1
            ship.setCustomObject(custom)

            ship.setName(name)
            ship.setVar("rulerMesh",ship_def.ruler)
            ship.setTable("maneuver",ship_def.maneuver)
            ship.setTable("shields",ship_def.shields)
            if card~=nil then
                addSpawn(card, ship)
                ship.setVar('card',card.getGUID())
            end
            last_ship = ship
            wait_then_storeInitialPosition(ship)
        end
        if ship_def.defense_tokens~=nil then
            for i,source_guid in ipairs(ship_def.defense_tokens) do
                source = getObjectFromGUID(source_guid)
                offset = token_offsets[i]
                local obj_parameters = {}
                obj_parameters.position = vector.sub(pos,vector.rotate(offset,y_rotation))
                obj_parameters.rotation = {0,y_rotation+90,0}
                source.takeObject(obj_parameters)
            end
        end
        if ship_def.maneuver~=nil then
            -- for i,source_guid in ipairs(COMMAND_TOKEN_SOURCES) do
            --     source = getObjectFromGUID(source_guid)
            --     offset = {token_offsets[i][1],0,-token_offsets[i][3]*1.1}
            --     local obj_parameters = {}
            --     obj_parameters.position = vector.sub(pos,vector.rotate(offset,y_rotation))
            --     obj_parameters.rotation = {0,y_rotation+90,0}
            --     source.takeObject(obj_parameters)
            -- end

            source = getObjectFromGUID(SPEED_SOURCE)
            offset = {3.44,0,4.19}
            local obj_parameters = {}
            obj_parameters.position = vector.sub(pos,vector.rotate(offset,y_rotation))
            obj_parameters.rotation = {0,y_rotation,0}
            source.takeObject(obj_parameters)


            --Spawn Command Base
            local obj_parameters = {}
            obj_parameters.type = 'Custom_Model'
            obj_parameters.position = vector.sub(pos,vector.rotate({3.44,0,7.5},y_rotation))
            obj_parameters.rotation = {0,y_rotation-rotation_offset,0 }
            obj_parameters.scale = {0.43,0.25,0.43}
            local custom = {}
            local base = spawnObject(obj_parameters)
            base.setColorTint({0,0,0})
            custom.mesh = ASSETS_ROOT.."misc/command_base.obj"
            custom.collider = ASSETS_ROOT.."misc/command_base_collider.obj"
            custom.convex = true
            custom.type = 1
            custom.material = 2 --metal?
            base.setCustomObject(custom)
            base.setName(ship_def.name.."\nCommand Base")
            base.lock()
            Wait.frames(|| SetCmdBaseGUIDonShip(base, last_ship), 1)

        end

        if ship_def.command~=nil then
            for i=1,ship_def.command do
                source = getObjectFromGUID(COMMAND_SOURCE)
                offset = {3.44,-i*0.5,9.5}
                local obj_parameters = {}
                obj_parameters.position = vector.sub(pos,vector.rotate(offset,y_rotation))
                obj_parameters.rotation = {0,y_rotation,180}
                source.takeObject(obj_parameters)
            end
        end
    --    end
    --end
    end
end
function wait_then_storeInitialPosition(ship)
    Wait.frames(|| storeInitialPosition(ship), 10)
end
function SetCmdBaseGUIDonShip(base, ship)
    -- print("Ship: "..ship.getGUID())
    -- print("Base: "..base.getGUID())
    ship.setVar("cmdBaseGUID",base.getGUID())
end
function storeInitialPosition(ship)
    ship.setTable("InitialPosition",ship.getPosition())
end
----#include ../../util/vector
----#include math
function math.round(x)
    return x>=0 and math.floor(x+0.5) or math.ceil(x-0.5)
end
function math.round(num, idp)
    if num == nil then return nil end
    local mult = 10^(idp or 0)
    if num >= 0 then return math.floor(num * mult + 0.5) / mult
    else return math.ceil(num * mult - 0.5) / mult end
end
function math.imod(i,mod)
    return i - math.floor((i-1)/mod)*mod --math.fmod(a,b)+1
end
function math.mod(a,b)
    return a - math.floor(a/b)*b
end
function math.approxeq(a, b)
    return math.abs(a-b)<0.01
end
function math.sign(x)
    if x<0 then return -1
    elseif x>0 then return 1
    else return 0 end
end
function math.clamp(val, lower, upper)
    assert(val and lower and upper, "sent nil value to clamp")
    if lower > upper then lower, upper = upper, lower end -- swap if boundaries supplied the wrong way
    return math.max(lower, math.min(upper, val))
end

----#include math

vector = {}
function vector.length(v)
    return math.sqrt(v[1]*v[1]+v[2]*v[2]+v[3]*v[3])
end
function vector.add(pos, offset)
    return {pos[1] + offset[1],pos[2] + offset[2],pos[3] + offset[3]}
end
function vector.sub(pos, offset)
    return {pos[1] - offset[1],pos[2] - offset[2],pos[3] - offset[3]}
end
function vector.scale(v,s)
    if type(s)=="table" then
        return {v[1] * s[1],v[2] * s[2],v[3] * s[3]}
    elseif type(s)=="number" then
        return {v[1] * s,v[2] * s,v[3] * s}
    else
        printToAll("Error: Cannot scale vector by type: "..type(s))
        return nil
    end
end
function vector.prod(v,s)
    return {v[1] * s,v[2] * s,v[3] * s}
end
function vector.onedividedby(v)
    return {1/v[1],1/v[2] ,1/v[3]}
end
function vector.rotate(direction, yRotation)

    local rotval = math.round(yRotation)
    local radrotval = math.rad(rotval)
    local xDistance = math.cos(radrotval) * direction[1] + math.sin(radrotval) * direction[3]
    local zDistance = math.sin(radrotval) * direction[1] * -1 + math.cos(radrotval) * direction[3]
    return Vector(xDistance, direction[2], zDistance)
end
function vector.toangle(v)
    return math.atan2(-v[3],v[1])*180/math.pi - 90
end
function vector.angle2D(vec1, vec2)
    if vec2 == nil then
        vec2 = {1}
        for k = 2, #vec1, 1 do
            table.insert(vec2, 0)
        end
    end
    local angle = ( math.atan2(vec2[3], vec2[1]) - math.atan2(vec1[3], vec1[1]) )
    if angle>math.pi then
        angle = angle - math.pi*2
    end
    if angle<-math.pi then
        angle = angle + math.pi*2
    end
    return angle
end
function vector.eq(a,b)
    return math.approxeq(a[1],b[1]) and math.approxeq(a[2],b[2]) and math.approxeq(a[3],b[3])
end
function vector.tostring(v)
    return "{"..math.round(v[1],3)..","..math.round(v[2],3)..","..math.round(v[3],3).."}"
end
function vector.distance(v1,v2)
    x = (v1[1]-v2[1])*(v1[1]-v2[1])
    y = (v1[3]-v2[3])*(v1[3]-v2[3])
    return math.sqrt(math.abs((x+y)))
end
function vector.cross2D(u,v)
    return u[3]*v[1]-u[1]*v[3]
end
function vector.dot(a,b)
    return a[3]*b[3] + a[1]*b[1]
end
function vector.forward(obj)
    local direction = obj.getRotation()
    local rotval = math.round(direction[2])
    local radrotval = math.rad(rotval)
    local xForward = math.sin(radrotval) * -1
    local zForward = math.cos(radrotval) * -1
    -- log(guid .. " for x: "..round(xForward,2).." y: "..round(zForward,2))
    return {xForward, 0, zForward}
end
function vector.between(v,ll,ur)
    return ((v[1]>ll[1] and v[1]<ur[1]) or (v[1]<ll[1] and v[1]>ur[1])) and
           ((v[3]>ll[3] and v[3]<ur[3]) or (v[3]<ll[3] and v[3]>ur[3]))
end

----#include ../../util/vector
----#include ../../util/table
table.Distinct = function(t)
    local distinct = T{}
    for k,v in pairs(t) do
        if not distinct:Contains(v) then
            table.insert(distinct,v)
        end
    end

    return distinct
end
table.Sum = function(t)
    local sum = 0
    for k,v in pairs(t) do
        sum = sum + v
    end

    return sum
end
table.FirstOrNil = function(t)
    if #t>0 then
        return t[1]
    else
        return nil
    end
end
table.removeByValue = function(table1, value)
    for k,v in pairs(table1) do
      if v == value then
          table.remove(table1, k)
          break
      end
    end
end
function table_to_csv(t)
    local csv = ""
    for i,val in ipairs(t) do
        csv = csv..tostring(val)
        if i!=#t then
            csv = csv..","
        end
    end
    return csv
end
-- table.OrderBy = function(t, selector)
--
-- end
table.OrderBy = function(t, selector)
    function compare(a,b)
        return selector(a)<selector(b)
    end
    table.sort(t, compare)
    return t
end
table.OrderByDesc = function(t, selector)
    function compare(a,b)
        return selector(a)>selector(b)
    end
    table.sort(t, compare)
    return t
end
table.Select = function(t, selector)
    local result = T{}
    for _,value in ipairs(t) do
        table.insert(result, selector(value))
    end
    return result
end

table.Where = function(t, predicate)
    local result = T{}
    for _,value in ipairs(t) do
        if predicate(value) then
            table.insert(result, value)
        end
    end
    return result
end

table.CountIf =function(t, predicate)
    local result = 0
    for _,value in ipairs(t) do
        if predicate(value) then
            result=result+1
        end
    end
    return result
end
function table.contains(self,val)
    for index, value in ipairs (self) do
        if value == val then
            return true
        end
    end

    return false
end
table.Contains = function(tab, el)
    for k,v in pairs(tab) do
        if v == el then
            return true
        end
    end
    return false
end
-- Shallow table copy
-- Does not include metatables
table.ShallowCopy = function(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in pairs(orig) do
            copy[orig_key] = orig_value
        end
    else
        copy = orig
    end
    return copy
end
table.IndexOf = function(t,item)
    for i,v in ipairs(t) do
        if v==item then
            return i
        end
    end
    return -1
end
table.Any = function(t)
    return #t>0
end
table.Keys = function(tbl)
    local keyset={}
    local n=0

    for k,v in pairs(tbl) do
      n=n+1
      keyset[n]=k
    end
    return keyset
end
function T(t)
    local tmp = {}
    if t~=nil then
        local i = 1
        for _,val in pairs(t) do
            tmp[i]=val
            i=i+1
        end
    end
    return setmetatable(tmp, {__index = table})
end
function table.removeKey(t, k)
	local i = 0
	local keys, values = {},{}
	for k,v in pairs(t) do
		i = i + 1
		keys[i] = k
		values[i] = v
	end

	while i>0 do
		if keys[i] == k then
			table.remove(keys, i)
			table.remove(values, i)
			break
		end
		i = i - 1
	end

	local a = {}
	for i = 1,#keys do
		a[keys[i]] = values[i]
	end

	return a
end
function spairs(t, order)
    -- collect the keys
    local keys = {}
    for k in pairs(t) do keys[#keys+1] = k end

    -- if order function given, sort by it by passing the table and keys a, b,
    -- otherwise just sort the keys
    if order then
        table.sort(keys, function(a,b) return order(t, a, b) end)
    else
        table.sort(keys)
    end

    -- return the iterator function
    local i = 0
    return function()
        i = i + 1
        if keys[i] then
            return keys[i], t[keys[i]]
        end
    end
end

function table.merge(self, ...)
    if self == nil then
        copy = {}
    else
        copy = table.copy(self)
    end
    if ... ~= nil then
        for i,tab in ipairs({...}) do
            for k, v in pairs(tab) do
                copy[k] = v
            end
        end
    end
    return copy
end

function table.copy(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in pairs(orig) do
            copy[orig_key] = orig_value
        end
    else -- number, string, boolean, etc
    copy = orig
    end
    return copy
end

function table.contains(self, val)
    for index, value in ipairs (self) do
        if value == val then
            return true
        end
    end

    return false
end

----#include ../../util/table
-- function math.mod(a, b)
--     return a-b*math.floor(a/b)
-- end
-- function math.round(x)
--     return x>=0 and math.floor(x+0.5) or math.ceil(x-0.5)
-- end
-- vector={}
-- function vector.add(pos, offset)
--     return {pos[1] + offset[1],pos[2] + offset[2],pos[3] + offset[3]}
-- end
-- function vector.sub(pos, offset)
--     return {pos[1] - offset[1],pos[2] - offset[2],pos[3] - offset[3]}
-- end
-- function vector.length(v)
--     return math.sqrt(v[1]*v[1]+v[2]*v[2]+v[3]*v[3])
-- end
-- function vector.rotate(direction, yRotation)
--
--     local rotval = math.round(yRotation)
--     local radrotval = math.rad(rotval)
--     local xDistance = math.cos(radrotval) * direction[1] + math.sin(radrotval) * direction[3]
--     local zDistance = math.sin(radrotval) * direction[1] * -1 + math.cos(radrotval) * direction[3]
--     return {xDistance, direction[2], zDistance}
-- end

----#include ../../util/string
function string.starts(String,Start)
    if String==nil then
        return false
    end
    return string.sub(String,1,string.len(Start))==Start
end
function string:split(this,sSeparator, nMax, bRegexp)
    return string.split(this,sSeparator, nMax, bRegexp)
end
function string.split(str, sSeparator, nMax, bRegexp)
   assert(sSeparator ~= '')
   if type(nMax)=="string" then
       print("string.split('"..tostring(str).."','"..tostring(sSeparator).."',"..tostring(nMax)..","..tostring(bRegexp))
   end
   assert(nMax == nil or nMax >= 1)

   local aRecord = {}

   if str:len() > 0 then
      local bPlain = not bRegexp
      nMax = nMax or -1

      local nField, nStart = 1, 1
      local nFirst,nLast = str:find(sSeparator, nStart, bPlain)
      while nFirst and nMax ~= 0 do
         aRecord[nField] = str:sub(nStart, nFirst-1)
         nField = nField+1
         nStart = nLast+1
         nFirst,nLast = str:find(sSeparator, nStart, bPlain)
         nMax = nMax-1
      end
      aRecord[nField] = str:sub(nStart)
   end

   return aRecord
end
function string:strip(self)
    return string.strip(self)
end
function string.strip(str)
    str = string.gsub(str, '^%s*', '')
    str = string.gsub(str, '%s*$', '')
    return str
end

function string.hexToColor(stringColor)
    color_table = {tonumber("0x"..stringColor:sub(1,2),16)/255, tonumber("0x"..stringColor:sub(3,4),16)/255, tonumber("0x"..stringColor:sub(5,6),16)/255}
    return color_table
end

----#include ../../util/string
function findObjectByName(name)
    for i,obj in ipairs(getAllObjects()) do
        if obj.getName()==name then return obj end
    end
end

----#include TTS_armada/src/Armada_Spawner
end)
__bundle_register("ge_tts/Http", function(require, _LOADED, __bundle_register, __bundle_modules)
local Base64 = require("ge_tts.Base64")
local Logger = require("ge_tts.Logger")
local Json = require("ge_tts.Json")
local TableUtils = require("ge_tts.TableUtils")

---@shape ge_tts__Http_Response
---@field statusCode number
---@field headers table<string, string>
---@field body string | number[] | table

---@alias ge_tts__Http_Callback fun(response: nil | ge_tts__Http_Response, error: nil | string): void
---
---@type nil | string
local proxyUrl

---@type nil | string
local decodeJsonContentType = 'application/json'

---@class ge_tts__Http
local Http = {}

---@param url string
function Http.setProxyUrl(url)
    proxyUrl = url
end

---@return nil | string
function Http.getProxyUrl()
    return proxyUrl
end

---@param type nil | string
function Http.setDecodeJsonContentType(type)
    decodeJsonContentType = type
end

---@return nil | string
function Http.getDecodeJsonContentType()
    return decodeJsonContentType
end

---@param headers table<string, string>
---@param name string
---@return nil | string, nil | string @value, headerName - `headerName` being the case-sensitive variant of `name` found within headers
function Http.getHeader(headers, name)
    name = name:lower()

    return TableUtils.detect(headers, function(_, key)
        return key:lower() == name
    end)
end

---@param method string
---@param url string
---@param options table<string, any>
---@param callback ge_tts__Http_Callback
function Http.request(method, url, options, callback)
    Logger.assert(proxyUrl, 'Http must be configured with Http.setProxyUrl(\'YOUR_TTS_PROXY_URL\'). Please refer to https://gitlab.com/BenjaminDobell/tts-proxy for details.')

    content = Json.encode(TableUtils.merge(
        {
            headers={},
        },
        options,
        {
            method=method:upper(),
            url=url,
        }
    ))

    WebRequest.put(--[[---@not nil]] proxyUrl, content, function(request)
        if request.is_error then
            callback(nil, request.error)
        elseif request.is_done then
            Json.decodeAsync(request.text, {
                ---@param responseContent table
                onCompletion = function(responseContent)
                    ---@type ge_tts__Http_Response
                    local response = {
                        statusCode = responseContent.status_code,
                        headers = responseContent.headers,
                        body = responseContent.body or ""
                    }

                    if responseContent.base64 then
                        response.body = Base64.decode(response.body)
                        callback(response, nil)
                        return
                    end

                    local contentType = Http.getHeader(response.headers, 'Content-Type')

                    if contentType and (--[[---@not nil]] contentType):lower() == decodeJsonContentType then
                        Json.decodeAsync(request.text, {
                            ---@param value table
                            onCompletion = function(value)
                                response.body = value
                                callback(response, nil)
                            end,
                            onError = function(message)
                                callback(nil, "Failed to parse JSON body: " .. message)
                            end,
                        })
                        return
                    end

                    callback(response, nil)
                end,
                onError = function(message)
                    callback(nil, "Failed to parse proxy wrapper: " .. message)
                end,
            })
        end
    end)
end

---@param method string
---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headersOrNil nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.submit(method, url, body, headersOrNil, callback)
    ---@type table<string, string>
    local headers = headersOrNil or {}

    ---@type table<string, any>
    local options = {headers = headers}

    if type((--[[---@type number[] ]] body)[1]) == 'number' then
        options = TableUtils.copy(options)
        options.base64 = true
        body = Base64.encode(--[[---@type number[] ]] body)
    elseif type(body) == 'table' then
        local contentType, contentTypeHeader = Http.getHeader(headers, 'Content-Type')
        contentTypeHeader = contentTypeHeader or 'Content-Type'

        if not (contentType and (--[[---@not nil]] contentType):sub(-4) == 'json') then
            headers = TableUtils.copy(headers)
            headers[--[[---@not nil]] contentTypeHeader] = 'application/json'
        end

        body = Json.encode(body)
    end

    options.body = body

    Http.request(method, url, options, callback)
end

---@param url string
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.delete(url, headers, callback)
    Http.request('DELETE', url, {headers=headers}, callback)
end

---@param url string
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.get(url, headers, callback)
    Http.request('GET', url, {headers=headers}, callback)
end

---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.patch(url, body, headers, callback)
    Http.submit('PATCH', url, body, headers, callback)
end

---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.post(url, body, headers, callback)
    Http.submit('POST', url, body, headers, callback)
end

---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.put(url, body, headers, callback)
    Http.submit('PUT', url, body, headers, callback)
end

return Http

end)
__bundle_register("ge_tts.TableUtils", function(require, _LOADED, __bundle_register, __bundle_modules)
-- This module operates on tables that contain only positive consecutive integer keys starting at 1 (i.e. a plain array), as well as tables which contain no
-- array component. Behavior is undefined for tables that contain a key for [1] as well as non-consecutive integer or non-integer keys.

---@class ge_tts__TableUtils
local TableUtils = {}

--- Returns true if `tab` contains an entry at index 1. That being the case, this module will assume `tab` only contains sequential positive integer keys.
---@overload fun<V>(tab: V[]): true
---@overload fun<V>(tab: table<boolean, V>): false
---@overload fun<V>(tab: table<string, V>): false
---@overload fun<V>(tab: table<table, V>): false
---@overload fun<V>(tab: table<userdata, V>): false
---@param tab table
---@return boolean
function TableUtils.isArray(tab)
    return tab[1] ~= nil or type(tab[0]) == 'number'
end

---@overload fun<V, MappedV>(tab: V[], func: fun(value: V, key: number): MappedV): MappedV[]
---@generic K, V, MappedV
---@param tab table<K, V>
---@param func fun(value: V, key: K): MappedV
---@return table<K, MappedV>
function TableUtils.map(tab, func)
    ---@type table<K, MappedV>
    local mapped = {}

    if TableUtils.isArray(tab) then
        for i, v in ipairs(--[[---@type V[] ]] tab) do
            mapped[--[[---@type K]] i] = func(v, --[[---@type K]] i)
        end
    else
        for k, v in pairs(tab) do
            mapped[k] = func(v, k)
        end
    end

    return mapped
end

---@generic K, V
---@param tab table<K, V>
---@return table<V, K>
function TableUtils.invert(tab)
    ---@type table<V, K>
    local inverted = {}

    for k, v in pairs(tab) do
        inverted[v] = k
    end

    return inverted
end

---@generic K, V, RemappedK
---@param tab table<K, V>
---@param func fun(value: V, key: K): RemappedK
---@return table<RemappedK, V>
function TableUtils.remap(tab, func)
    local remapped = {}

    for k, v in pairs(tab) do
        remapped[func(v, k)] = v
    end

    return remapped
end

---@overload fun<V>(arr: V[], func: fun(value: V, index: number): boolean): V[]
---@generic K, V
---@param tab table<K, V>
---@param func fun(value: V, key: K): any
---@return table<K, V>
function TableUtils.select(tab, func)
    ---@type table<K, V>
    local selected = {}

    if TableUtils.isArray(tab) then
        local arr = tab
        for i, v in ipairs(--[[---@type V[] ]] arr) do
            if func(v, --[[---@type K]] i) then
                table.insert(--[[---@type V[] ]] selected, v)
            end
        end
    else
        for k, v in pairs(tab) do
            if func(v, k) then
                selected[k] = v
            end
        end
    end

    return selected
end

---@overload fun<V>(arr: V[], func: fun(value: V, index: number): boolean): V[]
---@generic K, V
---@param tab table<K, V>
---@param func fun(value: V, key: K): boolean
---@return table<K, V>
function TableUtils.reject(tab, func)
    return TableUtils.select(tab, function(v, k) return not func(v, k) end)
end

---@overload fun<R, K, V: R>(tab: table<K, V>, func: fun(memo: R, value: V, key: K): R): R
---@generic K, V, R
---@param tab table<K, V>
---@param initial R
---@param func fun(memo: R, value: V, key: K): R
---@return R
function TableUtils.reduce(tab, initial, func)
    local memo = func and initial or next(tab)
    local reducer = func or initial

    ---@type K
    local initialK

    if not func then
        initialK = --[[---@type K]] memo
    end

    for k, v in next, tab, initialK do
        memo = reducer(memo, v, k)
    end

    return memo
end

---@generic K, V
---@param tab table<K, V>
---@param value any
---@return nil | K
function TableUtils.find(tab, value)
    if TableUtils.isArray(tab) then
        for i, v in ipairs(--[[---@type any[] ]] tab) do
            if v == value then
                return --[[---@type K]] i
            end
        end
    else
        for k, v in pairs(tab) do
            if v == value then
                return k
            end
        end
    end

    return nil
end

---@generic K, V
---@param tab table<K, V>
---@param func fun(value: V, key: K): boolean
---@return nil | V, nil | K
function TableUtils.detect(tab, func)
    if TableUtils.isArray(tab) then
        for i, v in ipairs(--[[---@type V[] ]] tab) do
            if func(v, --[[---@type K]] i) then
                return v, --[[---@type K]] i
            end
        end
    else
        for k, v in pairs(tab) do
            if func(v, k) then
                return v, k
            end
        end
    end

    return nil, nil
end

---@overload fun<T>(tab: T): T
---@generic T
---@param tab T
---@param recursive boolean
---@return T
function TableUtils.copy(tab, recursive)
    ---@type table
    local copied = {}

    for k, v in pairs(--[[---@type table]] tab) do
        copied[k] = (recursive and type(v) == 'table' and
            TableUtils.copy(--[[---@type table]] v, true)
        ) or v
    end

    return --[[---@type T]] copied
end

---@generic K, V
---@param tab table
---@vararg table
function TableUtils.inject(tab, ...)
    local otherTables = { ... }

    for _, t in ipairs(otherTables) do
        if TableUtils.isArray(tab) then
            for _, v in ipairs(--[[---@type any[] ]] t) do
                table.insert(--[[---@type any[] ]] tab, v)
            end
        else
            for k, v in pairs(t) do
                tab[k] = v
            end
        end
    end
end

---@overload fun<T>(...: T): T
---@vararg table
---@return table
function TableUtils.merge(...)
    local merged = {}
    TableUtils.inject(merged, ...)
    return merged
end

---@generic V
---@param tab V[][]
---@return V[]
function TableUtils.flatten(tab)
    ---@type V[]
    local flattened = {}

    for _, subTable in ipairs(tab) do
        for _, v in ipairs(subTable) do
            table.insert(flattened, v)
        end
    end

    return flattened
end

---@generic K, V
---@param tab table<K, V>
---@return K[]
function TableUtils.keys(tab)
    ---@type K[]
    local keys = {}

    for k, _ in pairs(tab) do
        table.insert(keys, k)
    end

    return keys
end

---@generic K, V
---@param tab table<K, V>
---@return V[]
function TableUtils.values(tab)
    ---@type V[]
    local values = {}

    for _, v in pairs(tab) do
        table.insert(values, v)
    end

    return values
end

---@param tab table
---@return number
function TableUtils.count(tab)
    local count = 0

    for _, _ in pairs(tab) do
        count = count + 1
    end

    return count
end

---@generic V
---@param arr V[]
---@return V[]
function TableUtils.reverse(arr)
    local reversed = {}

    if TableUtils.isArray(arr) then
        for i = #arr, 1, -1 do
            table.insert(reversed, arr[i])
        end
    end

    return reversed
end

---@overload fun<T>(arr: V[], start: number): V[]
---@generic V
---@param arr V[]
---@param start number
---@param finish number
---@return V[]
function TableUtils.range(arr, start, finish)
    local range = {}

    if TableUtils.isArray(arr) then
        finish = finish and math.min(finish, #arr) or #arr

        for i = start, finish do
            table.insert(range, arr[i])
        end
    end

    return range
end

---@generic V
---@param arr V[]
---@return V[]
function TableUtils.unique(arr)
    local unique = {}

    for _, value in ipairs(arr) do
        if not TableUtils.find(unique, value) then
            table.insert(unique, value)
        end
    end

    return unique
end

local TYPE_STRINGIFIERS = {
    ['nil'] = function(_) return 'nil' end,
    boolean = function(v) return tostring(v) end,
    number = function(v) return tostring(v) end,
    string = function(v) return "'" .. v .. "'" end,
    userdata = function(_) return 'userdata' end,
    ['function'] = function(_) return 'function' end,
    thread = function(_) return 'thread' end,
    table = function(v) return tostring(v) end,
}

---@overload fun(tab: table): string
---@overload fun(tab: table, recursive: boolean): string
---@param tab table
---@param recursive boolean
---@param depth number
---@return string
function TableUtils.dump(tab, recursive, depth)
    depth = depth or 1

    local indentation = string.rep('  ', depth)
    local str = '{'

    ---@type table<any, boolean>
    local ordered_keys = {}

    for i, v in ipairs(--[[---@type any[] ]] tab) do
        ordered_keys[i] = true
        str = str .. '\n' .. indentation .. '[' .. i .. '] = '

        if recursive and type(v) == 'table' then
            str = str .. TableUtils.dump(v, true, depth + 1) .. ','
        else
            local a = TYPE_STRINGIFIERS['nil']
            str = str .. TYPE_STRINGIFIERS[type(v)](v) .. ','
        end
    end

    for k, v in pairs(tab) do
        if not ordered_keys[k] then
            str = str .. '\n' .. indentation .. '[' .. TYPE_STRINGIFIERS[type(k)](k) .. '] = '

            if recursive and type(v) == 'table' then
                str = str .. TableUtils.dump(v, true, depth + 1) .. ','
            else
                str = str .. TYPE_STRINGIFIERS[type(v)](v) .. ','
            end
        end
    end

    str = str .. '\n' .. string.rep('  ', depth - 1) .. '}'

    return str
end

return TableUtils

end)
__bundle_register("ge_tts.Json", function(require, _LOADED, __bundle_register, __bundle_modules)
-- JSON encoding of Color presently fails due to a bug in Color. Fortunately, we can patch Color to fix it.
require("ge_tts.GlobalPatches")

local Coroutine = require("ge_tts.Coroutine")
local TableUtils = require("ge_tts.TableUtils")

local LunaJsonDecoder = require("ge_tts.lunajson.decoder")
local LunaJsonEncoder = require("ge_tts.lunajson.encoder")
local LunaJsonSax = require("ge_tts.lunajson.sax")

---@class ge_tts__JsonNull
local NULL = setmetatable({}, {
    __index = {},
    __newindex = function() error("Attempt to modify JSON.null()") end,
    __metatable = false
})

---@class ge_tts__Json
local Json = {}

---@return ge_tts__JsonNull
function Json.null()
    return NULL
end

---@alias ge_tts__JsonObject table<string, ge_tts__JsonValue>
---@alias ge_tts__JsonArray ge_tts__JsonValue[]
---@alias ge_tts__JsonContainer ge_tts__JsonObject | ge_tts__JsonArray
---@alias ge_tts__JsonValue ge_tts__JsonContainer | number | string | boolean | nil | ge_tts__JsonNull

---@alias __ge_tts__JsonNodeTypeObject 0
---@alias __ge_tts__JsonNodeTypeArray 1
---@alias __ge_tts__JsonNodeTypeKey 2

---@type __ge_tts__JsonNodeTypeObject
local NODE_OBJECT = 0

---@type __ge_tts__JsonNodeTypeArray
local NODE_ARRAY = 1

---@type __ge_tts__JsonNodeTypeKey
local NODE_KEY = 2

---@alias __ge_tts__JsonNodeType __ge_tts__JsonNodeTypeObject | __ge_tts__JsonNodeTypeArray | __ge_tts__JsonNodeTypeKey

---@alias __ge_tts__JsonObjectNode {[1]: __ge_tts__JsonNodeTypeObject, [2]: ge_tts__JsonObject}
---@alias __ge_tts__JsonArrayNode {[1]: __ge_tts__JsonNodeTypeArray, [2]: ge_tts__JsonArray, [3]: number}
---@alias __ge_tts__JsonKeyNode {[1]: __ge_tts__JsonNodeTypeKey, [2]: string }


---@alias __ge_tts__JsonNode __ge_tts__JsonObjectNode | __ge_tts__JsonArrayNode | __ge_tts__JsonKeyNode

---@shape ge_tts__Json_DecodeOptions
---@field encodeArrayLength nil | boolean @Default false. When true, array lengths are encoded as the zeroth element. Thus an empty array can be discerned from an empty table.
---@field nullIdentification nil | boolean @Default true. When true, null values in an array/object are represented by JSON.null() rather than being omitted.

---@shape ge_tts__Json_DecodeAsyncOptions : ge_tts__Json_DecodeOptions
---@field onCompletion fun(data: ge_tts__JsonValue): void
---@field onError fun(message: string): void
---@field charactersPerChunk nil | number @Default 2048 (2 KiB)
---@field framesBetweenChunks nil | number @Default 1

---@type ge_tts__Json_DecodeOptions
local defaultDecodeOptions = {
    encodeArrayLength = false,
    nullIdentification = true,
}

--- Sets the default decoding options used by decode and decodeAsync when called with options omitted.
---@param decodeOptions ge_tts__Json_DecodeOptions
function Json.setDefaultDecodeOptions(decodeOptions)
    defaultDecodeOptions = decodeOptions
end

--- Parses JSON in a pseudo-async fashion using co-operative multi-tasking (i.e. coroutines).
---
--- The parser will only do a limited amount of work each frame before handing off processing back to TTS, thus we
--- don't freeze the game when parsing large JSON.
---
--- Return value is a function that can be called to cancel decoding if it is yet to complete.
---@param json string
---@param options ge_tts__Json_DecodeAsyncOptions
---@return fun(): void
function Json.decodeAsync(json, options)
    local cancelled = false

    options = TableUtils.merge(--[[---@type ge_tts__Json_DecodeAsyncOptions]] defaultDecodeOptions, options)

    Coroutine.start(function()
        ---@type __ge_tts__JsonNode[]
        local stack = {}

        ---@type nil | __ge_tts__JsonNode
        local currentNode

        ---@type ge_tts__JsonValue
        local result

        ---@param value ge_tts__JsonValue
        local function addValue(value)
            if currentNode then
                local nodeType = (--[[---@not nil]] currentNode)[1]

                if value == nil and options.nullIdentification then
                    value = Json.null()
                end

                if nodeType == NODE_KEY then
                    local key = (--[[---@type __ge_tts__JsonKeyNode]] currentNode)[2]

                    local parentNode = --[[---@type __ge_tts__JsonObjectNode]] table.remove(stack)
                    local parentObject = parentNode[2]
                    parentObject[key] = value

                    currentNode = parentNode
                elseif nodeType == NODE_ARRAY then
                    local arrayNode = --[[---@type __ge_tts__JsonArrayNode]] currentNode

                    local array = arrayNode[2]
                    arrayNode[3] = arrayNode[3] + 1 -- Update length
                    array[arrayNode[3]] = value
                end
            else
                result = value
            end
        end

        local handler = {
            startobject = function()
                if currentNode then
                    table.insert(stack, --[[---@not nil]] currentNode)
                end

                currentNode = {NODE_OBJECT , {}}
            end,
            ---@param key string
            key = function(key)
                table.insert(stack, --[[---@not nil]] currentNode)
                currentNode = {NODE_KEY, key}
            end,
            endobject = function()
                local objectNode = (--[[---@type __ge_tts__JsonObjectNode]] currentNode)
                currentNode = table.remove(stack)
                addValue(objectNode[2])
            end,
            startarray = function()
                if currentNode then
                    table.insert(stack, --[[---@not nil]] currentNode)
                end

                currentNode = {NODE_ARRAY , {}, 0}
            end,
            endarray = function()
                local objectNode = (--[[---@type __ge_tts__JsonArrayNode]] currentNode)
                local array = objectNode[2]
                currentNode = table.remove(stack)

                if options.encodeArrayLength then
                    array[0] = objectNode[3]
                end

                addValue(array)
            end,
            string = addValue,
            number = addValue,
            boolean = addValue,
            null = function()
                addValue(nil)
            end,
        }

        ---@type number
        local charactersPerChunk = 0

        if options.charactersPerChunk then
            charactersPerChunk = --[[---@not nil]] options.charactersPerChunk
        end

        if charactersPerChunk <= 0 then
            charactersPerChunk = 2048
        end

        ---@type number
        local framesBetweenChunks

        if options.framesBetweenChunks and framesBetweenChunks > 0 then
            framesBetweenChunks = --[[---@not nil]] options.framesBetweenChunks
        else
            framesBetweenChunks = 1
        end

        local offset = 1
        local length = #json

        local function feed()
            local characterCount = math.min(length - offset + 1, charactersPerChunk)

            if characterCount == 0 or cancelled then
                return nil
            end

            Coroutine.yieldFrames(framesBetweenChunks, function(message)
                if not cancelled then
                    options.onError(message)
                end
            end)

            local nextOffset = offset + characterCount
            local substring = json:sub(offset, nextOffset - 1)
            offset = nextOffset
            return substring
        end

        local parser = --[[---@type {run: fun(): void}]] LunaJsonSax.newparser(feed, handler)
        parser.run()

        if not cancelled then
            options.onCompletion(result)
        end
    end)

    return function()
        cancelled = true
    end
end

local decode = LunaJsonDecoder()

---@overload fun(json: string): ge_tts__JsonValue
---@param json string
---@param options nil | ge_tts__Json_DecodeOptions
---@return ge_tts__JsonValue
function Json.decode(json, options)
    local decodeOptions = TableUtils.merge(defaultDecodeOptions, --[[---@not nil]] options or {})
    local nullValue = decodeOptions.nullIdentification and Json.null() or nil
    return decode(json, 0, nullValue, decodeOptions.encodeArrayLength or false)
end

local encode = LunaJsonEncoder()

---@param json ge_tts__JsonValue
---@return string
function Json.encode(value)
    return encode(value, Json.null())
end

--- Fills gaps (up to the specified length) in sparseArray with Json.null(), then returns it.
---@generic T
---@generic N : number
---@param sparseArray table<N, nil | T>
---@param length number
---@return (T | ge_tts__JsonNull)[]
function Json.nullFillSparseArray(sparseArray, length)
    for i = 1, length do
        if type((--[[---@type T[] ]] sparseArray)[i]) == 'nil' then
            (--[[---@type (T | ge_tts__JsonNull)[] ]] sparseArray)[i] = Json.null()
        end
    end

    return --[[---@type (T | ge_tts__JsonNull)[] ]] sparseArray
end

return Json

end)
__bundle_register("ge_tts.lunajson.sax", function(require, _LOADED, __bundle_register, __bundle_modules)
local setmetatable, tonumber, tostring =
      setmetatable, tonumber, tostring
local floor, inf =
      math.floor, math.huge
local mininteger, tointeger =
      math.mininteger or nil, math.tointeger or nil
local byte, char, find, gsub, match, sub =
      string.byte, string.char, string.find, string.gsub, string.match, string.sub

local function _parse_error(pos, errmsg)
	error("parse error at " .. pos .. ": " .. errmsg, 2)
end

local f_str_ctrl_pat = '[^\32-\255]'
local type, unpack = type, table.unpack or unpack

local _ENV = nil


local function nop() end

local function newparser(src, saxtbl)
	local json, jsonnxt, rec_depth
	local jsonlen, pos, acc = 0, 1, 0

	-- `f` is the temporary for dispatcher[c] and
	-- the dummy for the first return value of `find`
	local dispatcher, f

	-- initialize
	if type(src) == 'string' then
		json = src
		jsonlen = #json
		jsonnxt = function()
			json = ''
			jsonlen = 0
			jsonnxt = nop
		end
	else
		jsonnxt = function()
			acc = acc + jsonlen
			pos = 1
			repeat
				json = src()
				if not json then
					json = ''
					jsonlen = 0
					jsonnxt = nop
					return
				end
				jsonlen = #json
			until jsonlen > 0
		end
		jsonnxt()
	end

	local sax_startobject = saxtbl.startobject or nop
	local sax_key = saxtbl.key or nop
	local sax_endobject = saxtbl.endobject or nop
	local sax_startarray = saxtbl.startarray or nop
	local sax_endarray = saxtbl.endarray or nop
	local sax_string = saxtbl.string or nop
	local sax_number = saxtbl.number or nop
	local sax_boolean = saxtbl.boolean or nop
	local sax_null = saxtbl.null or nop

	--[[
		Helper
	--]]
	local function tryc()
		local c = byte(json, pos)
		if not c then
			jsonnxt()
			c = byte(json, pos)
		end
		return c
	end

	local function parse_error(errmsg)
		return _parse_error(acc + pos, errmsg)
	end

	local function tellc()
		return tryc() or parse_error("unexpected termination")
	end

	local function spaces()  -- skip spaces and prepare the next char
		while true do
			pos = match(json, '^[ \n\r\t]*()', pos)
			if pos <= jsonlen then
				return
			end
			if jsonlen == 0 then
				parse_error("unexpected termination")
			end
			jsonnxt()
		end
	end

	--[[
		Invalid
	--]]
	local function f_err()
		parse_error('invalid value')
	end

	--[[
		Constants
	--]]
	-- fallback slow constants parser
	local function generic_constant(target, targetlen, ret, sax_f)
		for i = 1, targetlen do
			local c = tellc()
			if byte(target, i) ~= c then
				parse_error("invalid char")
			end
			pos = pos+1
		end
		return sax_f(ret)
	end

	-- null
	local function f_nul()
		if sub(json, pos, pos+2) == 'ull' then
			pos = pos+3
			return sax_null(nil)
		end
		return generic_constant('ull', 3, nil, sax_null)
	end

	-- false
	local function f_fls()
		if sub(json, pos, pos+3) == 'alse' then
			pos = pos+4
			return sax_boolean(false)
		end
		return generic_constant('alse', 4, false, sax_boolean)
	end

	-- true
	local function f_tru()
		if sub(json, pos, pos+2) == 'rue' then
			pos = pos+3
			return sax_boolean(true)
		end
		return generic_constant('rue', 3, true, sax_boolean)
	end

	--[[
		Numbers
		Conceptually, the longest prefix that matches to `[-+.0-9A-Za-z]+` (in regexp)
		is captured as a number and its conformance to the JSON spec is checked.
	--]]
	-- deal with non-standard locales
	local radixmark = match(tostring(0.5), '[^0-9]')
	local fixedtonumber = tonumber
	if radixmark ~= '.' then
		if find(radixmark, '%W') then
			radixmark = '%' .. radixmark
		end
		fixedtonumber = function(s)
			return tonumber(gsub(s, '.', radixmark))
		end
	end

	local function number_error()
		return parse_error('invalid number')
	end

	-- fallback slow parser
	local function generic_number(mns)
		local buf = {}
		local i = 1
		local is_int = true

		local c = byte(json, pos)
		pos = pos+1

		local function nxt()
			buf[i] = c
			i = i+1
			c = tryc()
			pos = pos+1
		end

		if c == 0x30 then
			nxt()
			if c and 0x30 <= c and c < 0x3A then
				number_error()
			end
		else
			repeat nxt() until not (c and 0x30 <= c and c < 0x3A)
		end
		if c == 0x2E then
			is_int = false
			nxt()
			if not (c and 0x30 <= c and c < 0x3A) then
				number_error()
			end
			repeat nxt() until not (c and 0x30 <= c and c < 0x3A)
		end
		if c == 0x45 or c == 0x65 then
			is_int = false
			nxt()
			if c == 0x2B or c == 0x2D then
				nxt()
			end
			if not (c and 0x30 <= c and c < 0x3A) then
				number_error()
			end
			repeat nxt() until not (c and 0x30 <= c and c < 0x3A)
		end
		if c and (0x41 <= c and c <= 0x5B or
		          0x61 <= c and c <= 0x7B or
		          c == 0x2B or c == 0x2D or c == 0x2E) then
			number_error()
		end
		pos = pos-1

		local num = char(unpack(buf))
		num = fixedtonumber(num)
		if mns then
			num = -num
			if num == mininteger and is_int then
				num = mininteger
			end
		end
		return sax_number(num)
	end

	-- `0(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_zro(mns)
		local num, c = match(json, '^(%.?[0-9]*)([-+.A-Za-z]?)', pos)  -- skipping 0

		if num == '' then
			if pos > jsonlen then
				pos = pos - 1
				return generic_number(mns)
			end
			if c == '' then
				if mns then
					return sax_number(-0.0)
				end
				return sax_number(0)
			end

			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
				if c == '' then
					pos = pos + #num
					if pos > jsonlen then
						pos = pos - #num - 1
						return generic_number(mns)
					end
					if mns then
						return sax_number(-0.0)
					end
					return sax_number(0.0)
				end
			end
			pos = pos-1
			return generic_number(mns)
		end

		if byte(num) ~= 0x2E or byte(num, -1) == 0x2E then
			pos = pos-1
			return generic_number(mns)
		end

		if c ~= '' then
			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			end
			if c ~= '' then
				pos = pos-1
				return generic_number(mns)
			end
		end

		pos = pos + #num
		if pos > jsonlen then
			pos = pos - #num - 1
			return generic_number(mns)
		end
		c = fixedtonumber(num)

		if mns then
			c = -c
		end
		return sax_number(c)
	end

	-- `[1-9][0-9]*(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_num(mns)
		pos = pos-1
		local num, c = match(json, '^([0-9]+%.?[0-9]*)([-+.A-Za-z]?)', pos)
		if byte(num, -1) == 0x2E then  -- error if ended with period
			return generic_number(mns)
		end

		if c ~= '' then
			if c ~= 'e' and c ~= 'E' then
				return generic_number(mns)
			end
			num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			if not num or c ~= '' then
				return generic_number(mns)
			end
		end

		pos = pos + #num
		if pos > jsonlen then
			pos = pos - #num
			return generic_number(mns)
		end
		c = fixedtonumber(num)

		if mns then
			c = -c
			if c == mininteger and not find(num, '[^0-9]') then
				c = mininteger
			end
		end
		return sax_number(c)
	end

	-- skip minus sign
	local function f_mns()
		local c = byte(json, pos) or tellc()
		if c then
			pos = pos+1
			if c > 0x30 then
				if c < 0x3A then
					return f_num(true)
				end
			else
				if c > 0x2F then
					return f_zro(true)
				end
			end
		end
		parse_error("invalid number")
	end

	--[[
		Strings
	--]]
	local f_str_hextbl = {
		0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7,
		0x8, 0x9, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF,
		__index = function()
			return inf
		end
	}
	setmetatable(f_str_hextbl, f_str_hextbl)

	local f_str_escapetbl = {
		['"']  = '"',
		['\\'] = '\\',
		['/']  = '/',
		['b']  = '\b',
		['f']  = '\f',
		['n']  = '\n',
		['r']  = '\r',
		['t']  = '\t',
		__index = function()
			parse_error("invalid escape sequence")
		end
	}
	setmetatable(f_str_escapetbl, f_str_escapetbl)

	local function surrogate_first_error()
		return parse_error("1st surrogate pair byte not continued by 2nd")
	end

	local f_str_surrogate_prev = 0
	local function f_str_subst(ch, ucode)
		if ch == 'u' then
			local c1, c2, c3, c4, rest = byte(ucode, 1, 5)
			ucode = f_str_hextbl[c1-47] * 0x1000 +
			        f_str_hextbl[c2-47] * 0x100 +
			        f_str_hextbl[c3-47] * 0x10 +
			        f_str_hextbl[c4-47]
			if ucode ~= inf then
				if ucode < 0x80 then  -- 1byte
					if rest then
						return char(ucode, rest)
					end
					return char(ucode)
				elseif ucode < 0x800 then  -- 2bytes
					c1 = floor(ucode / 0x40)
					c2 = ucode - c1 * 0x40
					c1 = c1 + 0xC0
					c2 = c2 + 0x80
					if rest then
						return char(c1, c2, rest)
					end
					return char(c1, c2)
				elseif ucode < 0xD800 or 0xE000 <= ucode then  -- 3bytes
					c1 = floor(ucode / 0x1000)
					ucode = ucode - c1 * 0x1000
					c2 = floor(ucode / 0x40)
					c3 = ucode - c2 * 0x40
					c1 = c1 + 0xE0
					c2 = c2 + 0x80
					c3 = c3 + 0x80
					if rest then
						return char(c1, c2, c3, rest)
					end
					return char(c1, c2, c3)
				elseif 0xD800 <= ucode and ucode < 0xDC00 then  -- surrogate pair 1st
					if f_str_surrogate_prev == 0 then
						f_str_surrogate_prev = ucode
						if not rest then
							return ''
						end
						surrogate_first_error()
					end
					f_str_surrogate_prev = 0
					surrogate_first_error()
				else  -- surrogate pair 2nd
					if f_str_surrogate_prev ~= 0 then
						ucode = 0x10000 +
						        (f_str_surrogate_prev - 0xD800) * 0x400 +
						        (ucode - 0xDC00)
						f_str_surrogate_prev = 0
						c1 = floor(ucode / 0x40000)
						ucode = ucode - c1 * 0x40000
						c2 = floor(ucode / 0x1000)
						ucode = ucode - c2 * 0x1000
						c3 = floor(ucode / 0x40)
						c4 = ucode - c3 * 0x40
						c1 = c1 + 0xF0
						c2 = c2 + 0x80
						c3 = c3 + 0x80
						c4 = c4 + 0x80
						if rest then
							return char(c1, c2, c3, c4, rest)
						end
						return char(c1, c2, c3, c4)
					end
					parse_error("2nd surrogate pair byte appeared without 1st")
				end
			end
			parse_error("invalid unicode codepoint literal")
		end
		if f_str_surrogate_prev ~= 0 then
			f_str_surrogate_prev = 0
			surrogate_first_error()
		end
		return f_str_escapetbl[ch] .. ucode
	end

	local function f_str(iskey)
		local pos2 = pos
		local newpos
		local str = ''
		local bs
		while true do
			while true do  -- search '\' or '"'
				newpos = find(json, '[\\"]', pos2)
				if newpos then
					break
				end
				str = str .. sub(json, pos, jsonlen)
				if pos2 == jsonlen+2 then
					pos2 = 2
				else
					pos2 = 1
				end
				jsonnxt()
				if jsonlen == 0 then
					parse_error("unterminated string")
				end
			end
			if byte(json, newpos) == 0x22 then  -- break if '"'
				break
			end
			pos2 = newpos+2  -- skip '\<char>'
			bs = true  -- mark the existence of a backslash
		end
		str = str .. sub(json, pos, newpos-1)
		pos = newpos+1

		if find(str, f_str_ctrl_pat) then
			parse_error("unescaped control string")
		end
		if bs then  -- a backslash exists
			-- We need to grab 4 characters after the escape char,
			-- for encoding unicode codepoint to UTF-8.
			-- As we need to ensure that every first surrogate pair byte is
			-- immediately followed by second one, we grab upto 5 characters and
			-- check the last for this purpose.
			str = gsub(str, '\\(.)([^\\]?[^\\]?[^\\]?[^\\]?[^\\]?)', f_str_subst)
			if f_str_surrogate_prev ~= 0 then
				f_str_surrogate_prev = 0
				parse_error("1st surrogate pair byte not continued by 2nd")
			end
		end

		if iskey then
			return sax_key(str)
		end
		return sax_string(str)
	end

	--[[
		Arrays, Objects
	--]]
	-- arrays
	local function f_ary()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			parse_error('too deeply nested json (> 1000)')
		end
		sax_startarray()

		spaces()
		if byte(json, pos) == 0x5D then  -- check closing bracket ']' which means the array empty
			pos = pos+1
		else
			local newpos
			while true do
				f = dispatcher[byte(json, pos)]  -- parse value
				pos = pos+1
				f()
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)  -- check comma
				if newpos then
					pos = newpos
				else
					newpos = match(json, '^[ \n\r\t]*%]()', pos)  -- check closing bracket
					if newpos then
						pos = newpos
						break
					end
					spaces()  -- since the current chunk can be ended, skip spaces toward following chunks
					local c = byte(json, pos)
					pos = pos+1
					if c == 0x2C then  -- check comma again
						spaces()
					elseif c == 0x5D then  -- check closing bracket again
						break
					else
						parse_error("no closing bracket of an array")
					end
				end
				if pos > jsonlen then
					spaces()
				end
			end
		end

		rec_depth = rec_depth - 1
		return sax_endarray()
	end

	-- objects
	local function f_obj()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			parse_error('too deeply nested json (> 1000)')
		end
		sax_startobject()

		spaces()
		if byte(json, pos) == 0x7D then  -- check closing bracket '}' which means the object empty
			pos = pos+1
		else
			local newpos
			while true do
				if byte(json, pos) ~= 0x22 then
					parse_error("not key")
				end
				pos = pos+1
				f_str(true)  -- parse key
				newpos = match(json, '^[ \n\r\t]*:[ \n\r\t]*()', pos)  -- check colon
				if newpos then
					pos = newpos
				else
					spaces()  -- read spaces through chunks
					if byte(json, pos) ~= 0x3A then  -- check colon again
						parse_error("no colon after a key")
					end
					pos = pos+1
					spaces()
				end
				if pos > jsonlen then
					spaces()
				end
				f = dispatcher[byte(json, pos)]
				pos = pos+1
				f()  -- parse value
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)  -- check comma
				if newpos then
					pos = newpos
				else
					newpos = match(json, '^[ \n\r\t]*}()', pos)  -- check closing bracket
					if newpos then
						pos = newpos
						break
					end
					spaces()  -- read spaces through chunks
					local c = byte(json, pos)
					pos = pos+1
					if c == 0x2C then  -- check comma again
						spaces()
					elseif c == 0x7D then  -- check closing bracket again
						break
					else
						parse_error("no closing bracket of an object")
					end
				end
				if pos > jsonlen then
					spaces()
				end
			end
		end

		rec_depth = rec_depth - 1
		return sax_endobject()
	end

	--[[
		The jump table to dispatch a parser for a value,
		indexed by the code of the value's first char.
		Key should be non-nil.
	--]]
	dispatcher = { [0] =
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_str, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_mns, f_err, f_err,
		f_zro, f_num, f_num, f_num, f_num, f_num, f_num, f_num,
		f_num, f_num, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_ary, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_fls, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_nul, f_err,
		f_err, f_err, f_err, f_err, f_tru, f_err, f_err, f_err,
		f_err, f_err, f_err, f_obj, f_err, f_err, f_err, f_err,
	}

	--[[
		public funcitons
	--]]
	local function run()
		rec_depth = 0
		spaces()
		f = dispatcher[byte(json, pos)]
		pos = pos+1
		f()
	end

	local function read(n)
		if n < 0 then
			error("the argument must be non-negative")
		end
		local pos2 = (pos-1) + n
		local str = sub(json, pos, pos2)
		while pos2 > jsonlen and jsonlen ~= 0 do
			jsonnxt()
			pos2 = pos2 - (jsonlen - (pos-1))
			str = str .. sub(json, pos, pos2)
		end
		if jsonlen ~= 0 then
			pos = pos2+1
		end
		return str
	end

	local function tellpos()
		return acc + pos
	end

	return {
		run = run,
		tryc = tryc,
		read = read,
		tellpos = tellpos,
	}
end

return {
	newparser = newparser
}

end)
__bundle_register("ge_tts.lunajson.encoder", function(require, _LOADED, __bundle_register, __bundle_modules)
local error = error
local byte, find, format, gsub, match = string.byte, string.find, string.format,  string.gsub, string.match
local concat = table.concat
local tostring = tostring
local rawget, pairs, type = rawget, pairs, type
local setmetatable = setmetatable
local huge, tiny = 1/0, -1/0

local f_string_esc_pat = '[^ -!#-[%]^-\255]'
local _ENV = nil


local function newencoder()
	local v, nullv
	local i, builder, visited

	local function f_tostring(v)
		builder[i] = tostring(v)
		i = i+1
	end

	local radixmark = match(tostring(0.5), '[^0-9]')
	local delimmark = match(tostring(12345.12345), '[^0-9' .. radixmark .. ']')
	if radixmark == '.' then
		radixmark = nil
	end

	local radixordelim
	if radixmark or delimmark then
		radixordelim = true
		if radixmark and find(radixmark, '%W') then
			radixmark = '%' .. radixmark
		end
		if delimmark and find(delimmark, '%W') then
			delimmark = '%' .. delimmark
		end
	end

	local f_number = function(n)
		if tiny < n and n < huge then
			local s = format("%.17g", n)
			if radixordelim then
				if delimmark then
					s = gsub(s, delimmark, '')
				end
				if radixmark then
					s = gsub(s, radixmark, '.')
				end
			end
			builder[i] = s
			i = i+1
			return
		end
		error('invalid number')
	end

	local doencode

	local f_string_subst = {
		['"'] = '\\"',
		['\\'] = '\\\\',
		['\b'] = '\\b',
		['\f'] = '\\f',
		['\n'] = '\\n',
		['\r'] = '\\r',
		['\t'] = '\\t',
		__index = function(_, c)
			return format('\\u00%02X', byte(c))
		end
	}
	setmetatable(f_string_subst, f_string_subst)

	local function f_string(s)
		builder[i] = '"'
		if find(s, f_string_esc_pat) then
			s = gsub(s, f_string_esc_pat, f_string_subst)
		end
		builder[i+1] = s
		builder[i+2] = '"'
		i = i+3
	end

	local function f_table(o)
		if visited[o] then
			error("loop detected")
		end
		visited[o] = true

		local tmp = o[0]
		if type(tmp) == 'number' then -- arraylen available
			builder[i] = '['
			i = i+1
			for j = 1, tmp do
				doencode(o[j])
				builder[i] = ','
				i = i+1
			end
			if tmp > 0 then
				i = i-1
			end
			builder[i] = ']'

		else
			tmp = rawget(o, 1)
			if tmp ~= nil then -- detected as array
				builder[i] = '['
				i = i+1
				local j = 2
				repeat
					doencode(tmp)
					tmp = o[j]
					if tmp == nil then
						break
					end
					j = j+1
					builder[i] = ','
					i = i+1
				until false
				builder[i] = ']'

			else -- detected as object
				builder[i] = '{'
				i = i+1
				local tmp = i
				for k, v in pairs(o) do
					if type(k) ~= 'string' then
						error('non-string key: ' .. tostring(k) .. ' (' .. type(k) .. ')')
					end
					f_string(k)
					builder[i] = ':'
					i = i+1
					doencode(v)
					builder[i] = ','
					i = i+1
				end
				if i > tmp then
					i = i-1
				end
				builder[i] = '}'
			end
		end

		i = i+1
		visited[o] = nil
	end

	local dispatcher = {
		boolean = f_tostring,
		number = f_number,
		string = f_string,
		table = f_table,
		__index = function()
			error("invalid type value")
		end
	}
	setmetatable(dispatcher, dispatcher)

	function doencode(v)
		if v == nullv then
			builder[i] = 'null'
			i = i+1
			return
		end
		return dispatcher[type(v)](v)
	end

	local function encode(v_, nullv_)
		v, nullv = v_, nullv_
		i, builder, visited = 1, {}, {}

		doencode(v)
		return concat(builder)
	end

	return encode
end

return newencoder

end)
__bundle_register("ge_tts.lunajson.decoder", function(require, _LOADED, __bundle_register, __bundle_modules)
local setmetatable, tonumber, tostring =
      setmetatable, tonumber, tostring
local floor, inf =
      math.floor, math.huge
local mininteger, tointeger =
      math.mininteger or nil, math.tointeger or nil
local byte, char, find, gsub, match, sub =
      string.byte, string.char, string.find, string.gsub, string.match, string.sub

local function _decode_error(pos, errmsg)
	error("parse error at " .. pos .. ": " .. errmsg, 2)
end

local f_str_ctrl_pat = '[^\32-\255]'
local _ENV = nil


local function newdecoder()
	local json, pos, nullv, arraylen, rec_depth

	-- `f` is the temporary for dispatcher[c] and
	-- the dummy for the first return value of `find`
	local dispatcher, f

	--[[
		Helper
	--]]
	local function decode_error(errmsg)
		return _decode_error(pos, errmsg)
	end

	--[[
		Invalid
	--]]
	local function f_err()
		decode_error('invalid value')
	end

	--[[
		Constants
	--]]
	-- null
	local function f_nul()
		if sub(json, pos, pos+2) == 'ull' then
			pos = pos+3
			return nullv
		end
		decode_error('invalid value')
	end

	-- false
	local function f_fls()
		if sub(json, pos, pos+3) == 'alse' then
			pos = pos+4
			return false
		end
		decode_error('invalid value')
	end

	-- true
	local function f_tru()
		if sub(json, pos, pos+2) == 'rue' then
			pos = pos+3
			return true
		end
		decode_error('invalid value')
	end

	--[[
		Numbers
		Conceptually, the longest prefix that matches to `[-+.0-9A-Za-z]+` (in regexp)
		is captured as a number and its conformance to the JSON spec is checked.
	--]]
	-- deal with non-standard locales
	local radixmark = match(tostring(0.5), '[^0-9]')
	local fixedtonumber = tonumber
	if radixmark ~= '.' then
		if find(radixmark, '%W') then
			radixmark = '%' .. radixmark
		end
		fixedtonumber = function(s)
			return tonumber(gsub(s, '.', radixmark))
		end
	end

	local function number_error()
		return decode_error('invalid number')
	end

	-- `0(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_zro(mns)
		local num, c = match(json, '^(%.?[0-9]*)([-+.A-Za-z]?)', pos)  -- skipping 0

		if num == '' then
			if c == '' then
				if mns then
					return -0.0
				end
				return 0
			end

			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
				if c == '' then
					pos = pos + #num
					if mns then
						return -0.0
					end
					return 0.0
				end
			end
			number_error()
		end

		if byte(num) ~= 0x2E or byte(num, -1) == 0x2E then
			number_error()
		end

		if c ~= '' then
			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			end
			if c ~= '' then
				number_error()
			end
		end

		pos = pos + #num
		c = fixedtonumber(num)

		if mns then
			c = -c
		end
		return c
	end

	-- `[1-9][0-9]*(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_num(mns)
		pos = pos-1
		local num, c = match(json, '^([0-9]+%.?[0-9]*)([-+.A-Za-z]?)', pos)
		if byte(num, -1) == 0x2E then  -- error if ended with period
			number_error()
		end

		if c ~= '' then
			if c ~= 'e' and c ~= 'E' then
				number_error()
			end
			num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			if not num or c ~= '' then
				number_error()
			end
		end

		pos = pos + #num
		c = fixedtonumber(num)

		if mns then
			c = -c
			if c == mininteger and not find(num, '[^0-9]') then
				c = mininteger
			end
		end
		return c
	end

	-- skip minus sign
	local function f_mns()
		local c = byte(json, pos)
		if c then
			pos = pos+1
			if c > 0x30 then
				if c < 0x3A then
					return f_num(true)
				end
			else
				if c > 0x2F then
					return f_zro(true)
				end
			end
		end
		decode_error('invalid number')
	end

	--[[
		Strings
	--]]
	local f_str_hextbl = {
		0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7,
		0x8, 0x9, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF,
		__index = function()
			return inf
		end
	}
	setmetatable(f_str_hextbl, f_str_hextbl)

	local f_str_escapetbl = {
		['"']  = '"',
		['\\'] = '\\',
		['/']  = '/',
		['b']  = '\b',
		['f']  = '\f',
		['n']  = '\n',
		['r']  = '\r',
		['t']  = '\t',
		__index = function()
			decode_error("invalid escape sequence")
		end
	}
	setmetatable(f_str_escapetbl, f_str_escapetbl)

	local function surrogate_first_error()
		return decode_error("1st surrogate pair byte not continued by 2nd")
	end

	local f_str_surrogate_prev = 0
	local function f_str_subst(ch, ucode)
		if ch == 'u' then
			local c1, c2, c3, c4, rest = byte(ucode, 1, 5)
			ucode = f_str_hextbl[c1-47] * 0x1000 +
			        f_str_hextbl[c2-47] * 0x100 +
			        f_str_hextbl[c3-47] * 0x10 +
			        f_str_hextbl[c4-47]
			if ucode ~= inf then
				if ucode < 0x80 then  -- 1byte
					if rest then
						return char(ucode, rest)
					end
					return char(ucode)
				elseif ucode < 0x800 then  -- 2bytes
					c1 = floor(ucode / 0x40)
					c2 = ucode - c1 * 0x40
					c1 = c1 + 0xC0
					c2 = c2 + 0x80
					if rest then
						return char(c1, c2, rest)
					end
					return char(c1, c2)
				elseif ucode < 0xD800 or 0xE000 <= ucode then  -- 3bytes
					c1 = floor(ucode / 0x1000)
					ucode = ucode - c1 * 0x1000
					c2 = floor(ucode / 0x40)
					c3 = ucode - c2 * 0x40
					c1 = c1 + 0xE0
					c2 = c2 + 0x80
					c3 = c3 + 0x80
					if rest then
						return char(c1, c2, c3, rest)
					end
					return char(c1, c2, c3)
				elseif 0xD800 <= ucode and ucode < 0xDC00 then  -- surrogate pair 1st
					if f_str_surrogate_prev == 0 then
						f_str_surrogate_prev = ucode
						if not rest then
							return ''
						end
						surrogate_first_error()
					end
					f_str_surrogate_prev = 0
					surrogate_first_error()
				else  -- surrogate pair 2nd
					if f_str_surrogate_prev ~= 0 then
						ucode = 0x10000 +
						        (f_str_surrogate_prev - 0xD800) * 0x400 +
						        (ucode - 0xDC00)
						f_str_surrogate_prev = 0
						c1 = floor(ucode / 0x40000)
						ucode = ucode - c1 * 0x40000
						c2 = floor(ucode / 0x1000)
						ucode = ucode - c2 * 0x1000
						c3 = floor(ucode / 0x40)
						c4 = ucode - c3 * 0x40
						c1 = c1 + 0xF0
						c2 = c2 + 0x80
						c3 = c3 + 0x80
						c4 = c4 + 0x80
						if rest then
							return char(c1, c2, c3, c4, rest)
						end
						return char(c1, c2, c3, c4)
					end
					decode_error("2nd surrogate pair byte appeared without 1st")
				end
			end
			decode_error("invalid unicode codepoint literal")
		end
		if f_str_surrogate_prev ~= 0 then
			f_str_surrogate_prev = 0
			surrogate_first_error()
		end
		return f_str_escapetbl[ch] .. ucode
	end

	-- caching interpreted keys for speed
	local f_str_keycache = setmetatable({}, {__mode="v"})

	local function f_str(iskey)
		local newpos = pos
		local tmppos, c1, c2
		repeat
			newpos = find(json, '"', newpos, true)  -- search '"'
			if not newpos then
				decode_error("unterminated string")
			end
			tmppos = newpos-1
			newpos = newpos+1
			c1, c2 = byte(json, tmppos-1, tmppos)
			if c2 == 0x5C and c1 == 0x5C then  -- skip preceding '\\'s
				repeat
					tmppos = tmppos-2
					c1, c2 = byte(json, tmppos-1, tmppos)
				until c2 ~= 0x5C or c1 ~= 0x5C
				tmppos = newpos-2
			end
		until c2 ~= 0x5C  -- leave if '"' is not preceded by '\'

		local str = sub(json, pos, tmppos)
		pos = newpos

		if iskey then  -- check key cache
			tmppos = f_str_keycache[str]  -- reuse tmppos for cache key/val
			if tmppos then
				return tmppos
			end
			tmppos = str
		end

		if find(str, f_str_ctrl_pat) then
			decode_error("unescaped control string")
		end
		if find(str, '\\', 1, true) then  -- check whether a backslash exists
			-- We need to grab 4 characters after the escape char,
			-- for encoding unicode codepoint to UTF-8.
			-- As we need to ensure that every first surrogate pair byte is
			-- immediately followed by second one, we grab upto 5 characters and
			-- check the last for this purpose.
			str = gsub(str, '\\(.)([^\\]?[^\\]?[^\\]?[^\\]?[^\\]?)', f_str_subst)
			if f_str_surrogate_prev ~= 0 then
				f_str_surrogate_prev = 0
				decode_error("1st surrogate pair byte not continued by 2nd")
			end
		end
		if iskey then  -- commit key cache
			f_str_keycache[tmppos] = str
		end
		return str
	end

	--[[
		Arrays, Objects
	--]]
	-- array
	local function f_ary()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			decode_error('too deeply nested json (> 1000)')
		end
		local ary = {}

		pos = match(json, '^[ \n\r\t]*()', pos)

		local i = 0
		if byte(json, pos) == 0x5D then  -- check closing bracket ']' which means the array empty
			pos = pos+1
		else
			local newpos = pos
			repeat
				i = i+1
				f = dispatcher[byte(json,newpos)]  -- parse value
				pos = newpos+1
				ary[i] = f()
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)  -- check comma
			until not newpos

			newpos = match(json, '^[ \n\r\t]*%]()', pos)  -- check closing bracket
			if not newpos then
				decode_error("no closing bracket of an array")
			end
			pos = newpos
		end

		if arraylen then -- commit the length of the array if `arraylen` is set
			ary[0] = i
		end
		rec_depth = rec_depth - 1
		return ary
	end

	-- objects
	local function f_obj()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			decode_error('too deeply nested json (> 1000)')
		end
		local obj = {}

		pos = match(json, '^[ \n\r\t]*()', pos)
		if byte(json, pos) == 0x7D then  -- check closing bracket '}' which means the object empty
			pos = pos+1
		else
			local newpos = pos

			repeat
				if byte(json, newpos) ~= 0x22 then  -- check '"'
					decode_error("not key")
				end
				pos = newpos+1
				local key = f_str(true)  -- parse key

				-- optimized for compact json
				-- c1, c2 == ':', <the first char of the value> or
				-- c1, c2, c3 == ':', ' ', <the first char of the value>
				f = f_err
				local c1, c2, c3 = byte(json, pos, pos+3)
				if c1 == 0x3A then
					if c2 ~= 0x20 then
						f = dispatcher[c2]
						newpos = pos+2
					else
						f = dispatcher[c3]
						newpos = pos+3
					end
				end
				if f == f_err then  -- read a colon and arbitrary number of spaces
					newpos = match(json, '^[ \n\r\t]*:[ \n\r\t]*()', pos)
					if not newpos then
						decode_error("no colon after a key")
					end
					f = dispatcher[byte(json, newpos)]
					newpos = newpos+1
				end
				pos = newpos
				obj[key] = f()  -- parse value
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)
			until not newpos

			newpos = match(json, '^[ \n\r\t]*}()', pos)
			if not newpos then
				decode_error("no closing bracket of an object")
			end
			pos = newpos
		end

		rec_depth = rec_depth - 1
		return obj
	end

	--[[
		The jump table to dispatch a parser for a value,
		indexed by the code of the value's first char.
		Nil key means the end of json.
	--]]
	dispatcher = { [0] =
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_str, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_mns, f_err, f_err,
		f_zro, f_num, f_num, f_num, f_num, f_num, f_num, f_num,
		f_num, f_num, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_ary, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_fls, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_nul, f_err,
		f_err, f_err, f_err, f_err, f_tru, f_err, f_err, f_err,
		f_err, f_err, f_err, f_obj, f_err, f_err, f_err, f_err,
		__index = function()
			decode_error("unexpected termination")
		end
	}
	setmetatable(dispatcher, dispatcher)

	--[[
		run decoder
	--]]
	local function decode(json_, pos_, nullv_, arraylen_)
		json, pos, nullv, arraylen = json_, pos_, nullv_, arraylen_
		rec_depth = 0

		pos = match(json, '^[ \n\r\t]*()', pos)

		f = dispatcher[byte(json, pos)]
		pos = pos+1
		local v = f()

		if pos_ then
			return v, pos
		else
			f, pos = find(json, '^[ \n\r\t]*', pos)
			if pos ~= #json then
				decode_error('json ended')
			end
			return v
		end
	end

	return decode
end

return newdecoder

end)
__bundle_register("ge_tts.Coroutine", function(require, _LOADED, __bundle_register, __bundle_modules)
---@class ge_tts__Coroutine
local Coroutine = {}

---@param co thread
---@param onError nil | fun(message: string): void
local function resumeWithErrorHandling(co, onError)
    local result, message = coroutine.resume(co)

    if not result then
        if onError then
            (--[[---@not nil]] onError)(message)
        else
            error(message)
        end
    end
end

--- Yields from the current coroutine. Resumes once a condition is met or an optional timeout is reached.
---@overload fun(condition: fun(): boolean): true
---@overload fun(condition: (fun(): boolean), timeout: number): boolean
---@param condition fun(): boolean @Return true when the current coroutine should be resumed.
---@param timeout nil | number @Timeout in seconds (optional).
---@param onError nil | fun(message: string): void @A handler for any errors raised by the current coroutine after it has been resumed.
---@return boolean @True if the condition was met, or false if the (optional) timeout was reached.
function Coroutine.yieldCondition(condition, timeout, onError)
    local co = coroutine.running()

    ---@type nil | boolean
    local conditionMet

    local resume = function()
        conditionMet = true
        resumeWithErrorHandling(co, onError)
    end

    if timeout then
        Wait.condition(resume, condition, --[[---@not nil]] timeout, function()
            conditionMet = false
            resumeWithErrorHandling(co, onError)
        end)
    else
        Wait.condition(resume, condition)
    end

    coroutine.yield()

    if conditionMet == nil then
        error("Coroutine.yieldCondition(): attempt to resume before Wait was completed!")
    end

    return --[[---@not nil]] conditionMet
end

--- Yields from the current coroutine, which will later be resumed after the specified number of frames have passed.
---@overload fun(frames: number): void
---@param frames number
---@param onError nil | fun(message: string): void @A handler for any errors raised by the current coroutine after it has been resumed.
function Coroutine.yieldFrames(frames, onError)
    local co = coroutine.running()

    ---@type boolean
    local done

    Wait.frames(function()
        done = true
        resumeWithErrorHandling(co, onError)
    end, frames)

    coroutine.yield()

    if not done then
        error("Coroutine.yieldFrames(): attempt to resume before Wait was completed!")
    end
end

--- Yields from the current coroutine, which will later be resumed after the specified number of seconds have passed.
---@overload fun(seconds: number): void
---@param seconds number
---@param onError nil | fun(message: string): void @A handler for any errors raised by the current coroutine after it has been resumed.
function Coroutine.yieldSeconds(seconds, onError)
    local co = coroutine.running()

    ---@type boolean
    local done

    Wait.time(function()
        done = true
        resumeWithErrorHandling(co, onError)
    end, seconds)

    coroutine.yield()

    if not done then
        error("Coroutine.yieldSeconds(): attempt to resume before Wait was completed!")
    end
end

--- Creates a co-routine from the specified function, and immediately starts it.
---@param func fun
---@return boolean, any...
function Coroutine.start(func)
    return coroutine.resume(coroutine.create(func))
end

return Coroutine

end)
__bundle_register("ge_tts.GlobalPatches", function(require, _LOADED, __bundle_register, __bundle_modules)
-- From time to time there are bugs in TTS' APIs that we're able to fix/patch in a non-intrusive fashion.

-- Lua Color indexing fix, see: https://github.com/Berserk-Games/Tabletop-Simulator-Lua-Classes/pull/1

---@type {__index: fun(c: any, k: any): any}
local colorMetatable = getmetatable(Color)
local originalColorIndex = colorMetatable.__index

colorMetatable.__index = function(c, k)
    if type(k) ~= 'string' then
        return nil
    end

    return originalColorIndex(c, k)
end

end)
__bundle_register("ge_tts.Logger", function(require, _LOADED, __bundle_register, __bundle_modules)
---@class ge_tts__Logger

---@class ge_tts__static_Logger
---@overload fun(): ge_tts__Logger
local Logger = {}

Logger.ERROR = 1
Logger.WARNING = 2
Logger.INFO = 3
Logger.DEBUG = 4
Logger.VERBOSE = 5

---@alias ge_tts__Logger_LogLevel 1 | 2 | 3 | 4 | 5

---@type table<ge_tts__Logger_LogLevel, string>
local levelPrefixes = {
    [Logger.ERROR] = 'ERROR: ',
    [Logger.WARNING] = 'WARNING: ',
    [Logger.INFO] = '',
    [Logger.DEBUG] = '',
    [Logger.VERBOSE] = '',
}

---@type ge_tts__Logger_LogLevel
local defaultLogLevel = Logger.DEBUG

setmetatable(Logger, {
    __call = function()
        local self = --[[---@type ge_tts__Logger]] {}

        ---@type ge_tts__Logger_LogLevel
        local filterLevel = Logger.INFO

        ---@return ge_tts__Logger_LogLevel
        function self.getFilterLevel()
            return filterLevel
        end

        ---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
        function self.setFilterLevel(level)
            filterLevel = level
        end

        ---@param message string
        ---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
        function self.log(message, level)
            level = level or defaultLogLevel
            if level <= filterLevel then
                print(levelPrefixes[level] .. message)
            end
        end

        ---
        ---If value is false, logs message at level Logger.ERROR and then calls Lua's in-built error(message).
        ---
        ---@param value any
        ---@param message string
        function self.assert(value, message)
            if not value then
                self.log(message, Logger.ERROR)
                error(message, 2)
            end
        end

        return self
    end
})

local defaultLogger = Logger()

---@param logger ge_tts__Logger
function Logger.setDefaultLogger(logger)
    defaultLogger = logger
end

function Logger.getDefaultLogger()
    return defaultLogger
end

---
---When calling log() without specifying a log level, messages will log at the provided log level.
---
---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
function Logger.setDefaultLogLevel(level)
    defaultLogLevel = level
end

---
---Returns the default log level.
---
---@return ge_tts__Logger_LogLevel
function Logger.getDefaultLogLevel()
    return defaultLogLevel
end

---
---Logs a message at the specified log level. If level is omitted, the default log level will be used.
---
---@overload fun(message: string): void
---@param message string
---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
function Logger.log(message, level)
    level = level or defaultLogLevel
    defaultLogger.log(message, level)
end

---
---If value is false, logs message at level Logger.ERROR using the default logger, and then calls Lua's error(message).
---
---@param value any
---@param message string
function Logger.assert(value, message)
    if not value then
        defaultLogger.log(message, Logger.ERROR)
        error(message, 2)
    end
end

return Logger

end)
__bundle_register("ge_tts.Base64", function(require, _LOADED, __bundle_register, __bundle_modules)
-- Base64 implementation originally based on https://github.com/iskolbin/lbase64 (public domain),
-- but modified for simplicity, TTS and to work with number[] buffers, rather than strings.

local TableUtils = require("ge_tts.TableUtils")

---@class ge_tts__Base64
local Base64 = {}

local extract = bit32.extract

local PAD_KEY = 64

---@overload fun(char62: string, char63: string): table<number, number>
---@overload fun(char62: string): table<number, number>
---@overload fun(): table<number, number>
---@param char62 string
---@param char63 string
---@param charPad string
---@return table<number, number>
function Base64.encodingMap(char62, char63, charPad)
    ---@type table<number, number>
    local encodingTable = {}

    for b64code, char in pairs({
        [0] = 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J',
        'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y',
        'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n',
        'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2',
        '3', '4', '5', '6', '7', '8', '9', char62 or '+', char63 or '/', charPad or '='
    }) do
        encodingTable[b64code] = char:byte()
    end

    return encodingTable
end

---@overload fun(char62: string, char63: string): table<number, number>
---@overload fun(char62: string): table<number, number>
---@overload fun(): table<number, number>
---@param char62 string
---@param char63 string
---@param charPad string
---@return table<number, number>
function Base64.decodingMap(char62, char63, charPad)
    return TableUtils.invert(Base64.encodingMap(char62, char63, charPad))
end

local DEFAULT_ENCODING_MAP = Base64.encodingMap()
local DEFAULT_DECODING_MAP = Base64.decodingMap()

---@overload fun(buffer: number[], pad: boolean): string
---@overload fun(buffer: number[]): string
---@param buffer number[]
---@param pad boolean
---@param map table<number, number>
---@return string
function Base64.encode(buffer, pad, map)
    pad = pad == nil or pad
    map = map or DEFAULT_ENCODING_MAP

    ---@type string[]
    local components = {}
    local index = 1
    local length = #buffer
    local lastComponentSize = length % 3

    for offset = 1, length - lastComponentSize, 3 do
        local a, b, c = --[[---@not nil, nil, nil]] table.unpack(buffer, offset, offset + 2)
        local v = a * 0x10000 + b * 0x100 + c

        components[index] = string.char(map[extract(v, 18, 6)], map[extract(v, 12, 6)], map[extract(v, 6, 6)], map[extract(v, 0, 6)])
        index = index + 1
    end

    if lastComponentSize == 2 then
        local a, b = --[[---@not nil, nil]] table.unpack(buffer, length - 1, length)
        local v = a * 0x10000 + b * 0x100

        components[index] = string.char(map[extract(v, 18, 6)], map[extract(v, 12, 6)], map[extract(v, 6, 6)]) .. (pad and string.char(map[PAD_KEY]) or '')
    elseif lastComponentSize == 1 then
        local v = buffer[length] * 0x10000

        components[index] = string.char(map[extract(v, 18, 6)], map[extract(v, 12, 6)]) .. (pad and string.char(map[PAD_KEY], map[PAD_KEY]) or '')
    end

    return table.concat(components)
end

---@overload fun(b64: string): number[]
---@param b64 string
---@param map table<number, number>
---@return number[]
function Base64.decode(b64, map)
    map = map or DEFAULT_DECODING_MAP

    ---@type number[]
    local buffer = {}
    local offset = 1

    local length = #b64

    if map[--[[---@not nil]] b64:sub(-2, -2):byte()] == PAD_KEY then
        length = length - 2
    elseif map[--[[---@not nil]] b64:sub(-1, -1):byte()] == PAD_KEY then
        length = length - 1
    end

    local lastBlockSize = length % 4
    local fullBlockEnd = length - lastBlockSize

    for i = 1, fullBlockEnd, 4 do
        local a, b, c, d = --[[---@not nil, nil, nil, nil]] b64:byte(i, i + 3)

        local v = map[a] * 0x40000 + map[b] * 0x1000 + map[c] * 0x40 + map[d]

        buffer[offset] = extract(v, 16, 8)
        buffer[offset + 1] = extract(v, 8, 8)
        buffer[offset + 2] = extract(v, 0, 8)

        offset = offset + 3
    end


    if lastBlockSize == 3 then
        local a, b, c = --[[---@not nil, nil, nil]] b64:byte(fullBlockEnd + 1, fullBlockEnd + 3)
        local v = map[a] * 0x40000 + map[b] * 0x1000 + map[c] * 0x40

        buffer[offset] = extract(v, 16, 8)
        buffer[offset + 1] = extract(v, 8, 8)
    elseif lastBlockSize == 2 then
        local a, b = --[[---@not nil, nil]] b64:byte(fullBlockEnd + 1, fullBlockEnd + 2)
        local v = map[a] * 0x40000 + map[b] * 0x1000

        buffer[offset] = extract(v, 16, 8)
    end

    return buffer
end

return Base64

end)
return __bundle_require("__root")
end)
__bundle_register("ge_tts.TableUtils", function(require, _LOADED, __bundle_register, __bundle_modules)
-- This module operates on tables that contain only positive consecutive integer keys starting at 1 (i.e. a plain array), as well as tables which contain no
-- array component. Behavior is undefined for tables that contain a key for [1] as well as non-consecutive integer or non-integer keys.

---@class ge_tts__TableUtils
local TableUtils = {}

--- Returns true if `tab` contains an entry at index 1. That being the case, this module will assume `tab` only contains sequential positive integer keys.
---@overload fun<V>(tab: V[]): true
---@overload fun<V>(tab: table<boolean, V>): false
---@overload fun<V>(tab: table<string, V>): false
---@overload fun<V>(tab: table<table, V>): false
---@overload fun<V>(tab: table<userdata, V>): false
---@param tab table
---@return boolean
function TableUtils.isArray(tab)
    return tab[1] ~= nil or type(tab[0]) == 'number'
end

---@overload fun<V, MappedV>(tab: V[], func: fun(value: V, key: number): MappedV): MappedV[]
---@generic K, V, MappedV
---@param tab table<K, V>
---@param func fun(value: V, key: K): MappedV
---@return table<K, MappedV>
function TableUtils.map(tab, func)
    ---@type table<K, MappedV>
    local mapped = {}

    if TableUtils.isArray(tab) then
        for i, v in ipairs(--[[---@type V[] ]] tab) do
            mapped[--[[---@type K]] i] = func(v, --[[---@type K]] i)
        end
    else
        for k, v in pairs(tab) do
            mapped[k] = func(v, k)
        end
    end

    return mapped
end

---@generic K, V
---@param tab table<K, V>
---@return table<V, K>
function TableUtils.invert(tab)
    ---@type table<V, K>
    local inverted = {}

    for k, v in pairs(tab) do
        inverted[v] = k
    end

    return inverted
end

---@generic K, V, RemappedK
---@param tab table<K, V>
---@param func fun(value: V, key: K): RemappedK
---@return table<RemappedK, V>
function TableUtils.remap(tab, func)
    local remapped = {}

    for k, v in pairs(tab) do
        remapped[func(v, k)] = v
    end

    return remapped
end

---@overload fun<V>(arr: V[], func: fun(value: V, index: number): boolean): V[]
---@generic K, V
---@param tab table<K, V>
---@param func fun(value: V, key: K): any
---@return table<K, V>
function TableUtils.select(tab, func)
    ---@type table<K, V>
    local selected = {}

    if TableUtils.isArray(tab) then
        local arr = tab
        for i, v in ipairs(--[[---@type V[] ]] arr) do
            if func(v, --[[---@type K]] i) then
                table.insert(--[[---@type V[] ]] selected, v)
            end
        end
    else
        for k, v in pairs(tab) do
            if func(v, k) then
                selected[k] = v
            end
        end
    end

    return selected
end

---@overload fun<V>(arr: V[], func: fun(value: V, index: number): boolean): V[]
---@generic K, V
---@param tab table<K, V>
---@param func fun(value: V, key: K): boolean
---@return table<K, V>
function TableUtils.reject(tab, func)
    return TableUtils.select(tab, function(v, k) return not func(v, k) end)
end

---@overload fun<R, K, V: R>(tab: table<K, V>, func: fun(memo: R, value: V, key: K): R): R
---@generic K, V, R
---@param tab table<K, V>
---@param initial R
---@param func fun(memo: R, value: V, key: K): R
---@return R
function TableUtils.reduce(tab, initial, func)
    local memo = func and initial or next(tab)
    local reducer = func or initial

    ---@type K
    local initialK

    if not func then
        initialK = --[[---@type K]] memo
    end

    for k, v in next, tab, initialK do
        memo = reducer(memo, v, k)
    end

    return memo
end

---@generic K, V
---@param tab table<K, V>
---@param value any
---@return nil | K
function TableUtils.find(tab, value)
    if TableUtils.isArray(tab) then
        for i, v in ipairs(--[[---@type any[] ]] tab) do
            if v == value then
                return --[[---@type K]] i
            end
        end
    else
        for k, v in pairs(tab) do
            if v == value then
                return k
            end
        end
    end

    return nil
end

---@generic K, V
---@param tab table<K, V>
---@param func fun(value: V, key: K): boolean
---@return nil | V, nil | K
function TableUtils.detect(tab, func)
    if TableUtils.isArray(tab) then
        for i, v in ipairs(--[[---@type V[] ]] tab) do
            if func(v, --[[---@type K]] i) then
                return v, --[[---@type K]] i
            end
        end
    else
        for k, v in pairs(tab) do
            if func(v, k) then
                return v, k
            end
        end
    end

    return nil, nil
end

---@overload fun<T>(tab: T): T
---@generic T
---@param tab T
---@param recursive boolean
---@return T
function TableUtils.copy(tab, recursive)
    ---@type table
    local copied = {}

    for k, v in pairs(--[[---@type table]] tab) do
        copied[k] = (recursive and type(v) == 'table' and
            TableUtils.copy(--[[---@type table]] v, true)
        ) or v
    end

    return --[[---@type T]] copied
end

---@generic K, V
---@param tab table
---@vararg table
function TableUtils.inject(tab, ...)
    local otherTables = { ... }

    for _, t in ipairs(otherTables) do
        if TableUtils.isArray(tab) then
            for _, v in ipairs(--[[---@type any[] ]] t) do
                table.insert(--[[---@type any[] ]] tab, v)
            end
        else
            for k, v in pairs(t) do
                tab[k] = v
            end
        end
    end
end

---@overload fun<T>(...: T): T
---@vararg table
---@return table
function TableUtils.merge(...)
    local merged = {}
    TableUtils.inject(merged, ...)
    return merged
end

---@generic V
---@param tab V[][]
---@return V[]
function TableUtils.flatten(tab)
    ---@type V[]
    local flattened = {}

    for _, subTable in ipairs(tab) do
        for _, v in ipairs(subTable) do
            table.insert(flattened, v)
        end
    end

    return flattened
end

---@generic K, V
---@param tab table<K, V>
---@return K[]
function TableUtils.keys(tab)
    ---@type K[]
    local keys = {}

    for k, _ in pairs(tab) do
        table.insert(keys, k)
    end

    return keys
end

---@generic K, V
---@param tab table<K, V>
---@return V[]
function TableUtils.values(tab)
    ---@type V[]
    local values = {}

    for _, v in pairs(tab) do
        table.insert(values, v)
    end

    return values
end

---@param tab table
---@return number
function TableUtils.count(tab)
    local count = 0

    for _, _ in pairs(tab) do
        count = count + 1
    end

    return count
end

---@generic V
---@param arr V[]
---@return V[]
function TableUtils.reverse(arr)
    local reversed = {}

    if TableUtils.isArray(arr) then
        for i = #arr, 1, -1 do
            table.insert(reversed, arr[i])
        end
    end

    return reversed
end

---@overload fun<T>(arr: V[], start: number): V[]
---@generic V
---@param arr V[]
---@param start number
---@param finish number
---@return V[]
function TableUtils.range(arr, start, finish)
    local range = {}

    if TableUtils.isArray(arr) then
        finish = finish and math.min(finish, #arr) or #arr

        for i = start, finish do
            table.insert(range, arr[i])
        end
    end

    return range
end

---@generic V
---@param arr V[]
---@return V[]
function TableUtils.unique(arr)
    local unique = {}

    for _, value in ipairs(arr) do
        if not TableUtils.find(unique, value) then
            table.insert(unique, value)
        end
    end

    return unique
end

local TYPE_STRINGIFIERS = {
    ['nil'] = function(_) return 'nil' end,
    boolean = function(v) return tostring(v) end,
    number = function(v) return tostring(v) end,
    string = function(v) return "'" .. v .. "'" end,
    userdata = function(_) return 'userdata' end,
    ['function'] = function(_) return 'function' end,
    thread = function(_) return 'thread' end,
    table = function(v) return tostring(v) end,
}

---@overload fun(tab: table): string
---@overload fun(tab: table, recursive: boolean): string
---@param tab table
---@param recursive boolean
---@param depth number
---@return string
function TableUtils.dump(tab, recursive, depth)
    depth = depth or 1

    local indentation = string.rep('  ', depth)
    local str = '{'

    ---@type table<any, boolean>
    local ordered_keys = {}

    for i, v in ipairs(--[[---@type any[] ]] tab) do
        ordered_keys[i] = true
        str = str .. '\n' .. indentation .. '[' .. i .. '] = '

        if recursive and type(v) == 'table' then
            str = str .. TableUtils.dump(v, true, depth + 1) .. ','
        else
            local a = TYPE_STRINGIFIERS['nil']
            str = str .. TYPE_STRINGIFIERS[type(v)](v) .. ','
        end
    end

    for k, v in pairs(tab) do
        if not ordered_keys[k] then
            str = str .. '\n' .. indentation .. '[' .. TYPE_STRINGIFIERS[type(k)](k) .. '] = '

            if recursive and type(v) == 'table' then
                str = str .. TableUtils.dump(v, true, depth + 1) .. ','
            else
                str = str .. TYPE_STRINGIFIERS[type(v)](v) .. ','
            end
        end
    end

    str = str .. '\n' .. string.rep('  ', depth - 1) .. '}'

    return str
end

return TableUtils

end)
__bundle_register("ge_tts.lunajson.sax", function(require, _LOADED, __bundle_register, __bundle_modules)
local setmetatable, tonumber, tostring =
      setmetatable, tonumber, tostring
local floor, inf =
      math.floor, math.huge
local mininteger, tointeger =
      math.mininteger or nil, math.tointeger or nil
local byte, char, find, gsub, match, sub =
      string.byte, string.char, string.find, string.gsub, string.match, string.sub

local function _parse_error(pos, errmsg)
	error("parse error at " .. pos .. ": " .. errmsg, 2)
end

local f_str_ctrl_pat = '[^\32-\255]'
local type, unpack = type, table.unpack or unpack

local _ENV = nil


local function nop() end

local function newparser(src, saxtbl)
	local json, jsonnxt, rec_depth
	local jsonlen, pos, acc = 0, 1, 0

	-- `f` is the temporary for dispatcher[c] and
	-- the dummy for the first return value of `find`
	local dispatcher, f

	-- initialize
	if type(src) == 'string' then
		json = src
		jsonlen = #json
		jsonnxt = function()
			json = ''
			jsonlen = 0
			jsonnxt = nop
		end
	else
		jsonnxt = function()
			acc = acc + jsonlen
			pos = 1
			repeat
				json = src()
				if not json then
					json = ''
					jsonlen = 0
					jsonnxt = nop
					return
				end
				jsonlen = #json
			until jsonlen > 0
		end
		jsonnxt()
	end

	local sax_startobject = saxtbl.startobject or nop
	local sax_key = saxtbl.key or nop
	local sax_endobject = saxtbl.endobject or nop
	local sax_startarray = saxtbl.startarray or nop
	local sax_endarray = saxtbl.endarray or nop
	local sax_string = saxtbl.string or nop
	local sax_number = saxtbl.number or nop
	local sax_boolean = saxtbl.boolean or nop
	local sax_null = saxtbl.null or nop

	--[[
		Helper
	--]]
	local function tryc()
		local c = byte(json, pos)
		if not c then
			jsonnxt()
			c = byte(json, pos)
		end
		return c
	end

	local function parse_error(errmsg)
		return _parse_error(acc + pos, errmsg)
	end

	local function tellc()
		return tryc() or parse_error("unexpected termination")
	end

	local function spaces()  -- skip spaces and prepare the next char
		while true do
			pos = match(json, '^[ \n\r\t]*()', pos)
			if pos <= jsonlen then
				return
			end
			if jsonlen == 0 then
				parse_error("unexpected termination")
			end
			jsonnxt()
		end
	end

	--[[
		Invalid
	--]]
	local function f_err()
		parse_error('invalid value')
	end

	--[[
		Constants
	--]]
	-- fallback slow constants parser
	local function generic_constant(target, targetlen, ret, sax_f)
		for i = 1, targetlen do
			local c = tellc()
			if byte(target, i) ~= c then
				parse_error("invalid char")
			end
			pos = pos+1
		end
		return sax_f(ret)
	end

	-- null
	local function f_nul()
		if sub(json, pos, pos+2) == 'ull' then
			pos = pos+3
			return sax_null(nil)
		end
		return generic_constant('ull', 3, nil, sax_null)
	end

	-- false
	local function f_fls()
		if sub(json, pos, pos+3) == 'alse' then
			pos = pos+4
			return sax_boolean(false)
		end
		return generic_constant('alse', 4, false, sax_boolean)
	end

	-- true
	local function f_tru()
		if sub(json, pos, pos+2) == 'rue' then
			pos = pos+3
			return sax_boolean(true)
		end
		return generic_constant('rue', 3, true, sax_boolean)
	end

	--[[
		Numbers
		Conceptually, the longest prefix that matches to `[-+.0-9A-Za-z]+` (in regexp)
		is captured as a number and its conformance to the JSON spec is checked.
	--]]
	-- deal with non-standard locales
	local radixmark = match(tostring(0.5), '[^0-9]')
	local fixedtonumber = tonumber
	if radixmark ~= '.' then
		if find(radixmark, '%W') then
			radixmark = '%' .. radixmark
		end
		fixedtonumber = function(s)
			return tonumber(gsub(s, '.', radixmark))
		end
	end

	local function number_error()
		return parse_error('invalid number')
	end

	-- fallback slow parser
	local function generic_number(mns)
		local buf = {}
		local i = 1
		local is_int = true

		local c = byte(json, pos)
		pos = pos+1

		local function nxt()
			buf[i] = c
			i = i+1
			c = tryc()
			pos = pos+1
		end

		if c == 0x30 then
			nxt()
			if c and 0x30 <= c and c < 0x3A then
				number_error()
			end
		else
			repeat nxt() until not (c and 0x30 <= c and c < 0x3A)
		end
		if c == 0x2E then
			is_int = false
			nxt()
			if not (c and 0x30 <= c and c < 0x3A) then
				number_error()
			end
			repeat nxt() until not (c and 0x30 <= c and c < 0x3A)
		end
		if c == 0x45 or c == 0x65 then
			is_int = false
			nxt()
			if c == 0x2B or c == 0x2D then
				nxt()
			end
			if not (c and 0x30 <= c and c < 0x3A) then
				number_error()
			end
			repeat nxt() until not (c and 0x30 <= c and c < 0x3A)
		end
		if c and (0x41 <= c and c <= 0x5B or
		          0x61 <= c and c <= 0x7B or
		          c == 0x2B or c == 0x2D or c == 0x2E) then
			number_error()
		end
		pos = pos-1

		local num = char(unpack(buf))
		num = fixedtonumber(num)
		if mns then
			num = -num
			if num == mininteger and is_int then
				num = mininteger
			end
		end
		return sax_number(num)
	end

	-- `0(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_zro(mns)
		local num, c = match(json, '^(%.?[0-9]*)([-+.A-Za-z]?)', pos)  -- skipping 0

		if num == '' then
			if pos > jsonlen then
				pos = pos - 1
				return generic_number(mns)
			end
			if c == '' then
				if mns then
					return sax_number(-0.0)
				end
				return sax_number(0)
			end

			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
				if c == '' then
					pos = pos + #num
					if pos > jsonlen then
						pos = pos - #num - 1
						return generic_number(mns)
					end
					if mns then
						return sax_number(-0.0)
					end
					return sax_number(0.0)
				end
			end
			pos = pos-1
			return generic_number(mns)
		end

		if byte(num) ~= 0x2E or byte(num, -1) == 0x2E then
			pos = pos-1
			return generic_number(mns)
		end

		if c ~= '' then
			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			end
			if c ~= '' then
				pos = pos-1
				return generic_number(mns)
			end
		end

		pos = pos + #num
		if pos > jsonlen then
			pos = pos - #num - 1
			return generic_number(mns)
		end
		c = fixedtonumber(num)

		if mns then
			c = -c
		end
		return sax_number(c)
	end

	-- `[1-9][0-9]*(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_num(mns)
		pos = pos-1
		local num, c = match(json, '^([0-9]+%.?[0-9]*)([-+.A-Za-z]?)', pos)
		if byte(num, -1) == 0x2E then  -- error if ended with period
			return generic_number(mns)
		end

		if c ~= '' then
			if c ~= 'e' and c ~= 'E' then
				return generic_number(mns)
			end
			num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			if not num or c ~= '' then
				return generic_number(mns)
			end
		end

		pos = pos + #num
		if pos > jsonlen then
			pos = pos - #num
			return generic_number(mns)
		end
		c = fixedtonumber(num)

		if mns then
			c = -c
			if c == mininteger and not find(num, '[^0-9]') then
				c = mininteger
			end
		end
		return sax_number(c)
	end

	-- skip minus sign
	local function f_mns()
		local c = byte(json, pos) or tellc()
		if c then
			pos = pos+1
			if c > 0x30 then
				if c < 0x3A then
					return f_num(true)
				end
			else
				if c > 0x2F then
					return f_zro(true)
				end
			end
		end
		parse_error("invalid number")
	end

	--[[
		Strings
	--]]
	local f_str_hextbl = {
		0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7,
		0x8, 0x9, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF,
		__index = function()
			return inf
		end
	}
	setmetatable(f_str_hextbl, f_str_hextbl)

	local f_str_escapetbl = {
		['"']  = '"',
		['\\'] = '\\',
		['/']  = '/',
		['b']  = '\b',
		['f']  = '\f',
		['n']  = '\n',
		['r']  = '\r',
		['t']  = '\t',
		__index = function()
			parse_error("invalid escape sequence")
		end
	}
	setmetatable(f_str_escapetbl, f_str_escapetbl)

	local function surrogate_first_error()
		return parse_error("1st surrogate pair byte not continued by 2nd")
	end

	local f_str_surrogate_prev = 0
	local function f_str_subst(ch, ucode)
		if ch == 'u' then
			local c1, c2, c3, c4, rest = byte(ucode, 1, 5)
			ucode = f_str_hextbl[c1-47] * 0x1000 +
			        f_str_hextbl[c2-47] * 0x100 +
			        f_str_hextbl[c3-47] * 0x10 +
			        f_str_hextbl[c4-47]
			if ucode ~= inf then
				if ucode < 0x80 then  -- 1byte
					if rest then
						return char(ucode, rest)
					end
					return char(ucode)
				elseif ucode < 0x800 then  -- 2bytes
					c1 = floor(ucode / 0x40)
					c2 = ucode - c1 * 0x40
					c1 = c1 + 0xC0
					c2 = c2 + 0x80
					if rest then
						return char(c1, c2, rest)
					end
					return char(c1, c2)
				elseif ucode < 0xD800 or 0xE000 <= ucode then  -- 3bytes
					c1 = floor(ucode / 0x1000)
					ucode = ucode - c1 * 0x1000
					c2 = floor(ucode / 0x40)
					c3 = ucode - c2 * 0x40
					c1 = c1 + 0xE0
					c2 = c2 + 0x80
					c3 = c3 + 0x80
					if rest then
						return char(c1, c2, c3, rest)
					end
					return char(c1, c2, c3)
				elseif 0xD800 <= ucode and ucode < 0xDC00 then  -- surrogate pair 1st
					if f_str_surrogate_prev == 0 then
						f_str_surrogate_prev = ucode
						if not rest then
							return ''
						end
						surrogate_first_error()
					end
					f_str_surrogate_prev = 0
					surrogate_first_error()
				else  -- surrogate pair 2nd
					if f_str_surrogate_prev ~= 0 then
						ucode = 0x10000 +
						        (f_str_surrogate_prev - 0xD800) * 0x400 +
						        (ucode - 0xDC00)
						f_str_surrogate_prev = 0
						c1 = floor(ucode / 0x40000)
						ucode = ucode - c1 * 0x40000
						c2 = floor(ucode / 0x1000)
						ucode = ucode - c2 * 0x1000
						c3 = floor(ucode / 0x40)
						c4 = ucode - c3 * 0x40
						c1 = c1 + 0xF0
						c2 = c2 + 0x80
						c3 = c3 + 0x80
						c4 = c4 + 0x80
						if rest then
							return char(c1, c2, c3, c4, rest)
						end
						return char(c1, c2, c3, c4)
					end
					parse_error("2nd surrogate pair byte appeared without 1st")
				end
			end
			parse_error("invalid unicode codepoint literal")
		end
		if f_str_surrogate_prev ~= 0 then
			f_str_surrogate_prev = 0
			surrogate_first_error()
		end
		return f_str_escapetbl[ch] .. ucode
	end

	local function f_str(iskey)
		local pos2 = pos
		local newpos
		local str = ''
		local bs
		while true do
			while true do  -- search '\' or '"'
				newpos = find(json, '[\\"]', pos2)
				if newpos then
					break
				end
				str = str .. sub(json, pos, jsonlen)
				if pos2 == jsonlen+2 then
					pos2 = 2
				else
					pos2 = 1
				end
				jsonnxt()
				if jsonlen == 0 then
					parse_error("unterminated string")
				end
			end
			if byte(json, newpos) == 0x22 then  -- break if '"'
				break
			end
			pos2 = newpos+2  -- skip '\<char>'
			bs = true  -- mark the existence of a backslash
		end
		str = str .. sub(json, pos, newpos-1)
		pos = newpos+1

		if find(str, f_str_ctrl_pat) then
			parse_error("unescaped control string")
		end
		if bs then  -- a backslash exists
			-- We need to grab 4 characters after the escape char,
			-- for encoding unicode codepoint to UTF-8.
			-- As we need to ensure that every first surrogate pair byte is
			-- immediately followed by second one, we grab upto 5 characters and
			-- check the last for this purpose.
			str = gsub(str, '\\(.)([^\\]?[^\\]?[^\\]?[^\\]?[^\\]?)', f_str_subst)
			if f_str_surrogate_prev ~= 0 then
				f_str_surrogate_prev = 0
				parse_error("1st surrogate pair byte not continued by 2nd")
			end
		end

		if iskey then
			return sax_key(str)
		end
		return sax_string(str)
	end

	--[[
		Arrays, Objects
	--]]
	-- arrays
	local function f_ary()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			parse_error('too deeply nested json (> 1000)')
		end
		sax_startarray()

		spaces()
		if byte(json, pos) == 0x5D then  -- check closing bracket ']' which means the array empty
			pos = pos+1
		else
			local newpos
			while true do
				f = dispatcher[byte(json, pos)]  -- parse value
				pos = pos+1
				f()
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)  -- check comma
				if newpos then
					pos = newpos
				else
					newpos = match(json, '^[ \n\r\t]*%]()', pos)  -- check closing bracket
					if newpos then
						pos = newpos
						break
					end
					spaces()  -- since the current chunk can be ended, skip spaces toward following chunks
					local c = byte(json, pos)
					pos = pos+1
					if c == 0x2C then  -- check comma again
						spaces()
					elseif c == 0x5D then  -- check closing bracket again
						break
					else
						parse_error("no closing bracket of an array")
					end
				end
				if pos > jsonlen then
					spaces()
				end
			end
		end

		rec_depth = rec_depth - 1
		return sax_endarray()
	end

	-- objects
	local function f_obj()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			parse_error('too deeply nested json (> 1000)')
		end
		sax_startobject()

		spaces()
		if byte(json, pos) == 0x7D then  -- check closing bracket '}' which means the object empty
			pos = pos+1
		else
			local newpos
			while true do
				if byte(json, pos) ~= 0x22 then
					parse_error("not key")
				end
				pos = pos+1
				f_str(true)  -- parse key
				newpos = match(json, '^[ \n\r\t]*:[ \n\r\t]*()', pos)  -- check colon
				if newpos then
					pos = newpos
				else
					spaces()  -- read spaces through chunks
					if byte(json, pos) ~= 0x3A then  -- check colon again
						parse_error("no colon after a key")
					end
					pos = pos+1
					spaces()
				end
				if pos > jsonlen then
					spaces()
				end
				f = dispatcher[byte(json, pos)]
				pos = pos+1
				f()  -- parse value
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)  -- check comma
				if newpos then
					pos = newpos
				else
					newpos = match(json, '^[ \n\r\t]*}()', pos)  -- check closing bracket
					if newpos then
						pos = newpos
						break
					end
					spaces()  -- read spaces through chunks
					local c = byte(json, pos)
					pos = pos+1
					if c == 0x2C then  -- check comma again
						spaces()
					elseif c == 0x7D then  -- check closing bracket again
						break
					else
						parse_error("no closing bracket of an object")
					end
				end
				if pos > jsonlen then
					spaces()
				end
			end
		end

		rec_depth = rec_depth - 1
		return sax_endobject()
	end

	--[[
		The jump table to dispatch a parser for a value,
		indexed by the code of the value's first char.
		Key should be non-nil.
	--]]
	dispatcher = { [0] =
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_str, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_mns, f_err, f_err,
		f_zro, f_num, f_num, f_num, f_num, f_num, f_num, f_num,
		f_num, f_num, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_ary, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_fls, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_nul, f_err,
		f_err, f_err, f_err, f_err, f_tru, f_err, f_err, f_err,
		f_err, f_err, f_err, f_obj, f_err, f_err, f_err, f_err,
	}

	--[[
		public funcitons
	--]]
	local function run()
		rec_depth = 0
		spaces()
		f = dispatcher[byte(json, pos)]
		pos = pos+1
		f()
	end

	local function read(n)
		if n < 0 then
			error("the argument must be non-negative")
		end
		local pos2 = (pos-1) + n
		local str = sub(json, pos, pos2)
		while pos2 > jsonlen and jsonlen ~= 0 do
			jsonnxt()
			pos2 = pos2 - (jsonlen - (pos-1))
			str = str .. sub(json, pos, pos2)
		end
		if jsonlen ~= 0 then
			pos = pos2+1
		end
		return str
	end

	local function tellpos()
		return acc + pos
	end

	return {
		run = run,
		tryc = tryc,
		read = read,
		tellpos = tellpos,
	}
end

return {
	newparser = newparser
}

end)
__bundle_register("ge_tts.lunajson.encoder", function(require, _LOADED, __bundle_register, __bundle_modules)
local error = error
local byte, find, format, gsub, match = string.byte, string.find, string.format,  string.gsub, string.match
local concat = table.concat
local tostring = tostring
local rawget, pairs, type = rawget, pairs, type
local setmetatable = setmetatable
local huge, tiny = 1/0, -1/0

local f_string_esc_pat = '[^ -!#-[%]^-\255]'
local _ENV = nil


local function newencoder()
	local v, nullv
	local i, builder, visited

	local function f_tostring(v)
		builder[i] = tostring(v)
		i = i+1
	end

	local radixmark = match(tostring(0.5), '[^0-9]')
	local delimmark = match(tostring(12345.12345), '[^0-9' .. radixmark .. ']')
	if radixmark == '.' then
		radixmark = nil
	end

	local radixordelim
	if radixmark or delimmark then
		radixordelim = true
		if radixmark and find(radixmark, '%W') then
			radixmark = '%' .. radixmark
		end
		if delimmark and find(delimmark, '%W') then
			delimmark = '%' .. delimmark
		end
	end

	local f_number = function(n)
		if tiny < n and n < huge then
			local s = format("%.17g", n)
			if radixordelim then
				if delimmark then
					s = gsub(s, delimmark, '')
				end
				if radixmark then
					s = gsub(s, radixmark, '.')
				end
			end
			builder[i] = s
			i = i+1
			return
		end
		error('invalid number')
	end

	local doencode

	local f_string_subst = {
		['"'] = '\\"',
		['\\'] = '\\\\',
		['\b'] = '\\b',
		['\f'] = '\\f',
		['\n'] = '\\n',
		['\r'] = '\\r',
		['\t'] = '\\t',
		__index = function(_, c)
			return format('\\u00%02X', byte(c))
		end
	}
	setmetatable(f_string_subst, f_string_subst)

	local function f_string(s)
		builder[i] = '"'
		if find(s, f_string_esc_pat) then
			s = gsub(s, f_string_esc_pat, f_string_subst)
		end
		builder[i+1] = s
		builder[i+2] = '"'
		i = i+3
	end

	local function f_table(o)
		if visited[o] then
			error("loop detected")
		end
		visited[o] = true

		local tmp = o[0]
		if type(tmp) == 'number' then -- arraylen available
			builder[i] = '['
			i = i+1
			for j = 1, tmp do
				doencode(o[j])
				builder[i] = ','
				i = i+1
			end
			if tmp > 0 then
				i = i-1
			end
			builder[i] = ']'

		else
			tmp = rawget(o, 1)
			if tmp ~= nil then -- detected as array
				builder[i] = '['
				i = i+1
				local j = 2
				repeat
					doencode(tmp)
					tmp = o[j]
					if tmp == nil then
						break
					end
					j = j+1
					builder[i] = ','
					i = i+1
				until false
				builder[i] = ']'

			else -- detected as object
				builder[i] = '{'
				i = i+1
				local tmp = i
				for k, v in pairs(o) do
					if type(k) ~= 'string' then
						error('non-string key: ' .. tostring(k) .. ' (' .. type(k) .. ')')
					end
					f_string(k)
					builder[i] = ':'
					i = i+1
					doencode(v)
					builder[i] = ','
					i = i+1
				end
				if i > tmp then
					i = i-1
				end
				builder[i] = '}'
			end
		end

		i = i+1
		visited[o] = nil
	end

	local dispatcher = {
		boolean = f_tostring,
		number = f_number,
		string = f_string,
		table = f_table,
		__index = function()
			error("invalid type value")
		end
	}
	setmetatable(dispatcher, dispatcher)

	function doencode(v)
		if v == nullv then
			builder[i] = 'null'
			i = i+1
			return
		end
		return dispatcher[type(v)](v)
	end

	local function encode(v_, nullv_)
		v, nullv = v_, nullv_
		i, builder, visited = 1, {}, {}

		doencode(v)
		return concat(builder)
	end

	return encode
end

return newencoder

end)
__bundle_register("ge_tts.lunajson.decoder", function(require, _LOADED, __bundle_register, __bundle_modules)
local setmetatable, tonumber, tostring =
      setmetatable, tonumber, tostring
local floor, inf =
      math.floor, math.huge
local mininteger, tointeger =
      math.mininteger or nil, math.tointeger or nil
local byte, char, find, gsub, match, sub =
      string.byte, string.char, string.find, string.gsub, string.match, string.sub

local function _decode_error(pos, errmsg)
	error("parse error at " .. pos .. ": " .. errmsg, 2)
end

local f_str_ctrl_pat = '[^\32-\255]'
local _ENV = nil


local function newdecoder()
	local json, pos, nullv, arraylen, rec_depth

	-- `f` is the temporary for dispatcher[c] and
	-- the dummy for the first return value of `find`
	local dispatcher, f

	--[[
		Helper
	--]]
	local function decode_error(errmsg)
		return _decode_error(pos, errmsg)
	end

	--[[
		Invalid
	--]]
	local function f_err()
		decode_error('invalid value')
	end

	--[[
		Constants
	--]]
	-- null
	local function f_nul()
		if sub(json, pos, pos+2) == 'ull' then
			pos = pos+3
			return nullv
		end
		decode_error('invalid value')
	end

	-- false
	local function f_fls()
		if sub(json, pos, pos+3) == 'alse' then
			pos = pos+4
			return false
		end
		decode_error('invalid value')
	end

	-- true
	local function f_tru()
		if sub(json, pos, pos+2) == 'rue' then
			pos = pos+3
			return true
		end
		decode_error('invalid value')
	end

	--[[
		Numbers
		Conceptually, the longest prefix that matches to `[-+.0-9A-Za-z]+` (in regexp)
		is captured as a number and its conformance to the JSON spec is checked.
	--]]
	-- deal with non-standard locales
	local radixmark = match(tostring(0.5), '[^0-9]')
	local fixedtonumber = tonumber
	if radixmark ~= '.' then
		if find(radixmark, '%W') then
			radixmark = '%' .. radixmark
		end
		fixedtonumber = function(s)
			return tonumber(gsub(s, '.', radixmark))
		end
	end

	local function number_error()
		return decode_error('invalid number')
	end

	-- `0(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_zro(mns)
		local num, c = match(json, '^(%.?[0-9]*)([-+.A-Za-z]?)', pos)  -- skipping 0

		if num == '' then
			if c == '' then
				if mns then
					return -0.0
				end
				return 0
			end

			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
				if c == '' then
					pos = pos + #num
					if mns then
						return -0.0
					end
					return 0.0
				end
			end
			number_error()
		end

		if byte(num) ~= 0x2E or byte(num, -1) == 0x2E then
			number_error()
		end

		if c ~= '' then
			if c == 'e' or c == 'E' then
				num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			end
			if c ~= '' then
				number_error()
			end
		end

		pos = pos + #num
		c = fixedtonumber(num)

		if mns then
			c = -c
		end
		return c
	end

	-- `[1-9][0-9]*(\.[0-9]*)?([eE][+-]?[0-9]*)?`
	local function f_num(mns)
		pos = pos-1
		local num, c = match(json, '^([0-9]+%.?[0-9]*)([-+.A-Za-z]?)', pos)
		if byte(num, -1) == 0x2E then  -- error if ended with period
			number_error()
		end

		if c ~= '' then
			if c ~= 'e' and c ~= 'E' then
				number_error()
			end
			num, c = match(json, '^([^eE]*[eE][-+]?[0-9]+)([-+.A-Za-z]?)', pos)
			if not num or c ~= '' then
				number_error()
			end
		end

		pos = pos + #num
		c = fixedtonumber(num)

		if mns then
			c = -c
			if c == mininteger and not find(num, '[^0-9]') then
				c = mininteger
			end
		end
		return c
	end

	-- skip minus sign
	local function f_mns()
		local c = byte(json, pos)
		if c then
			pos = pos+1
			if c > 0x30 then
				if c < 0x3A then
					return f_num(true)
				end
			else
				if c > 0x2F then
					return f_zro(true)
				end
			end
		end
		decode_error('invalid number')
	end

	--[[
		Strings
	--]]
	local f_str_hextbl = {
		0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7,
		0x8, 0x9, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, inf, inf, inf, inf, inf, inf, inf,
		inf, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF,
		__index = function()
			return inf
		end
	}
	setmetatable(f_str_hextbl, f_str_hextbl)

	local f_str_escapetbl = {
		['"']  = '"',
		['\\'] = '\\',
		['/']  = '/',
		['b']  = '\b',
		['f']  = '\f',
		['n']  = '\n',
		['r']  = '\r',
		['t']  = '\t',
		__index = function()
			decode_error("invalid escape sequence")
		end
	}
	setmetatable(f_str_escapetbl, f_str_escapetbl)

	local function surrogate_first_error()
		return decode_error("1st surrogate pair byte not continued by 2nd")
	end

	local f_str_surrogate_prev = 0
	local function f_str_subst(ch, ucode)
		if ch == 'u' then
			local c1, c2, c3, c4, rest = byte(ucode, 1, 5)
			ucode = f_str_hextbl[c1-47] * 0x1000 +
			        f_str_hextbl[c2-47] * 0x100 +
			        f_str_hextbl[c3-47] * 0x10 +
			        f_str_hextbl[c4-47]
			if ucode ~= inf then
				if ucode < 0x80 then  -- 1byte
					if rest then
						return char(ucode, rest)
					end
					return char(ucode)
				elseif ucode < 0x800 then  -- 2bytes
					c1 = floor(ucode / 0x40)
					c2 = ucode - c1 * 0x40
					c1 = c1 + 0xC0
					c2 = c2 + 0x80
					if rest then
						return char(c1, c2, rest)
					end
					return char(c1, c2)
				elseif ucode < 0xD800 or 0xE000 <= ucode then  -- 3bytes
					c1 = floor(ucode / 0x1000)
					ucode = ucode - c1 * 0x1000
					c2 = floor(ucode / 0x40)
					c3 = ucode - c2 * 0x40
					c1 = c1 + 0xE0
					c2 = c2 + 0x80
					c3 = c3 + 0x80
					if rest then
						return char(c1, c2, c3, rest)
					end
					return char(c1, c2, c3)
				elseif 0xD800 <= ucode and ucode < 0xDC00 then  -- surrogate pair 1st
					if f_str_surrogate_prev == 0 then
						f_str_surrogate_prev = ucode
						if not rest then
							return ''
						end
						surrogate_first_error()
					end
					f_str_surrogate_prev = 0
					surrogate_first_error()
				else  -- surrogate pair 2nd
					if f_str_surrogate_prev ~= 0 then
						ucode = 0x10000 +
						        (f_str_surrogate_prev - 0xD800) * 0x400 +
						        (ucode - 0xDC00)
						f_str_surrogate_prev = 0
						c1 = floor(ucode / 0x40000)
						ucode = ucode - c1 * 0x40000
						c2 = floor(ucode / 0x1000)
						ucode = ucode - c2 * 0x1000
						c3 = floor(ucode / 0x40)
						c4 = ucode - c3 * 0x40
						c1 = c1 + 0xF0
						c2 = c2 + 0x80
						c3 = c3 + 0x80
						c4 = c4 + 0x80
						if rest then
							return char(c1, c2, c3, c4, rest)
						end
						return char(c1, c2, c3, c4)
					end
					decode_error("2nd surrogate pair byte appeared without 1st")
				end
			end
			decode_error("invalid unicode codepoint literal")
		end
		if f_str_surrogate_prev ~= 0 then
			f_str_surrogate_prev = 0
			surrogate_first_error()
		end
		return f_str_escapetbl[ch] .. ucode
	end

	-- caching interpreted keys for speed
	local f_str_keycache = setmetatable({}, {__mode="v"})

	local function f_str(iskey)
		local newpos = pos
		local tmppos, c1, c2
		repeat
			newpos = find(json, '"', newpos, true)  -- search '"'
			if not newpos then
				decode_error("unterminated string")
			end
			tmppos = newpos-1
			newpos = newpos+1
			c1, c2 = byte(json, tmppos-1, tmppos)
			if c2 == 0x5C and c1 == 0x5C then  -- skip preceding '\\'s
				repeat
					tmppos = tmppos-2
					c1, c2 = byte(json, tmppos-1, tmppos)
				until c2 ~= 0x5C or c1 ~= 0x5C
				tmppos = newpos-2
			end
		until c2 ~= 0x5C  -- leave if '"' is not preceded by '\'

		local str = sub(json, pos, tmppos)
		pos = newpos

		if iskey then  -- check key cache
			tmppos = f_str_keycache[str]  -- reuse tmppos for cache key/val
			if tmppos then
				return tmppos
			end
			tmppos = str
		end

		if find(str, f_str_ctrl_pat) then
			decode_error("unescaped control string")
		end
		if find(str, '\\', 1, true) then  -- check whether a backslash exists
			-- We need to grab 4 characters after the escape char,
			-- for encoding unicode codepoint to UTF-8.
			-- As we need to ensure that every first surrogate pair byte is
			-- immediately followed by second one, we grab upto 5 characters and
			-- check the last for this purpose.
			str = gsub(str, '\\(.)([^\\]?[^\\]?[^\\]?[^\\]?[^\\]?)', f_str_subst)
			if f_str_surrogate_prev ~= 0 then
				f_str_surrogate_prev = 0
				decode_error("1st surrogate pair byte not continued by 2nd")
			end
		end
		if iskey then  -- commit key cache
			f_str_keycache[tmppos] = str
		end
		return str
	end

	--[[
		Arrays, Objects
	--]]
	-- array
	local function f_ary()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			decode_error('too deeply nested json (> 1000)')
		end
		local ary = {}

		pos = match(json, '^[ \n\r\t]*()', pos)

		local i = 0
		if byte(json, pos) == 0x5D then  -- check closing bracket ']' which means the array empty
			pos = pos+1
		else
			local newpos = pos
			repeat
				i = i+1
				f = dispatcher[byte(json,newpos)]  -- parse value
				pos = newpos+1
				ary[i] = f()
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)  -- check comma
			until not newpos

			newpos = match(json, '^[ \n\r\t]*%]()', pos)  -- check closing bracket
			if not newpos then
				decode_error("no closing bracket of an array")
			end
			pos = newpos
		end

		if arraylen then -- commit the length of the array if `arraylen` is set
			ary[0] = i
		end
		rec_depth = rec_depth - 1
		return ary
	end

	-- objects
	local function f_obj()
		rec_depth = rec_depth + 1
		if rec_depth > 1000 then
			decode_error('too deeply nested json (> 1000)')
		end
		local obj = {}

		pos = match(json, '^[ \n\r\t]*()', pos)
		if byte(json, pos) == 0x7D then  -- check closing bracket '}' which means the object empty
			pos = pos+1
		else
			local newpos = pos

			repeat
				if byte(json, newpos) ~= 0x22 then  -- check '"'
					decode_error("not key")
				end
				pos = newpos+1
				local key = f_str(true)  -- parse key

				-- optimized for compact json
				-- c1, c2 == ':', <the first char of the value> or
				-- c1, c2, c3 == ':', ' ', <the first char of the value>
				f = f_err
				local c1, c2, c3 = byte(json, pos, pos+3)
				if c1 == 0x3A then
					if c2 ~= 0x20 then
						f = dispatcher[c2]
						newpos = pos+2
					else
						f = dispatcher[c3]
						newpos = pos+3
					end
				end
				if f == f_err then  -- read a colon and arbitrary number of spaces
					newpos = match(json, '^[ \n\r\t]*:[ \n\r\t]*()', pos)
					if not newpos then
						decode_error("no colon after a key")
					end
					f = dispatcher[byte(json, newpos)]
					newpos = newpos+1
				end
				pos = newpos
				obj[key] = f()  -- parse value
				newpos = match(json, '^[ \n\r\t]*,[ \n\r\t]*()', pos)
			until not newpos

			newpos = match(json, '^[ \n\r\t]*}()', pos)
			if not newpos then
				decode_error("no closing bracket of an object")
			end
			pos = newpos
		end

		rec_depth = rec_depth - 1
		return obj
	end

	--[[
		The jump table to dispatch a parser for a value,
		indexed by the code of the value's first char.
		Nil key means the end of json.
	--]]
	dispatcher = { [0] =
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_str, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_mns, f_err, f_err,
		f_zro, f_num, f_num, f_num, f_num, f_num, f_num, f_num,
		f_num, f_num, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_ary, f_err, f_err, f_err, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_fls, f_err,
		f_err, f_err, f_err, f_err, f_err, f_err, f_nul, f_err,
		f_err, f_err, f_err, f_err, f_tru, f_err, f_err, f_err,
		f_err, f_err, f_err, f_obj, f_err, f_err, f_err, f_err,
		__index = function()
			decode_error("unexpected termination")
		end
	}
	setmetatable(dispatcher, dispatcher)

	--[[
		run decoder
	--]]
	local function decode(json_, pos_, nullv_, arraylen_)
		json, pos, nullv, arraylen = json_, pos_, nullv_, arraylen_
		rec_depth = 0

		pos = match(json, '^[ \n\r\t]*()', pos)

		f = dispatcher[byte(json, pos)]
		pos = pos+1
		local v = f()

		if pos_ then
			return v, pos
		else
			f, pos = find(json, '^[ \n\r\t]*', pos)
			if pos ~= #json then
				decode_error('json ended')
			end
			return v
		end
	end

	return decode
end

return newdecoder

end)
__bundle_register("ge_tts.Coroutine", function(require, _LOADED, __bundle_register, __bundle_modules)
---@class ge_tts__Coroutine
local Coroutine = {}

---@param co thread
---@param onError nil | fun(message: string): void
local function resumeWithErrorHandling(co, onError)
    local result, message = coroutine.resume(co)

    if not result then
        if onError then
            (--[[---@not nil]] onError)(message)
        else
            error(message)
        end
    end
end

--- Yields from the current coroutine. Resumes once a condition is met or an optional timeout is reached.
---@overload fun(condition: fun(): boolean): true
---@overload fun(condition: (fun(): boolean), timeout: number): boolean
---@param condition fun(): boolean @Return true when the current coroutine should be resumed.
---@param timeout nil | number @Timeout in seconds (optional).
---@param onError nil | fun(message: string): void @A handler for any errors raised by the current coroutine after it has been resumed.
---@return boolean @True if the condition was met, or false if the (optional) timeout was reached.
function Coroutine.yieldCondition(condition, timeout, onError)
    local co = coroutine.running()

    ---@type nil | boolean
    local conditionMet

    local resume = function()
        conditionMet = true
        resumeWithErrorHandling(co, onError)
    end

    if timeout then
        Wait.condition(resume, condition, --[[---@not nil]] timeout, function()
            conditionMet = false
            resumeWithErrorHandling(co, onError)
        end)
    else
        Wait.condition(resume, condition)
    end

    coroutine.yield()

    if conditionMet == nil then
        error("Coroutine.yieldCondition(): attempt to resume before Wait was completed!")
    end

    return --[[---@not nil]] conditionMet
end

--- Yields from the current coroutine, which will later be resumed after the specified number of frames have passed.
---@overload fun(frames: number): void
---@param frames number
---@param onError nil | fun(message: string): void @A handler for any errors raised by the current coroutine after it has been resumed.
function Coroutine.yieldFrames(frames, onError)
    local co = coroutine.running()

    ---@type boolean
    local done

    Wait.frames(function()
        done = true
        resumeWithErrorHandling(co, onError)
    end, frames)

    coroutine.yield()

    if not done then
        error("Coroutine.yieldFrames(): attempt to resume before Wait was completed!")
    end
end

--- Yields from the current coroutine, which will later be resumed after the specified number of seconds have passed.
---@overload fun(seconds: number): void
---@param seconds number
---@param onError nil | fun(message: string): void @A handler for any errors raised by the current coroutine after it has been resumed.
function Coroutine.yieldSeconds(seconds, onError)
    local co = coroutine.running()

    ---@type boolean
    local done

    Wait.time(function()
        done = true
        resumeWithErrorHandling(co, onError)
    end, seconds)

    coroutine.yield()

    if not done then
        error("Coroutine.yieldSeconds(): attempt to resume before Wait was completed!")
    end
end

--- Creates a co-routine from the specified function, and immediately starts it.
---@param func fun
---@return boolean, any...
function Coroutine.start(func)
    return coroutine.resume(coroutine.create(func))
end

return Coroutine

end)
__bundle_register("ge_tts.GlobalPatches", function(require, _LOADED, __bundle_register, __bundle_modules)
-- From time to time there are bugs in TTS' APIs that we're able to fix/patch in a non-intrusive fashion.

-- Lua Color indexing fix, see: https://github.com/Berserk-Games/Tabletop-Simulator-Lua-Classes/pull/1

---@type {__index: fun(c: any, k: any): any}
local colorMetatable = getmetatable(Color)
local originalColorIndex = colorMetatable.__index

colorMetatable.__index = function(c, k)
    if type(k) ~= 'string' then
        return nil
    end

    return originalColorIndex(c, k)
end

end)
__bundle_register("ge_tts.Json", function(require, _LOADED, __bundle_register, __bundle_modules)
-- JSON encoding of Color presently fails due to a bug in Color. Fortunately, we can patch Color to fix it.
require("ge_tts.GlobalPatches")

local Coroutine = require("ge_tts.Coroutine")
local TableUtils = require("ge_tts.TableUtils")

local LunaJsonDecoder = require("ge_tts.lunajson.decoder")
local LunaJsonEncoder = require("ge_tts.lunajson.encoder")
local LunaJsonSax = require("ge_tts.lunajson.sax")

---@class ge_tts__JsonNull
local NULL = setmetatable({}, {
    __index = {},
    __newindex = function() error("Attempt to modify JSON.null()") end,
    __metatable = false
})

---@class ge_tts__Json
local Json = {}

---@return ge_tts__JsonNull
function Json.null()
    return NULL
end

---@alias ge_tts__JsonObject table<string, ge_tts__JsonValue>
---@alias ge_tts__JsonArray ge_tts__JsonValue[]
---@alias ge_tts__JsonContainer ge_tts__JsonObject | ge_tts__JsonArray
---@alias ge_tts__JsonValue ge_tts__JsonContainer | number | string | boolean | nil | ge_tts__JsonNull

---@alias __ge_tts__JsonNodeTypeObject 0
---@alias __ge_tts__JsonNodeTypeArray 1
---@alias __ge_tts__JsonNodeTypeKey 2

---@type __ge_tts__JsonNodeTypeObject
local NODE_OBJECT = 0

---@type __ge_tts__JsonNodeTypeArray
local NODE_ARRAY = 1

---@type __ge_tts__JsonNodeTypeKey
local NODE_KEY = 2

---@alias __ge_tts__JsonNodeType __ge_tts__JsonNodeTypeObject | __ge_tts__JsonNodeTypeArray | __ge_tts__JsonNodeTypeKey

---@alias __ge_tts__JsonObjectNode {[1]: __ge_tts__JsonNodeTypeObject, [2]: ge_tts__JsonObject}
---@alias __ge_tts__JsonArrayNode {[1]: __ge_tts__JsonNodeTypeArray, [2]: ge_tts__JsonArray, [3]: number}
---@alias __ge_tts__JsonKeyNode {[1]: __ge_tts__JsonNodeTypeKey, [2]: string }


---@alias __ge_tts__JsonNode __ge_tts__JsonObjectNode | __ge_tts__JsonArrayNode | __ge_tts__JsonKeyNode

---@shape ge_tts__Json_DecodeOptions
---@field encodeArrayLength nil | boolean @Default false. When true, array lengths are encoded as the zeroth element. Thus an empty array can be discerned from an empty table.
---@field nullIdentification nil | boolean @Default true. When true, null values in an array/object are represented by JSON.null() rather than being omitted.

---@shape ge_tts__Json_DecodeAsyncOptions : ge_tts__Json_DecodeOptions
---@field onCompletion fun(data: ge_tts__JsonValue): void
---@field onError fun(message: string): void
---@field charactersPerChunk nil | number @Default 2048 (2 KiB)
---@field framesBetweenChunks nil | number @Default 1

---@type ge_tts__Json_DecodeOptions
local defaultDecodeOptions = {
    encodeArrayLength = false,
    nullIdentification = true,
}

--- Sets the default decoding options used by decode and decodeAsync when called with options omitted.
---@param decodeOptions ge_tts__Json_DecodeOptions
function Json.setDefaultDecodeOptions(decodeOptions)
    defaultDecodeOptions = decodeOptions
end

--- Parses JSON in a pseudo-async fashion using co-operative multi-tasking (i.e. coroutines).
---
--- The parser will only do a limited amount of work each frame before handing off processing back to TTS, thus we
--- don't freeze the game when parsing large JSON.
---
--- Return value is a function that can be called to cancel decoding if it is yet to complete.
---@param json string
---@param options ge_tts__Json_DecodeAsyncOptions
---@return fun(): void
function Json.decodeAsync(json, options)
    local cancelled = false

    options = TableUtils.merge(--[[---@type ge_tts__Json_DecodeAsyncOptions]] defaultDecodeOptions, options)

    Coroutine.start(function()
        ---@type __ge_tts__JsonNode[]
        local stack = {}

        ---@type nil | __ge_tts__JsonNode
        local currentNode

        ---@type ge_tts__JsonValue
        local result

        ---@param value ge_tts__JsonValue
        local function addValue(value)
            if currentNode then
                local nodeType = (--[[---@not nil]] currentNode)[1]

                if value == nil and options.nullIdentification then
                    value = Json.null()
                end

                if nodeType == NODE_KEY then
                    local key = (--[[---@type __ge_tts__JsonKeyNode]] currentNode)[2]

                    local parentNode = --[[---@type __ge_tts__JsonObjectNode]] table.remove(stack)
                    local parentObject = parentNode[2]
                    parentObject[key] = value

                    currentNode = parentNode
                elseif nodeType == NODE_ARRAY then
                    local arrayNode = --[[---@type __ge_tts__JsonArrayNode]] currentNode

                    local array = arrayNode[2]
                    arrayNode[3] = arrayNode[3] + 1 -- Update length
                    array[arrayNode[3]] = value
                end
            else
                result = value
            end
        end

        local handler = {
            startobject = function()
                if currentNode then
                    table.insert(stack, --[[---@not nil]] currentNode)
                end

                currentNode = {NODE_OBJECT , {}}
            end,
            ---@param key string
            key = function(key)
                table.insert(stack, --[[---@not nil]] currentNode)
                currentNode = {NODE_KEY, key}
            end,
            endobject = function()
                local objectNode = (--[[---@type __ge_tts__JsonObjectNode]] currentNode)
                currentNode = table.remove(stack)
                addValue(objectNode[2])
            end,
            startarray = function()
                if currentNode then
                    table.insert(stack, --[[---@not nil]] currentNode)
                end

                currentNode = {NODE_ARRAY , {}, 0}
            end,
            endarray = function()
                local objectNode = (--[[---@type __ge_tts__JsonArrayNode]] currentNode)
                local array = objectNode[2]
                currentNode = table.remove(stack)

                if options.encodeArrayLength then
                    array[0] = objectNode[3]
                end

                addValue(array)
            end,
            string = addValue,
            number = addValue,
            boolean = addValue,
            null = function()
                addValue(nil)
            end,
        }

        ---@type number
        local charactersPerChunk = 0

        if options.charactersPerChunk then
            charactersPerChunk = --[[---@not nil]] options.charactersPerChunk
        end

        if charactersPerChunk <= 0 then
            charactersPerChunk = 2048
        end

        ---@type number
        local framesBetweenChunks

        if options.framesBetweenChunks and framesBetweenChunks > 0 then
            framesBetweenChunks = --[[---@not nil]] options.framesBetweenChunks
        else
            framesBetweenChunks = 1
        end

        local offset = 1
        local length = #json

        local function feed()
            local characterCount = math.min(length - offset + 1, charactersPerChunk)

            if characterCount == 0 or cancelled then
                return nil
            end

            Coroutine.yieldFrames(framesBetweenChunks, function(message)
                if not cancelled then
                    options.onError(message)
                end
            end)

            local nextOffset = offset + characterCount
            local substring = json:sub(offset, nextOffset - 1)
            offset = nextOffset
            return substring
        end

        local parser = --[[---@type {run: fun(): void}]] LunaJsonSax.newparser(feed, handler)
        parser.run()

        if not cancelled then
            options.onCompletion(result)
        end
    end)

    return function()
        cancelled = true
    end
end

local decode = LunaJsonDecoder()

---@overload fun(json: string): ge_tts__JsonValue
---@param json string
---@param options nil | ge_tts__Json_DecodeOptions
---@return ge_tts__JsonValue
function Json.decode(json, options)
    local decodeOptions = TableUtils.merge(defaultDecodeOptions, --[[---@not nil]] options or {})
    local nullValue = decodeOptions.nullIdentification and Json.null() or nil
    return decode(json, 0, nullValue, decodeOptions.encodeArrayLength or false)
end

local encode = LunaJsonEncoder()

---@param json ge_tts__JsonValue
---@return string
function Json.encode(value)
    return encode(value, Json.null())
end

--- Fills gaps (up to the specified length) in sparseArray with Json.null(), then returns it.
---@generic T
---@generic N : number
---@param sparseArray table<N, nil | T>
---@param length number
---@return (T | ge_tts__JsonNull)[]
function Json.nullFillSparseArray(sparseArray, length)
    for i = 1, length do
        if type((--[[---@type T[] ]] sparseArray)[i]) == 'nil' then
            (--[[---@type (T | ge_tts__JsonNull)[] ]] sparseArray)[i] = Json.null()
        end
    end

    return --[[---@type (T | ge_tts__JsonNull)[] ]] sparseArray
end

return Json

end)
__bundle_register("ge_tts.Logger", function(require, _LOADED, __bundle_register, __bundle_modules)
---@class ge_tts__Logger

---@class ge_tts__static_Logger
---@overload fun(): ge_tts__Logger
local Logger = {}

Logger.ERROR = 1
Logger.WARNING = 2
Logger.INFO = 3
Logger.DEBUG = 4
Logger.VERBOSE = 5

---@alias ge_tts__Logger_LogLevel 1 | 2 | 3 | 4 | 5

---@type table<ge_tts__Logger_LogLevel, string>
local levelPrefixes = {
    [Logger.ERROR] = 'ERROR: ',
    [Logger.WARNING] = 'WARNING: ',
    [Logger.INFO] = '',
    [Logger.DEBUG] = '',
    [Logger.VERBOSE] = '',
}

---@type ge_tts__Logger_LogLevel
local defaultLogLevel = Logger.DEBUG

setmetatable(Logger, {
    __call = function()
        local self = --[[---@type ge_tts__Logger]] {}

        ---@type ge_tts__Logger_LogLevel
        local filterLevel = Logger.INFO

        ---@return ge_tts__Logger_LogLevel
        function self.getFilterLevel()
            return filterLevel
        end

        ---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
        function self.setFilterLevel(level)
            filterLevel = level
        end

        ---@param message string
        ---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
        function self.log(message, level)
            level = level or defaultLogLevel
            if level <= filterLevel then
                print(levelPrefixes[level] .. message)
            end
        end

        ---
        ---If value is false, logs message at level Logger.ERROR and then calls Lua's in-built error(message).
        ---
        ---@param value any
        ---@param message string
        function self.assert(value, message)
            if not value then
                self.log(message, Logger.ERROR)
                error(message, 2)
            end
        end

        return self
    end
})

local defaultLogger = Logger()

---@param logger ge_tts__Logger
function Logger.setDefaultLogger(logger)
    defaultLogger = logger
end

function Logger.getDefaultLogger()
    return defaultLogger
end

---
---When calling log() without specifying a log level, messages will log at the provided log level.
---
---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
function Logger.setDefaultLogLevel(level)
    defaultLogLevel = level
end

---
---Returns the default log level.
---
---@return ge_tts__Logger_LogLevel
function Logger.getDefaultLogLevel()
    return defaultLogLevel
end

---
---Logs a message at the specified log level. If level is omitted, the default log level will be used.
---
---@overload fun(message: string): void
---@param message string
---@param level ge_tts__Logger_LogLevel | `Logger.ERROR` | `Logger.WARNING` | `Logger.INFO` | `Logger.DEBUG` | `Logger.VERBOSE`
function Logger.log(message, level)
    level = level or defaultLogLevel
    defaultLogger.log(message, level)
end

---
---If value is false, logs message at level Logger.ERROR using the default logger, and then calls Lua's error(message).
---
---@param value any
---@param message string
function Logger.assert(value, message)
    if not value then
        defaultLogger.log(message, Logger.ERROR)
        error(message, 2)
    end
end

return Logger

end)
__bundle_register("ge_tts.Base64", function(require, _LOADED, __bundle_register, __bundle_modules)
-- Base64 implementation originally based on https://github.com/iskolbin/lbase64 (public domain),
-- but modified for simplicity, TTS and to work with number[] buffers, rather than strings.

local TableUtils = require("ge_tts.TableUtils")

---@class ge_tts__Base64
local Base64 = {}

local extract = bit32.extract

local PAD_KEY = 64

---@overload fun(char62: string, char63: string): table<number, number>
---@overload fun(char62: string): table<number, number>
---@overload fun(): table<number, number>
---@param char62 string
---@param char63 string
---@param charPad string
---@return table<number, number>
function Base64.encodingMap(char62, char63, charPad)
    ---@type table<number, number>
    local encodingTable = {}

    for b64code, char in pairs({
        [0] = 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J',
        'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y',
        'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n',
        'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2',
        '3', '4', '5', '6', '7', '8', '9', char62 or '+', char63 or '/', charPad or '='
    }) do
        encodingTable[b64code] = char:byte()
    end

    return encodingTable
end

---@overload fun(char62: string, char63: string): table<number, number>
---@overload fun(char62: string): table<number, number>
---@overload fun(): table<number, number>
---@param char62 string
---@param char63 string
---@param charPad string
---@return table<number, number>
function Base64.decodingMap(char62, char63, charPad)
    return TableUtils.invert(Base64.encodingMap(char62, char63, charPad))
end

local DEFAULT_ENCODING_MAP = Base64.encodingMap()
local DEFAULT_DECODING_MAP = Base64.decodingMap()

---@overload fun(buffer: number[], pad: boolean): string
---@overload fun(buffer: number[]): string
---@param buffer number[]
---@param pad boolean
---@param map table<number, number>
---@return string
function Base64.encode(buffer, pad, map)
    pad = pad == nil or pad
    map = map or DEFAULT_ENCODING_MAP

    ---@type string[]
    local components = {}
    local index = 1
    local length = #buffer
    local lastComponentSize = length % 3

    for offset = 1, length - lastComponentSize, 3 do
        local a, b, c = --[[---@not nil, nil, nil]] table.unpack(buffer, offset, offset + 2)
        local v = a * 0x10000 + b * 0x100 + c

        components[index] = string.char(map[extract(v, 18, 6)], map[extract(v, 12, 6)], map[extract(v, 6, 6)], map[extract(v, 0, 6)])
        index = index + 1
    end

    if lastComponentSize == 2 then
        local a, b = --[[---@not nil, nil]] table.unpack(buffer, length - 1, length)
        local v = a * 0x10000 + b * 0x100

        components[index] = string.char(map[extract(v, 18, 6)], map[extract(v, 12, 6)], map[extract(v, 6, 6)]) .. (pad and string.char(map[PAD_KEY]) or '')
    elseif lastComponentSize == 1 then
        local v = buffer[length] * 0x10000

        components[index] = string.char(map[extract(v, 18, 6)], map[extract(v, 12, 6)]) .. (pad and string.char(map[PAD_KEY], map[PAD_KEY]) or '')
    end

    return table.concat(components)
end

---@overload fun(b64: string): number[]
---@param b64 string
---@param map table<number, number>
---@return number[]
function Base64.decode(b64, map)
    map = map or DEFAULT_DECODING_MAP

    ---@type number[]
    local buffer = {}
    local offset = 1

    local length = #b64

    if map[--[[---@not nil]] b64:sub(-2, -2):byte()] == PAD_KEY then
        length = length - 2
    elseif map[--[[---@not nil]] b64:sub(-1, -1):byte()] == PAD_KEY then
        length = length - 1
    end

    local lastBlockSize = length % 4
    local fullBlockEnd = length - lastBlockSize

    for i = 1, fullBlockEnd, 4 do
        local a, b, c, d = --[[---@not nil, nil, nil, nil]] b64:byte(i, i + 3)

        local v = map[a] * 0x40000 + map[b] * 0x1000 + map[c] * 0x40 + map[d]

        buffer[offset] = extract(v, 16, 8)
        buffer[offset + 1] = extract(v, 8, 8)
        buffer[offset + 2] = extract(v, 0, 8)

        offset = offset + 3
    end


    if lastBlockSize == 3 then
        local a, b, c = --[[---@not nil, nil, nil]] b64:byte(fullBlockEnd + 1, fullBlockEnd + 3)
        local v = map[a] * 0x40000 + map[b] * 0x1000 + map[c] * 0x40

        buffer[offset] = extract(v, 16, 8)
        buffer[offset + 1] = extract(v, 8, 8)
    elseif lastBlockSize == 2 then
        local a, b = --[[---@not nil, nil]] b64:byte(fullBlockEnd + 1, fullBlockEnd + 2)
        local v = map[a] * 0x40000 + map[b] * 0x1000

        buffer[offset] = extract(v, 16, 8)
    end

    return buffer
end

return Base64

end)
__bundle_register("ge_tts/Http", function(require, _LOADED, __bundle_register, __bundle_modules)
local Base64 = require("ge_tts.Base64")
local Logger = require("ge_tts.Logger")
local Json = require("ge_tts.Json")
local TableUtils = require("ge_tts.TableUtils")

---@shape ge_tts__Http_Response
---@field statusCode number
---@field headers table<string, string>
---@field body string | number[] | table

---@alias ge_tts__Http_Callback fun(response: nil | ge_tts__Http_Response, error: nil | string): void
---
---@type nil | string
local proxyUrl

---@type nil | string
local decodeJsonContentType = 'application/json'

---@class ge_tts__Http
local Http = {}

---@param url string
function Http.setProxyUrl(url)
    proxyUrl = url
end

---@return nil | string
function Http.getProxyUrl()
    return proxyUrl
end

---@param type nil | string
function Http.setDecodeJsonContentType(type)
    decodeJsonContentType = type
end

---@return nil | string
function Http.getDecodeJsonContentType()
    return decodeJsonContentType
end

---@param headers table<string, string>
---@param name string
---@return nil | string, nil | string @value, headerName - `headerName` being the case-sensitive variant of `name` found within headers
function Http.getHeader(headers, name)
    name = name:lower()

    return TableUtils.detect(headers, function(_, key)
        return key:lower() == name
    end)
end

---@param method string
---@param url string
---@param options table<string, any>
---@param callback ge_tts__Http_Callback
function Http.request(method, url, options, callback)
    Logger.assert(proxyUrl, 'Http must be configured with Http.setProxyUrl(\'YOUR_TTS_PROXY_URL\'). Please refer to https://gitlab.com/BenjaminDobell/tts-proxy for details.')

    content = Json.encode(TableUtils.merge(
        {
            headers={},
        },
        options,
        {
            method=method:upper(),
            url=url,
        }
    ))

    WebRequest.put(--[[---@not nil]] proxyUrl, content, function(request)
        if request.is_error then
            callback(nil, request.error)
        elseif request.is_done then
            Json.decodeAsync(request.text, {
                ---@param responseContent table
                onCompletion = function(responseContent)
                    ---@type ge_tts__Http_Response
                    local response = {
                        statusCode = responseContent.status_code,
                        headers = responseContent.headers,
                        body = responseContent.body or ""
                    }

                    if responseContent.base64 then
                        response.body = Base64.decode(response.body)
                        callback(response, nil)
                        return
                    end

                    local contentType = Http.getHeader(response.headers, 'Content-Type')

                    if contentType and (--[[---@not nil]] contentType):lower() == decodeJsonContentType then
                        Json.decodeAsync(request.text, {
                            ---@param value table
                            onCompletion = function(value)
                                response.body = value
                                callback(response, nil)
                            end,
                            onError = function(message)
                                callback(nil, "Failed to parse JSON body: " .. message)
                            end,
                        })
                        return
                    end

                    callback(response, nil)
                end,
                onError = function(message)
                    callback(nil, "Failed to parse proxy wrapper: " .. message)
                end,
            })
        end
    end)
end

---@param method string
---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headersOrNil nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.submit(method, url, body, headersOrNil, callback)
    ---@type table<string, string>
    local headers = headersOrNil or {}

    ---@type table<string, any>
    local options = {headers = headers}

    if type((--[[---@type number[] ]] body)[1]) == 'number' then
        options = TableUtils.copy(options)
        options.base64 = true
        body = Base64.encode(--[[---@type number[] ]] body)
    elseif type(body) == 'table' then
        local contentType, contentTypeHeader = Http.getHeader(headers, 'Content-Type')
        contentTypeHeader = contentTypeHeader or 'Content-Type'

        if not (contentType and (--[[---@not nil]] contentType):sub(-4) == 'json') then
            headers = TableUtils.copy(headers)
            headers[--[[---@not nil]] contentTypeHeader] = 'application/json'
        end

        body = Json.encode(body)
    end

    options.body = body

    Http.request(method, url, options, callback)
end

---@param url string
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.delete(url, headers, callback)
    Http.request('DELETE', url, {headers=headers}, callback)
end

---@param url string
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.get(url, headers, callback)
    Http.request('GET', url, {headers=headers}, callback)
end

---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.patch(url, body, headers, callback)
    Http.submit('PATCH', url, body, headers, callback)
end

---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.post(url, body, headers, callback)
    Http.submit('POST', url, body, headers, callback)
end

---@param url string
---@param body number[] | table<string, any> | string @If provided as a table, it will be JSON encoded. If provided as a number array, numbers are assumed to be [0, 255] and Base64 encoded. Otherwise, the body is a string.
---@param headers nil | table<string, string>
---@param callback ge_tts__Http_Callback
function Http.put(url, body, headers, callback)
    Http.submit('PUT', url, body, headers, callback)
end

return Http

end)
return __bundle_require("__root")