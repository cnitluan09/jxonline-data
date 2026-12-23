--Create by yfeng 2004-3-15
--Modified by fangjieying 2003-5-17
--《陷阱术·乱环击》
--学会乱环击技能
--唐门，80级以上可用
function main(sel)
	party = GetLastAddFaction()
	skill = HaveMagic(351)
	if(party ~= "tangmen") then							-- 不是唐门
		Msg2Player("Bạn nghiên cứu Hãm Tĩnh thuật - Loạn Hoàn Kích được nửa ngày, nhưng vẫn chưa lĩnh ngộ được gì. ")
		return 1
	elseif(GetLever < 80) then							-- 是唐门但未到80级
		Msg2Player("Bạn nghiên cứu Hãm Tĩnh thuật - Loạn Hoàn Kích được nửa ngày, lĩnh ngộ được rất ít, không hiệu quả. ")
		return 1
	elseif(skill ~= -1) then							-- 已学过该技能
		Msg2Player("Bạn đã nghiên cứu kỹ Hãm Tĩnh thuật - Loạn Hoàn Kích, nhưng vẫn chưa học được gì. ")
		return 1
	else
		AddMagic(351,0)
		Msg2Player("Học được kỹ năng Loạn Hoàn Kích. ")
		return 0
	end
end