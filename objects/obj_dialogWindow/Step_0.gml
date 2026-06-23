if (!is_open) exit;

// Постепенный вывод текста
if (current_char < string_length(full_text)) {
    current_char += typing_speed;
    if (current_char > string_length(full_text)) {
        current_char = string_length(full_text);
        can_skip = true;
    }
    dialog_text = string_copy(full_text, 1, current_char);
} else {
    can_skip = true;
}

// Пропуск по пробелу
if (can_skip && (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left))) {
    current_step++;
    next_dialog();
}