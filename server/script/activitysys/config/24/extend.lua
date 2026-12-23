Include("\\script\\activitysys\\config\\24\\head.lua")
Include("\\script\\activitysys\\config\\24\\config.lua")

pActivity.tbRankTitle = 
{
	[1] = "Lăng Vân",
	[2] = "Tuyệt Thế",
	[3] = "Phá Quân",
	[4] = "Ngạo tuyết",
	[5] = "Kinh Lôi",
	[6] = "Ngự Phong",
	[7] = "Phệ Quang",
	[8] = "Khấp Thần",
	[9] = "Kình Thiên",
	[10] = "Vô Cực",
}
function pActivity:IsOpen()
	return nil;
end

function pActivity:CheckFortuneRank(nRank)
	local nCurRank = GetPlayerFortuneRank();
	if (type(nRank) ~= "number" or type(nCurRank) ~= "number" or
		nRank <= 0 or nRank > 10 or nCurRank <= 0 or nCurRank > 10 or
		nCurRank < nRank) then
	
		if (type(self.tbRankTitle[nRank]) == "string") then
			Talk(1,"",format("Ngươi cần phải đạt đến <color=red>%s<color> mới có thể mua đựoc vật phẩm này", self.tbRankTitle[nRank]));
		else
			Talk(1,"","Ngươi vẫn không thể mua vật phẩm này");
		end
		return nil;
	end
	
	return 1;
end