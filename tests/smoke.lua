script.on_nth_tick(10, function(event)
    if event.tick == 0 then return end
    local player = assert(game.get_player(1))
    player.set_controller {type = defines.controllers.god}
    player.teleport({0, 0})
    local state = assert(storage.players[player.index])
    local function spawn(name, x)
        return assert(player.surface.create_entity {name = name, position = {x, 4}, force = player.force})
    end
    local function open(entity)
        player.opened = entity
        assert(player.opened == entity and state.entity == entity, "open " .. entity.name)
    end
    local function click(button, right)
        assert(button.valid and button.enabled and button.visible, "button missing or disabled")
        script.get_event_handler(defines.events.on_gui_click){
            player_index = player.index, element = button,
            button = right and defines.mouse_button_type.right or defines.mouse_button_type.left
        }
    end

    -- A circuit condition can compare against a number or another signal.
    local inserter = spawn("inserter", 3)
    inserter.set_filter(1, "iron-plate")
    open(inserter)
    assert(not state.elements.recent_frame.visible)
    click(state.elements.button_table.children[1])
    assert(state.recent[1].name == "iron-plate" and state.elements.recent_frame.visible)
    local behavior = inserter.get_or_create_control_behavior()
    behavior.circuit_condition = {first_signal = {name = "coal"}, comparator = ">", constant = -1234}
    behavior.circuit_enable_disable = false
    click(state.elements.set_condition)
    local condition = behavior.circuit_condition
    assert(condition.first_signal.name == "iron-plate" and condition.constant == -1234 and condition.comparator == ">")
    assert(not behavior.circuit_enable_disable)
    behavior.circuit_condition = {comparator = "=", second_signal = {type = "virtual", name = "signal-A"}}
    behavior.circuit_enable_disable = true
    click(state.elements.set_condition)
    condition = behavior.circuit_condition
    assert(condition.first_signal.name == "iron-plate" and condition.second_signal.name == "signal-A" and condition.comparator == "=")
    assert(behavior.circuit_enable_disable)
    click(state.elements.recent_table.children[1], true)
    assert(not inserter.get_filter(1) and state.recent[1].name == "iron-plate")

    -- Recent signals follow the player to an entity with no suggestions.
    local other = spawn("inserter", 5)
    open(other)
    assert(state.elements.recent_frame.visible and #state.elements.recent_table.children == 1)
    click(state.elements.set_condition)
    assert(other.get_control_behavior().circuit_condition.first_signal.name == "iron-plate")
    assert(not other.get_filter(1))

    -- Eviction, reselection, failed writes and quality.
    local names = {
        "stone", "copper-plate", "steel-plate", "iron-ore", "coal", "copper-ore",
        "electronic-circuit", "iron-gear-wheel", "iron-stick", "plastic-bar", "sulfur",
    }
    for _, name in ipairs(names) do
        other.set_filter(1, name)
        update_ui(state, true)
        for _, button in ipairs(state.elements.button_table.children) do
            if button.tags.signal.name == name then click(button) break end
        end
        assert(state.recent[1].name == name)
    end
    assert(#state.recent == 10 and #state.elements.recent_table.children == 10 and state.recent[10].name == "copper-plate")
    click(state.elements.recent_table.children[10])
    assert(#state.recent == 10 and state.recent[1].name == "copper-plate" and state.recent[2].name == "sulfur")
    assert(other.get_filter(2).name == "copper-plate")
    click(state.elements.recent_table.children[2])
    assert(state.recent[1].name == "sulfur" and state.elements.recent_table.children[1].tags.signal.name == "sulfur")
    for i = 1, other.filter_slot_count do other.set_filter(i, "coal") end
    click(state.elements.recent_table.children[2])
    assert(state.recent[1].name == "sulfur", "failed filter changed history")
    if script.active_mods.quality then
        other.set_filter(1, {name = "sulfur", quality = "rare"})
        update_ui(state, true)
        for _, button in ipairs(state.elements.button_table.children) do
            if button.tags.signal.quality == "rare" then click(button) break end
        end
        assert(state.recent[1].quality == "rare" and state.recent[2].quality == "normal")
        click(state.elements.set_condition)
        assert(other.get_control_behavior().circuit_condition.first_signal.quality == "rare")
    end

    -- A fluid can be a circuit signal even on an item-only inserter.
    local pump = spawn("pump", 7)
    pump.set_fluid_filter(1, "water")
    open(pump)
    assert(not state.elements.recent_table.children[1].enabled)
    click(state.elements.button_table.children[1])
    assert(state.recent[1].type == "fluid" and state.recent[1].name == "water")
    click(state.elements.set_condition)
    assert(pump.get_control_behavior().circuit_condition.first_signal.type == "fluid")
    open(inserter)
    assert(not state.elements.recent_table.children[1].enabled)
    click(state.elements.set_condition)
    assert(behavior.circuit_condition.first_signal.name == "water")
    local split = spawn("splitter", 9)
    open(split)
    assert(not state.elements.set_condition.visible)
    for i, name in ipairs({"requester-chest", "storage-chest", "loader"}) do
        local target = spawn(name, 10 + 4 * i)
        open(target)
        click(state.elements.set_condition)
        assert(target.get_control_behavior().circuit_condition.first_signal.name == "water", name)
    end
    local ghost = assert(player.surface.create_entity {name = "entity-ghost", inner_name = "inserter", force = player.force, position = {0, 8}})
    open(ghost)
    click(state.elements.set_condition)
    assert(ghost.get_control_behavior().circuit_condition.first_signal.name == "water")
    log("FHP PASS")
    script.finish_test(true)
end)
