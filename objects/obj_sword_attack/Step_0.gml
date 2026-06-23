if (attack_done) exit;   // Если уже атаковали, выходим

// Забираем бонус урона от Кодекса, если он есть
var bonus = 0;
if (variable_global_exists("damage_bonus")) {
    bonus = global.damage_bonus;
}
var total_damage = damage + bonus; // Итоговый урон

// Находим всех врагов в радиусе
var list = ds_list_create();
collision_circle_list(x, y, radius, obj_enemy_ship, false, true, list, false);

if (ds_list_size(list) > 0) {
    // Проходим по списку и наносим урон каждому врагу
    for (var i = 0; i < ds_list_size(list); i++) {
        var enemy = ds_list_find_value(list, i);
        enemy.hp -= total_damage; // Наносим урон

        // Визуальный эффект: показываем урон над врагом
        var txt = instance_create_layer(enemy.x, enemy.y, "Instances", obj_floating_text);
        txt.text = "-" + string(total_damage);
        txt.life = 30;
    }
    attack_done = true; // Атака выполнена
}

ds_list_destroy(list); // Очищаем список, чтобы не было утечек памяти

life -= 1;
if (life <= 0) instance_destroy();