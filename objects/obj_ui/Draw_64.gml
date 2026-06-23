// ========== НАСТРОЙКИ ==========
draw_set_font(font_main);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// ========== ПОЛОСКА ЗДОРОВЬЯ ==========
var max_hp = 25;
var current_hp = global.player_hp;

if (current_hp > max_hp) current_hp = max_hp;
if (current_hp < 0) current_hp = 0;

var hp_per_section = 5;
var frame = floor((max_hp - current_hp) / hp_per_section);
frame = clamp(frame, 0, 5);

draw_sprite(spr_lifebar, frame, 20, -20);

// ========== ТЕКСТ ЗДОРОВЬЯ ==========
draw_set_color(c_white);
draw_text(320, 5, string(current_hp) + "/" + string(max_hp));

// ========== СЧЁТ С МОНЕТКОЙ ==========
draw_sprite(Spr_money, 0, 50, 50);
draw_set_color(c_yellow);
draw_text(115, 50, string(global.score));

// ========== ПОЛОСКА ПРЕДМЕТОВ ==========
draw_sprite(spr_itemsbar, global.items_collected, 410, 0);

// ========== СТАТИСТИКА ==========
draw_set_color(c_white);
draw_text(40, 95, "УБИТО: " + string(global.enemies_killed));

// ========== ПОДСКАЗКИ ==========
draw_set_color(c_ltgray);
draw_text(20, display_get_gui_height() - 50, "Стрелки = движение | ЛКМ = удар");

// ===== ИКОНКА КНИГИ (ВЫЗОВ КОДЕКСА) =====
draw_sprite(spr_book, 0, 50, 55);
// ===== КЛИК ПО ИКОНКЕ КНИГИ =====
if (mouse_check_button_pressed(mb_left)) {
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);
    // Координаты иконки книги: x=200, y=20, размер 32×32
    if (mx > 50 && mx < 50 + 32 && my > 55 && my < 55 + 32) {
        // Открываем/закрываем Кодекс
        if (instance_exists(obj_codex)) {
            with (obj_codex) {
                is_open = !is_open;
            }
        } else {
            // Если объект не существует — создаём
            var codex = instance_create_layer(0, 0, "Instances", obj_codex);
            codex.is_open = true;
        }
    }
}