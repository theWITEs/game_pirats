// ===== ПРОВЕРКА НАВЕДЕНИЯ =====
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

// Используем button_x и button_y (те же, что в Draw GUI)
var bx = button_x;
var by = button_y;

is_hover = (mx > bx && mx < bx + 100 && my > by && my < by + 50);

// ===== КЛИК =====
if (is_hover && mouse_check_button_pressed(mb_left)) {
    var manager = instance_find(obj_battle_manager, 0);
    if (manager != noone) {
        switch(button_action) {
            case "attack": manager.player_attack(); break;
            case "defend": manager.player_defend(); break;
            case "skill": manager.player_skill(); break;
        }
    }
}