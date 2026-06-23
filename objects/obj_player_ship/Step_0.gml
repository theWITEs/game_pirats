image_speed =0;
if (!game_active) exit;  // если игра заморожена — ничего не делаем

if (!game_active) {
    if (keyboard_check_pressed(ord("R"))) {
        game_restart();
    }
    exit;
}

var spd = 5;
if (variable_global_exists("damage_bonus")) {
    spd += global.damage_bonus;  // влияние Кодекса на скорость
}

// Определяем нажатия клавиш
right_move = keyboard_check(vk_right);
left_move = keyboard_check(vk_left);
up_move = keyboard_check(vk_up);
down_move = keyboard_check(vk_down);

if (right_move) {
    x += speed_player;
    sprite_index = player_sprites_right;
    image_speed = 1;
}
if (left_move) {
    x -= speed_player;
    sprite_index = player_sprites_left;
    image_speed = 1;
}
if (up_move) {
    y -= speed_player;
    sprite_index = player_sprites_up;
    image_speed = 1;
}
if (down_move) {
    y += speed_player;
    sprite_index = player_sprites_down;
    image_speed = 1;
}

// Атака мечом по ЛКМ
if (mouse_check_button_pressed(mb_left) && attack_cooldown == 0 && game_active) {
    // Создаём меч в позиции игрока
    var sword = instance_create_layer(x, y, "Instances", obj_sword_attack);

    // (Опционально) Здесь можно передать в меч бонус урона, если не хотите использовать глобальные переменные
    // sword.damage = 2 + global.damage_bonus;

    attack_cooldown = 15; // Устанавливаем задержку между атаками (0.25 сек)
}

if (attack_cooldown > 0) attack_cooldown--;

// ========== СООБЩЕНИЯ ПРИ УБИЙСТВАХ ==========
if (global.enemies_killed == 1 && !msg1_shown) {
    msg1_shown = true;
    show_debug_message("Громила: 'Найди компас...'");
    // Если хотите текст на экране, создайте obj_floating_text
}

if (global.enemies_killed == 2 && !msg2_shown) {
    msg2_shown = true;
    show_debug_message("Лейтенант Бартоломью: 'Сдавайся, щенок!'");
}

if (global.enemies_killed == 3 && !msg3_shown) {
    msg3_shown = true;
    show_debug_message("Голос: 'Ты близко к цели...'");
}

if (global.score >= 500 && !global.game_won) {
    global.game_won = true;
    
    // Всплывающий текст вместо окна
    var msg = instance_create_layer(x, y, "Instances", obj_floating_text);
    msg.text = "ПОБЕДА! Вы набрали " + string(global.score) + " очков!";
    msg.life = 180;
    msg.yy = y - 100;
    
    // Показываем сообщение в консоль (для отладки)
    show_debug_message("ПОБЕДА! Счёт: " + string(global.score));
}

// Если убиты все обычные враги и мини-босс ещё не появился
if (global.enemies_killed >= global.total_enemies && !global.miniboss_spawned) {
    global.miniboss_spawned = true;
    
    // Создаём мини-босса в указанных координатах
    var miniboss = instance_create_layer(960, 160, "Instances", Obj_miniboss);
    
    // Сообщение о появлении
    var msg = instance_create_layer(960, 160, "Instances", obj_floating_text);
    msg.text = "⚔️ МИНИ-БОСС ПОЯВИЛСЯ! ⚔️";
    msg.life = 120;
    msg.yy = y - 100;
}


