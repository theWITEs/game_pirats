if (!is_open) exit;

// ===== ОКНО КОДЕКСА (УВЕЛИЧЕННОЕ) =====
var wx = 200;        // ← сместили влево
var wy = 80;         // ← сместили выше
var ww = 600;        // ← шире
var wh = 600;        // ← выше

// Фон (растягиваем спрайт под размеры)
draw_sprite_stretched(spr_codex_bg, 0, wx, wy, ww, wh);

// Заголовок
draw_set_color(c_black);
draw_set_font(font_main);
draw_set_halign(fa_center);
draw_text(wx + ww/2, wy + 120, "ПИРАТСКИЙ КОДЕКС");

// Пути (увеличили отступы)
draw_set_halign(fa_left);
draw_set_color(c_black);
draw_text(wx + 100, wy + 250, "ЧЕСТЬ:     " + string(global.codex_honor) + "/3");
draw_text(wx + 100, wy + 300, "СТРАХ:     " + string(global.codex_fear) + "/3");
draw_text(wx + 80, wy + 370, "ХИТРОСТЬ:  " + string(global.codex_cunning) + "/3");

// Подсказка
draw_set_color(c_gray);
draw_set_halign(fa_right);
draw_text(wx + ww - 20, wy + wh - 20, "[ESC] закрыть");