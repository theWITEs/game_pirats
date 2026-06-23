global.boss_defeated = true;
global.score += 1000;

// Удаляем все объекты боя
instance_destroy(obj_battle_manager);
instance_destroy(obj_battle_button);
instance_destroy(obj_battle_boss);

// Возвращаемся в rm_start БЕЗ перезагрузки
room_goto(rm_start);

global.score += 1000;

// Показываем финальную концовку
var ending = "";
switch(global.codex_choice) {
    case "honor": ending = "КОРОЛЬ-СУДЬЯ"; break;
    case "fear": ending = "ИМПЕРАТОР-ТИРАН"; break;
    case "cunning": ending = "СЕРЫЙ КАРДИНАЛ"; break;
    default: ending = "ВЕЧНАЯ СВОБОДА";
}

show_message(ending + "\nПОБЕДА! Демо-версия завершена.\nСчёт: " + string(global.score));
game_end();