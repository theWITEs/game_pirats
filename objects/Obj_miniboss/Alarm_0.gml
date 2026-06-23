if (hp <= 0 && !is_dead) {
    is_dead = true;
    sprite_index = spr_miniboss_death;
    image_index = 0;
    image_speed = 0.15;
    speed = 0;
    
    // ... бонусы, кодекс ...
    
    alarm[0] = 30;  // 0.5 секунды
}
// После анимации смерти — удаляем босса
instance_destroy();