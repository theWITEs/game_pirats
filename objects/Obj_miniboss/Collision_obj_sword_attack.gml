// Получаем урон от меча игрока
var dmg = 2 + global.damage_bonus;
hp -= dmg;

// Всплывающий урон
var txt = instance_create_layer(x, y, "Instances", obj_floating_text);
txt.text = "-" + string(dmg);
txt.life = 30;

if (hp <= 0 && !is_dead) {
    is_dead = true;
    
    // Отключаем движение и атаку
    speed = 0;
    attack_cooldown = 999;
    
    // Принудительно ставим спрайт смерти
    sprite_index = spr_miniboss_death;
    image_index = 0;
    image_speed = 0.15;
    
    // Бонусы
    global.score += 500;
    global.boss_defeated = true;
    
    // Кодекс
    if (!global.codex_unlocked) {
        global.codex_unlocked = true;
        // твой код выбора
    }
    
    // Не уничтожаем сразу! Ждём анимацию
    alarm[0] = 60;  // 1 секунда
}
