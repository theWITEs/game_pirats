// Движение
x += speed * direction;

// Разворот на границах
if (x >= end_x) {
    x = end_x;
    direction = -1;
} else if (x <= start_x) {
    x = start_x;
    direction = 1;
}

// Фиксация Y
y = start_y;

// Обнаружение игрока
var dist = point_distance(x, y, obj_player_ship.x, obj_player_ship.y);
if (dist < 50 && !caught) {
    caught = true;
    
    var msg = instance_create_layer(x, y, "Instances", obj_floating_text);
    msg.text = "⚠️ ВАС ПОЙМАЛИ! ПЕРЕЗАГРУЗКА... ⚠️";
    msg.life = 60;
    
    game_active = false;
    alarm[0] = 60;
}