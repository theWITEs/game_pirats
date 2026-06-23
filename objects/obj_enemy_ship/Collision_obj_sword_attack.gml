hp -= other.damage;

var txt = instance_create_layer(x, y, "Instances", obj_floating_text);
txt.text = "-" + string(other.damage);
txt.life = 30;

if (hp <= 0) {
    global.enemies_killed += 1;
    global.score += 100;
    instance_destroy();
}

instance_destroy(other);