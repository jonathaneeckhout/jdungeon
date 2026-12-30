extends GutTest
## Sends packets over a real connection, with the delay on the side of the client.

const PORT: int = 19081
const TIMEOUT: float = 5.0
const DELAY: int = 300

var _server: WebSocketMultiplayerPeer
var _client: DelayedPeer


func before_each() -> void:
	_server = WebSocketMultiplayerPeer.new()
	_server.create_server(PORT, "127.0.0.1")
	var connection: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()
	connection.create_client("ws://127.0.0.1:%d" % PORT)
	_client = DelayedPeer.new(connection, DELAY)
	watch_signals(_client)
	assert_true(await wait_until(_is_connected, TIMEOUT))


func after_each() -> void:
	_client.close()
	_server.close()


func test_half_of_the_delay_is_added_in_each_direction() -> void:
	var there: float = await _measure(_client, _server)
	var back: float = await _measure(_server, _client)

	assert_between(there, 0.15, 0.25)
	assert_between(back, 0.15, 0.25)


func test_messages_stay_in_order() -> void:
	for number: int in 20:
		_send(_client, number)
		_send(_server, number)
		await wait_process_frames(1)

	assert_eq(await _receive(_server, 20), range(20))
	assert_eq(await _receive(_client, 20), range(20))


func test_the_last_messages_arrive_before_the_connection_is_lost() -> void:
	_send(_server, 7)
	await wait_seconds(0.05)
	_poll()
	_server.disconnect_peer(_client.get_unique_id())

	assert_eq(await _receive(_client, 1), [7])
	assert_signal_not_emitted(_client, "peer_disconnected")
	assert_true(await wait_until(_is_disconnected, TIMEOUT))
	assert_signal_emitted_with_parameters(_client, "peer_disconnected", [1])


func _poll() -> void:
	_server.poll()
	_client.poll()


func _is_connected() -> bool:
	_poll()
	return (
		_client.get_connection_status() == MultiplayerPeer.CONNECTION_CONNECTED
		and get_signal_emit_count(_client, "peer_connected") == 1
	)


func _is_disconnected() -> bool:
	_poll()
	return _client.get_connection_status() == MultiplayerPeer.CONNECTION_DISCONNECTED


func _send(from: MultiplayerPeer, number: int) -> void:
	from.set_target_peer(MultiplayerPeer.TARGET_PEER_BROADCAST)
	from.put_packet(var_to_bytes(number))


func _receive(to: MultiplayerPeer, count: int) -> Array:
	var numbers: Array = []
	var receive_all: Callable = func() -> bool:
		_poll()
		while to.get_available_packet_count() > 0:
			numbers.append(bytes_to_var(to.get_packet()))
		return numbers.size() >= count
	await wait_until(receive_all, TIMEOUT)
	return numbers


## Returns how many seconds a message takes.
func _measure(from: MultiplayerPeer, to: MultiplayerPeer) -> float:
	var start: int = Time.get_ticks_usec()
	_send(from, 1)
	await _receive(to, 1)
	return (Time.get_ticks_usec() - start) / 1_000_000.0
