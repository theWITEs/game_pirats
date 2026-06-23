// ========== ПАТРУЛИРОВАНИЕ ==========
// Движение
x += speed * patrol_direction;

// Разворот на границах
if (x >= patrol_end_x) {
    x = patrol_end_x;           // фиксируем на границе
    patrol_direction = -1;      // разворот влево
}
if (x <= patrol_start_x) {
    x = patrol_start_x;         // фиксируем на границе
    patrol_direction = 1;       // разворот вправо
}

// ========== ОБНАРУЖЕНИЕ ИГРОКА ==========
var dist = point_distance(x, y, obj_player_ship.x, obj_player_ship.y);
if (dist < detection_range && !alert) {
    alert = true;
    
    var msg = instance_create_layer(x, y, "Instances", obj_floating_text);
    msg.text = "⚠️ ВАС ЗАМЕТИЛИ! ⚠️";
    msg.life = 90;
    
    global.player_hp -= 1;
    game_active = false;
    alarm[0] = 30;
}