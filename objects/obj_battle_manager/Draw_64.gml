// Фон полосок
draw_set_color(c_red);
draw_rectangle(200, 50, 600, 80, false);
draw_rectangle(200, 100, 600, 130, false);

// HP игрока
draw_set_color(c_green);
var hp_width = (player_hp / player_max_hp) * 400;
draw_rectangle(200, 50, 200 + hp_width, 80, false);

// HP босса
draw_set_color(c_red);
hp_width = (boss_hp / boss_max_hp) * 400;
draw_rectangle(200, 100, 200 + hp_width, 130, false);

// Текст
draw_set_color(c_white);
draw_text(200, 40, "ИГРОК: " + string(player_hp) + "/" + string(player_max_hp));
draw_text(200, 90, "БОСС: " + string(boss_hp) + "/" + string(boss_max_hp));
draw_text(200, 170, log_text);