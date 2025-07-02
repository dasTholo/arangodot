@tool
extends EditorPlugin

var arango_client : ArangoClient

func _enter_tree():
    # arango_client = ArangoClient.new()
    # add_tool_control("ArangoDB", arango_client)
    pass
    
func _exit_tree():
    # remove_tool_control("ArangoDB")
    pass