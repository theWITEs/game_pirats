if (!instance_exists(obj_player_ship)) {
    instance_create_layer(100, 400, "Instances", obj_player_ship);
}

if (instance_exists(obj_player_ship)) {
    obj_player_ship.game_active = true;
    obj_player_ship.x = 600;
    obj_player_ship.y = 400;
}

// Если босс должен исчезнуть — удаляем его
if (global.boss_should_disappear) {
    with (obj_final_boss) instance_destroy();
    global.boss_should_disappear = false;
}

// Активируем игрока
if (instance_exists(obj_player_ship)) {
    obj_player_ship.game_active = true;
}