-- Event: When a new player is created
script.on_event(defines.events.on_player_created, function(event)
	-- Check for sandbox mode or any mode without a player body
	local player = game.players[event.player_index]
	local player_chara = player.character or player.cutscene_character
	if not player_chara then
		return
	end

	give_starting_equipment(player_chara)
	enable_construction_ghosts(player)
end)

-- Event: When the mod is first initialized
script.on_init(function(event)
	if settings.global["WDBStart-init-spawn"].value then
		for _, player in pairs(game.players) do
			local player_chara = player.character or player.cutscene_character
			if player_chara then
				give_starting_equipment(player_chara)
				enable_construction_ghosts(player)
			end
		end
	end
end)

-- Event: When mod settings change at runtime
script.on_event(defines.events.on_runtime_mod_setting_changed, function(event)
	if event.setting == "WDBStart-ghosts" then
		for _, force in pairs(game.forces) do
			if #force.players > 0 then
				enable_construction_ghosts_for_force(force)
			end
		end
	end
end)

-- Enable construction ghosts for a player's force
function enable_construction_ghosts(player)
	enable_construction_ghosts_for_force(player.force)
end

-- Enable construction ghosts for a specific force
function enable_construction_ghosts_for_force(force)
	if settings.global["WDBStart-ghosts"].value then
		if force.create_ghost_on_entity_death ~= true then
			force.create_ghost_on_entity_death = true
		end
	else
		force.create_ghost_on_entity_death = false
	end
end

-- Give the player starting equipment
function give_starting_equipment(chara)
	-- Give mech armor
	chara.insert{name = "mech-armor", count = 1}

	-- Give equipment
	chara.insert{name = "fission-reactor-equipment", count = 1}
	chara.insert{name = "personal-roboport-mk2-equipment", count = 2}
	chara.insert{name = "battery-mk3-equipment", count = 1}
	chara.insert{name = "belt-immunity-equipment", count = 1}
	chara.insert{name = "exoskeleton-equipment", count = 1}
	chara.insert{name = "night-vision-equipment", count = 1}
	chara.insert{name = "energy-shield-mk2-equipment", count = 1}

	-- Give construction robots
	chara.insert{name = "construction-robot", count = 50}
end