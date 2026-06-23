// Характеристики
player_hp = 20;
player_max_hp = 20;
player_damage = 4;
boss_hp = 30;
boss_max_hp = 30;
boss_damage = 5;
player_defense = 0;
boss_poison = 0;
path = global.codex_choice;

// Состояние
player_turn = true;
battle_over = false;
boss_turn_done = false;
log_text = "Бой начинается!";

function player_attack() {
    if (!player_turn || battle_over) return;
    var dmg = player_damage + irandom(3);
    boss_hp -= dmg;
    log_text = "Вы нанесли " + string(dmg) + " урона!";
    check_battle_end();
    if (!battle_over) player_turn = false;
}

function player_defend() {
    if (!player_turn || battle_over) return;
    player_defense = 3;
    log_text = "Вы заняли защитную стойку!";
    player_turn = false;
}

function player_skill() {
    if (!player_turn || battle_over) return;
    switch(path) {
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
            log_text = "Вы отравили босса!";
            break;
    }
    check_battle_end();
    if (!battle_over) player_turn = false;
}

function check_battle_end() {
    if (boss_hp <= 0) {
        battle_over = true;
        log_text = "ПОБЕДА!";
        alarm[1] = 60;
    } else if (player_hp <= 0) {
        battle_over = true;
        log_text = "ПОРАЖЕНИЕ...";
        alarm[2] = 60;
    }
}
