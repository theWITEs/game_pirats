hp = 30;
speed = 0;               // пока не двигается
active = false;          // спит
detection_radius = 200;  // радиус обнаружения

// Границы движения (когда проснётся)
direction = 1;
left_limit = x - 200;
right_limit = x + 200;

// Визуал
sprite_index = spr_final_boss_walk;
image_speed = 0.15;