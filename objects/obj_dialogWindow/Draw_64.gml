// ===== РАЗМЕРЫ ОКНА =====
var win_x = 0;
var win_y = display_get_gui_height() - 200;
var win_w = display_get_gui_width();
var win_h = 200;

// ===== ФОН (СПРАЙТ) =====
draw_sprite_stretched(spr_dialog_bg, 0, win_x, win_y, win_w, win_h);

// ===== ИМЯ ГОВОРЯЩЕГО =====
draw_set_color(c_black);
draw_set_font(font_main);
draw_set_halign(fa_left);
draw_text(win_x + 20, win_y + 15, speaker_name);

// ===== ТЕКСТ =====
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text_ext(win_x + 20, win_y + 50, dialog_text, 22, win_w - 40);

// ===== ПОДСКАЗКА =====
draw_set_color(c_ltgray);
draw_set_halign(fa_right);
draw_text(win_x + win_w - 20, win_y + win_h - 25, "[ПРОБЕЛ]");