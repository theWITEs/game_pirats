function next_dialog() {
    current_step++;
    
    // Здесь будут данные из таймлайна
    switch(current_step) {
        case 1:
            start_dialog(
                "Громила",
                spr_avatar_gromila,
                spr_avatar_hero,
                "Ты выжил... Я рад. Слушай внимательно, времени мало."
            );
            break;
        case 2:
            start_dialog(
                "Громила",
                spr_avatar_gromila,
                spr_avatar_hero,
                "Твой отец оставил тебе три вещи. Найди их. Компас, дневник и перстень."
            );
            break;
        case 3:
            start_dialog(
                "Громила",
                spr_avatar_gromila,
                spr_avatar_hero,
                "Они укажут путь к артефакту. Стань королём пиратов..."
            );
            break;
        case 4:
            start_dialog(
                "Громила",
                spr_avatar_gromila,
                spr_avatar_hero,
                "А теперь уходи. Бартоломью уже близко..."
            );
            break;
        default:
            close_dialog();
            break;
    }
}