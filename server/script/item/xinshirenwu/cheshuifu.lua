function GetDesc(nItem)
	return ""
end

function main(nItem)
	local nMapId, nX, nY = GetWorldPos()
	if nMapId ~= 395 then
		Msg2Player("Vật phẩm này chỉ được sử dụng trong bản đồ Thiên Bảo Khố")
		return 1
	end
	
	local tbList,nCount = GetAroundNpcList(20, 8)--距离20大概为一屏范围
	for i = 1,nCount do
		local nNpcIndex = tbList[i]
		local nNpcId = GetNpcSettingIdx(nNpcIndex)
		if nNpcId == 849 then
			local szNpcName = GetNpcName(nNpcIndex)
			Msg2Player(szNpcName.."Kháng băng của đã giảm xuống")
			AddNpcSkillState(nNpcIndex, 1040, 1, 1, 18 * 60 * 60)
		end
	end
	
	Msg2Player("Ngươi sử dụng một Triệt Thủy Phù")
	WriteLog(format("Account:%s[Name:%s] sử dụng Triệt Băng Phù.",
				GetAccount(),
				GetName())
			);
	return
end
