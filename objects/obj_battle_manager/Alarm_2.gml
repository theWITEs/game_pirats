// Дебафф: уменьшаем здоровье игрока навсегда
global.player_hp = max(1, global.player_hp - 2);
// Показываем сообщение
var msg = instance_create_layer(0, 0, "Instances", obj_floating_text);
msg.text = "ПОЗОРНО СБЕЖАЛ! -2 HP навсегда";
msg.life = 180;
room_goto(rm_start);