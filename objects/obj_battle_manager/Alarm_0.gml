// Атака босса
if (boss_poison > 0) {
    boss_hp -= 3;
    log_text = "Босс теряет 3 HP от яда!";
    boss_poison--;
} else {
    var dmg = boss_damage - player_defense;
    if (dmg < 1) dmg = 1;
    player_hp -= dmg;
    log_text = "Босс атакует! -" + string(dmg) + " HP";
}
player_defense = 0;
player_turn = true;
boss_turn_done = false;

// Проверка смерти
check_battle_end();