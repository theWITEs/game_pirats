// Проверяем расстояние до игрока
var dist = point_distance(x, y, obj_player_ship.x, obj_player_ship.y);

// Если игрок в радиусе обнаружения — активируемся
if (dist < detection_radius) {
    active = true;
}

// Если активен — двигаемся к игроку
if (active) {
    var dir = point_direction(x, y, obj_player_ship.x, obj_player_ship.y);
    x += lengthdir_x(speed_enemy, dir);
    y += lengthdir_y(speed_enemy, dir);
}

// Уменьшаем кулдаун атаки
if (attack_cooldown > 0) attack_cooldown--;