--Created by fangjieying 2003-5-17
--《飞刀术·摄魂月影》
--学会摄魂月影技能
--唐门，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(339)
	if(party ~= "tangmen") then							-- 不是唐门
		Msg2Player("Bạn nghiên cứu Phi Đao Thuật - Nhiếp Hồn Nguyệt ảnh được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是唐门但未到80级
		Msg2Player("Bạn nghiên cứu Phi Đao Thuật - Nhiếp Hồn Nguyệt ảnh được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Nhiếp Hồn - Tổ Chú, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(339,1)
		Msg2Player("Học được kỹ năng Nhiếp Hồn Nguyệt ảnh. ")
		return 0
	end
end