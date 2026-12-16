if (current_time - last_send > 100) && (variable_global_exists("as_igt")){
    ls_send("pausegametime");
	ls_send("setgametime " + string_format(global.as_igt, 1, 3));
    last_send = current_time;
}