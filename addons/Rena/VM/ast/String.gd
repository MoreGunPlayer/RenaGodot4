extends "Value.gd"



func _init(t):
	super(t)
	pass


func _to_string():
	return 'String<%s>' % [self.value]


func compiled(compiler, _offset: int) -> PackedByteArray:
	var bytes_io = StreamPeerBuffer.new()
	compiler.put_constant(self.value, bytes_io)
	return bytes_io.data_array
