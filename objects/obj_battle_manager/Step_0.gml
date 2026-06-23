if (battle_over) exit;

if (!player_turn) {
    // Ход босса (задержка 1 секунда)
    if (!boss_turn_done) {
        boss_turn_done = true;
        alarm[0] = 30;  // 0.5 секунды
    }
}