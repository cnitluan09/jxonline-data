--西北南区 凤翔府 路人23卖猪肉的对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
if allbrother_0801_CheckIsDialog(189) == 1 then
		allbrother_0801_FindNpcTaskDialog(189)
		return 0;
	end
Say("Thịt heo tươi ngon đây, không ngon không cần trả tiền.",0)

end;