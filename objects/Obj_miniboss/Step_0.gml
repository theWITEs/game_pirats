// Если умер — не двигаемся и не атакуем
if (is_dead) {
    // Принудительно удерживаем анимацию смерти
    if (sprite_index != spr_miniboss_death) {
        sprite_index = spr_miniboss_death;
        image_index = 0;
        image_speed = 0.15;
    }
    exit;
}

// Переключение состояний
switch(state) {
    case "walk":
        // Движение к игроку
        var dir = point_direction(x, y, obj_player_ship.x, obj_player_ship.y);
        x += lengthdir_x(speed, dir);
        y += lengthdir_y(speed, dir);
        
        // Проверка: игрок в зоне атаки?
        var dist = point_distance(x, y, obj_player_ship.x, obj_player_ship.y);
        if (dist < attack_range && attack_cooldown == 0) {
            state = "attack";
            sprite_index = spr_miniboss_attack;
            image_index = 0;
            image_speed = 0.2;
        }
        break;
        
    case "attack":
        // Анимация атаки. Когда закончится — наносим урон
        if (image_index >= image_number - 1 && image_speed > 0) {
            // Наносим урон игроку
            global.player_hp -= attack_damage;
            
            // Визуальный эффект
            var txt = instance_create_layer(x, y, "Instances", obj_floating_text);
            txt.text = "-" + string(attack_damage);
            txt.life = 30;
            txt.yy = y - 50;
            
            // Возврат к ходьбе
            state = "walk";
            sprite_index = spr_miniboss_walk;
            attack_cooldown = 60;  // пауза между атаками
        }
        break;
        
    case "death":
        // Ничего не делаем, ждём окончания анимации
        break;
}

// Уменьшаем кулдаун атаки
if (attack_cooldown > 0) attack_cooldown--;