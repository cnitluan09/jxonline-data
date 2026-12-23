--中原北区 汴京府 路人4英子对话
Include ("\\script\\event\\springfestival08\\allbrother\\findnpctask.lua")
function main(sel)
if allbrother_0801_CheckIsDialog(191) == 1 then
		allbrother_0801_FindNpcTaskDialog(191)
		return 0;
	end
Say("Anh Tử: Ta nói cho ngươi một bí mật này, lần trước ta và thằng mập chơi trò chốn tìm ở Thiết Tháp đã phát hiện ra một hang động. Nếu trốn vào trong đó thì không ai có thể tìm thấy! Đây là bí m ật chỉ có ta và ngươi biết thôi đấy nhé. Đừng có nói cho ai biết", 0);

end;

