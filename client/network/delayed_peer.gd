class_name DelayedPeer
extends MultiplayerPeerExtension
## Passes everything on to a real connection to the server, but later. For testing a slow
## connection, in debug builds only.
##
## Every message waits equally long, so they stay in order.


class Packet:
	var due_at: int
	var data: PackedByteArray
	var peer_id: int
	var channel: int
	var mode: MultiplayerPeer.TransferMode


var _connection: MultiplayerPeer
## How long a message waits in each direction, in microseconds.
var _wait: int
var _incoming: Array[Packet] = []
var _outgoing: Array[Packet] = []
## The server, if it closed the connection while messages from it were still waiting.
var _lost_peer_id: int = 0

var _target_peer: int = 0
var _channel: int = 0
var _mode: MultiplayerPeer.TransferMode = MultiplayerPeer.TRANSFER_MODE_RELIABLE


## Adds [param milliseconds] to the way there and back together, half in each direction.
func _init(connection: MultiplayerPeer, milliseconds: int) -> void:
	_connection = connection
	_wait = milliseconds * 1000 / 2
	_connection.peer_connected.connect(_on_peer_connected)
	_connection.peer_disconnected.connect(_on_peer_disconnected)


func _poll() -> void:
	_send_due_packets()
	_connection.poll()
	while _connection.get_available_packet_count() > 0:
		var packet: Packet = Packet.new()
		packet.due_at = Time.get_ticks_usec() + _wait
		packet.peer_id = _connection.get_packet_peer()
		packet.channel = _connection.get_packet_channel()
		packet.mode = _connection.get_packet_mode()
		packet.data = _connection.get_packet()
		_incoming.append(packet)
	if _lost_peer_id != 0 and _incoming.is_empty():
		var peer_id: int = _lost_peer_id
		_lost_peer_id = 0
		peer_disconnected.emit(peer_id)


func _send_due_packets() -> void:
	if _connection.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED:
		_outgoing.clear()
	while not _outgoing.is_empty() and _outgoing[0].due_at <= Time.get_ticks_usec():
		var packet: Packet = _outgoing.pop_front()
		_connection.set_target_peer(packet.peer_id)
		_connection.transfer_channel = packet.channel
		_connection.transfer_mode = packet.mode
		_connection.put_packet(packet.data)


func _put_packet_script(data: PackedByteArray) -> Error:
	if _connection.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED:
		return ERR_UNCONFIGURED
	var packet: Packet = Packet.new()
	packet.due_at = Time.get_ticks_usec() + _wait
	packet.data = data
	packet.peer_id = _target_peer
	packet.channel = _channel
	packet.mode = _mode
	_outgoing.append(packet)
	return OK


func _get_available_packet_count() -> int:
	var count: int = 0
	var now: int = Time.get_ticks_usec()
	for packet: Packet in _incoming:
		if packet.due_at > now:
			break
		count += 1
	return count


func _get_packet_script() -> PackedByteArray:
	if _incoming.is_empty():
		return PackedByteArray()
	var packet: Packet = _incoming.pop_front()
	return packet.data


func _get_packet_peer() -> int:
	return 0 if _incoming.is_empty() else _incoming[0].peer_id


func _get_packet_channel() -> int:
	return 0 if _incoming.is_empty() else _incoming[0].channel


func _get_packet_mode() -> MultiplayerPeer.TransferMode:
	return MultiplayerPeer.TRANSFER_MODE_RELIABLE if _incoming.is_empty() else _incoming[0].mode


func _get_connection_status() -> MultiplayerPeer.ConnectionStatus:
	# The last messages of the server still have to arrive.
	if _lost_peer_id != 0:
		return MultiplayerPeer.CONNECTION_CONNECTED
	return _connection.get_connection_status()


func _close() -> void:
	_incoming.clear()
	_outgoing.clear()
	_lost_peer_id = 0
	_connection.close()


func _disconnect_peer(peer_id: int, force: bool) -> void:
	_connection.disconnect_peer(peer_id, force)


func _get_max_packet_size() -> int:
	# Godot has no way to ask the real connection. This is the largest packet it can send.
	return 1 << 24


func _get_unique_id() -> int:
	return _connection.get_unique_id()


func _is_server() -> bool:
	return false


func _is_server_relay_supported() -> bool:
	return _connection.is_server_relay_supported()


func _is_refusing_new_connections() -> bool:
	return _connection.refuse_new_connections


func _set_refuse_new_connections(enable: bool) -> void:
	_connection.refuse_new_connections = enable


func _set_target_peer(peer_id: int) -> void:
	_target_peer = peer_id


func _get_transfer_channel() -> int:
	return _channel


func _set_transfer_channel(channel: int) -> void:
	_channel = channel


func _get_transfer_mode() -> MultiplayerPeer.TransferMode:
	return _mode


func _set_transfer_mode(mode: MultiplayerPeer.TransferMode) -> void:
	_mode = mode


func _on_peer_connected(peer_id: int) -> void:
	peer_connected.emit(peer_id)


func _on_peer_disconnected(peer_id: int) -> void:
	_lost_peer_id = peer_id
