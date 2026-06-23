function boss_turn() {
    if (boss_poison > 0) {
        boss_hp -= 3;
        log_text = "Босс теряет 3 HP от яда!";
        boss_poison--;
        log_timer = 60;
        return;
    }
    
    var dmg = boss_damage - player_defense;
    if (dmg < 1) dmg = 1;
    player_hp -= dmg;
    
    log_text = "Босс атакует! -" + string(dmg) + " HP";
    log_timer = 60;
    
    player_defense = 0;
}