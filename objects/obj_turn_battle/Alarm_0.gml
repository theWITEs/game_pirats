instance_destroy();
if (global.boss_defeated) {
    // Показать концовку
    var ending = "";
    switch(path) {
        case "honor": ending = "КОРОЛЬ-СУДЬЯ"; break;
        case "fear": ending = "ИМПЕРАТОР-ТИРАН"; break;
        case "cunning": ending = "СЕРЫЙ КАРДИНАЛ"; break;
        default: ending = "ВЕЧНАЯ СВОБОДА";
    }
    show_message(ending + "\nЭта версия завершена!");
    game_end();
} else {
    show_message("ПОРАЖЕНИЕ!\nНажмите R для перезапуска");
}