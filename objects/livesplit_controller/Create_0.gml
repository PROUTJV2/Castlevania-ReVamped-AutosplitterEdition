ls_socket = -1;
ls_connected = false;
ls_buf = buffer_create(256, buffer_grow, 1);
ls_try_connect();
last_send = 0

function ls_try_connect() {
    if (ls_socket >= 0) network_destroy(ls_socket);
    ls_socket = network_create_socket(network_socket_tcp);
    network_connect_raw_async(ls_socket, "127.0.0.1", 16834);
}
function ls_send(cmd) {
    if (!ls_connected) exit;
    buffer_seek(ls_buf, buffer_seek_start, 0);
    buffer_write(ls_buf, buffer_text, cmd + "\r\n");
    if (network_send_raw(ls_socket, ls_buf, buffer_tell(ls_buf)) < 0) {
        ls_connected = false;
        alarm[0] = 300;
    }
}