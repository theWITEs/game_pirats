// Рисуем кнопку
if (button_action == "attack") draw_sprite(spr_btn_attack, 0, button_x, button_y);
else if (button_action == "defend") draw_sprite(spr_btn_defend, 0, button_x, button_y);
else if (button_action == "skill") draw_sprite(spr_btn_skill, 0, button_x, button_y);

// Подсветка при наведении
if (is_hover) {
    draw_set_alpha(0.5);
    draw_rectangle(button_x, button_y, button_x + 100, button_y + 50, false);
    draw_set_alpha(1);
}