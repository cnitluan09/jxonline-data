--西南北区 成都府 路人20茶摊老板对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
	if allbrother_0801_CheckIsDialog(185) == 1 then
		allbrother_0801_FindNpcTaskDialog(185)
		return 0;
	end
Say("Muốn uống trà gì? Một ấm trà Mao Tiêm nhé?",0)

end;
