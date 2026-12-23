--Created by fangjieying 2003-5-17
--《飞镖术·九宫飞星》
--学会九宫飞星技能
--唐门，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(342)
	if(party ~= "tangmen") then							-- 不是唐门
		Msg2Player("Bạn nghiên cứu Phi Tiêu Thuật-Cửu Cung Phi Tinh được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是唐门但未到80级
		Msg2Player("Bạn nghiên cứu Phi Tiêu Thuật-Cửu Cung Phi Tinh được nửa ngày, lĩnh ngộ được rất ít. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Phi Tiêu Thuật-Cửu Cung Phi Tinh, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(342,1)
		Msg2Player("Học được kỹ năng Cửu Cung Phi Tinh. ")
		return 0
	end
end