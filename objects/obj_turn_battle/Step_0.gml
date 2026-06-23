if (!in_battle) exit;
if (battle_over) exit;

// Уменьшаем таймер лога
if (log_timer > 0) log_timer--;
if (log_timer <= 0) log_text = "";

// Ход игрока
if (player_turn) {
    // Обработка нажатий
    if (keyboard_check_pressed(vk_1)) {
        // АТАКА
        var dmg = player_damage + irandom(3);
        boss_hp -= dmg;
        log_text = "Вы нанесли " + string(dmg) + " урона!";
        log_timer = 60;
        player_turn = false;
    }
    else if (keyboard_check_pressed(vk_2)) {
        // ЗАЩИТА
        player_defense = 3;
        log_text = "Вы заняли защитную стойку! (следующая атака -3 урона)";
        log_timer = 60;
        player_turn = false;
    }
    else if (keyboard_check_pressed(vk_3)) {
        // ОСОБОЕ УМЕНИЕ
        use_skill();
        player_turn = false;
    }
}
else {
    // Ход босса (небольшая задержка)
    if (keyboard_check_pressed(vk_anykey)) {
        boss_turn();
        player_turn = true;
    }
    else {
        draw_set_color(c_white);
        draw_text(room_width/2 - 100, 450, "Нажмите любую клавишу...");
    }
}

// Проверка смерти
if (boss_hp <= 0) {
    battle_over = true;
    log_text = "ПОБЕДА! Босс повержен!";
    global.score += 1000;
    global.boss_defeated = true;
    alarm[0] = 90;
}
else if (player_hp <= 0) {
    battle_over = true;
    log_text = "ПОРАЖЕНИЕ...";
    alarm[0] = 90;
}