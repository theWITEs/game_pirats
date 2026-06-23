function open_dialogue(_timeline){
	var inst = instance_create_depth(0,0,-10000,obj_dialogWindow);
	inst.dialog_timeline = _timeline;
}