--中原北区 汴京府 相国寺住持对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	
	if allbrother_0801_CheckIsDialog(190) == 1 then
		allbrother_0801_FindNpcTaskDialog(190)
		return 0;
	end
Say("Người đời lý ra phải tứ đại giai không, không màng chuyện nước, nhưng nhìn giang sơn suy tàn, sinh linh đồ thán, người đời sao mà khổ thế?", 0);
end;


