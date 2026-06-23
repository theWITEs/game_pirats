// Выбор пути (если ещё не выбран)
if (!global.codex_unlocked) {
    var choice1 = show_question("Путь Чести? (урон +2)");
    if (choice1) global.codex_choice = "honor";
    else {
        var choice2 = show_question("Путь Страха? (здоровье +2)");
        if (choice2) global.codex_choice = "fear";
        else global.codex_choice = "cunning";
    }
    global.codex_unlocked = true;
}

global.player_x = obj_player_ship.x;
global.player_y = obj_player_ship.y;
global.boss_hp = hp;
// Если босс ещё не активен — не запускаем бой
if (!active) exit;
// Останавливаем игрока
obj_player_ship.game_active = false;
room_goto(rm_battle);
