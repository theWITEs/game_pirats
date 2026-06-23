if (!in_battle) exit;

// Фон
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(0.8);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);

// Полоски здоровья
draw_set_color(c_red);
draw_rectangle(200, 50, 200 + 400, 80, false);
draw_rectangle(200, 100, 200 + 400, 130, false);

draw_set_color(c_green);
var hp_width = (player_hp / player_max_hp) * 400;
draw_rectangle(200, 50, 200 + hp_width, 80, false);

hp_width = (boss_hp / boss_max_hp) * 400;
draw_rectangle(200, 100, 200 + hp_width, 130, false);

draw_set_color(c_white);
draw_text(200, 40, "ИГРОК: " + string(player_hp) + "/" + string(player_max_hp));
draw_text(200, 90, "БОСС: " + string(boss_hp) + "/" + string(boss_max_hp));

// Лог боя
draw_set_color(c_yellow);
draw_text(200, 170, "=== ЛОГ БОЯ ===");
draw_set_color(c_white);
draw_text(200, 200, log_text);

// Меню выбора
if (player_turn && !battle_over) {
    draw_set_color(c_white);
    draw_rectangle(200, 300, 200 + 300, 400, false);
    draw_text(210, 320, "ВАШ ХОД!");
    draw_text(210, 350, "[1] АТАКОВАТЬ");
    draw_text(210, 370, "[2] ЗАЩИТИТЬСЯ");
    draw_text(210, 390, "[3] ОСОБОЕ УМЕНИЕ");
}