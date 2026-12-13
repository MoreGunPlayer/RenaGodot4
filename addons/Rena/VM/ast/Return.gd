extends "AST.gd"



func _to_string():
    return 'Return'


func compiled(compiler, _offset: int) -> PackedByteArray:
    return PackedByteArray([compiler.BCode.RETURN])
