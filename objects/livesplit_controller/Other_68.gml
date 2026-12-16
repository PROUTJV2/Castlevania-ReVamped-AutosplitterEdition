if (async_load[? "id"] != ls_socket) exit;

switch (async_load[? "type"]) {
    case network_type_non_blocking_connect:
        ls_connected = async_load[? "succeeded"];
        if (!ls_connected) alarm[0] = 300;
        break;

    case network_type_disconnect:      // LiveSplit was closed mid-session
        ls_connected = false;
        alarm[0] = 300;
        break;

    case network_type_data:            // replies to get... commands
        show_debug_message(buffer_read(async_load[? "buffer"], buffer_text));
        break;
}