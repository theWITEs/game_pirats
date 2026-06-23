// Если уже собран — выходим
if (collected) exit;

// Отмечаем, что собран
collected = true;

// Остальной код сбора
global.score += item_points;

var txt = instance_create_layer(x, y, "Instances", obj_floating_text);
txt.text = "+" + string(item_points) + " " + item_name;
txt.life = 60;

global.items_collected += 1;

/// Диалог для кольца
if (object_index == obj_ring && !global.dialog_shown) {
    global.dialog_shown = true;
    instance_create_layer(0, 0, "Instances", obj_dialogWindow);
}
instance_destroy();