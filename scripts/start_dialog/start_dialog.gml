function start_dialog(_speaker, _avatar_left, _avatar_right, _text) {
    speaker_name = _speaker;
    spr_avatar_left = _avatar_left;
    spr_avatar_right = _avatar_right;
    full_text = _text;
    current_char = 0;
    can_skip = false;
    dialog_text = "";
}

function close_dialog() {
    is_open = false;
    instance_destroy();
}