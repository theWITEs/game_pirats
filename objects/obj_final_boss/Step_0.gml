// ===== ПРОВЕРКА ОБНАРУЖЕНИЯ ИГРОКА =====
if (!active) {
    var dist = point_distance(x, y, obj_player_ship.x, obj_player_ship.y);
    if (dist < detection_radius) {
        active = true;
        speed = 1.5;  // просыпается и начинает двигаться
    }
}

// ===== ДВИЖЕНИЕ (только если активен) =====
if (active) {
    // Движение вправо-влево
    x += speed * direction;
    
    // Разворот на границах
    if (x >= right_limit) {
        x = right_limit;
        direction = -1;
    }
    if (x <= left_limit) {
        x = left_limit;
        direction = 1;
    }
}