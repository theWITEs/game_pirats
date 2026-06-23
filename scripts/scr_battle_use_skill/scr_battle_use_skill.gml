function use_skill() {
    switch(global.codex_choice) {
        case "honor":
            player_hp = min(player_max_hp, player_hp + 8);
            log_text = "Вы исцелились! +8 HP";
            break;
        case "fear":
            var dmg = (player_damage + irandom(2)) * 2;
            boss_hp -= dmg;
            log_text = "Вы нанесли " + string(dmg) + " урона в ярости!";
            break;
        case "cunning":
            boss_poison = 3;
            log_text = "Вы отравили босса! (-3 HP каждый ход)";
            break;
        default:
            var dmg = player_damage + irandom(3);
            boss_hp -= dmg;
            log_text = "Вы нанесли " + string(dmg) + " урона!";
    }
    log_timer = 60;
}