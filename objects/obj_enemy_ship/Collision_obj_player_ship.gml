if (attack_cooldown > 0) exit;

global.player_hp -= 1;

var txt = instance_create_layer(x, y, "Instances", obj_floating_text);
txt.text = "-1 ЖИЗНЬ";
txt.life = 30;

attack_cooldown = attack_cooldown_max;

if (global.player_hp <= 0) {
    game_restart();
}