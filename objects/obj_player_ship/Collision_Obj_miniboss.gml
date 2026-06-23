// Проверяем, что кодекс ещё не активирован
if (!global.codex_unlocked) {
    global.codex_unlocked = true;
    
    // Останавливаем игру на время выбора
    game_active = false;
    
    // Выбор пути (два вопроса)
    var choice1 = show_question("Путь Чести? (урон +2)");
    if (choice1) {
        global.codex_choice = "honor";
        global.damage_bonus = 2;
    } else {
        var choice2 = show_question("Путь Страха? (здоровье +2)");
        if (choice2) {
            global.codex_choice = "fear";
            global.player_hp += 2;
        } else {
            global.codex_choice = "cunning";
            global.speed_bonus = 2;
        }
    }
	if (global.codex_choice == "honor") global.codex_honor += 1;
else if (global.codex_choice == "fear") global.codex_fear += 1;
else if (global.codex_choice == "cunning") global.codex_cunning += 1;
    
    // Сообщение
    var msg = instance_create_layer(x, y, "Instances", obj_floating_text);
    msg.text = "КОДЕКС АКТИВИРОВАН! Выбран путь: " + global.codex_choice;
    msg.life = 180;
    msg.yy = y - 100;
    
    // Возобновляем игру
    game_active = true;
}