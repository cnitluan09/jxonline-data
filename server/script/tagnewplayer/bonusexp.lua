Include("\\script\\tagnewplayer\\func_check.lua");
function GetLevel165()
	if (CheckObject() ~= 3) then
		Talk(1, "", "Xin hãy kiểm tra lại điều kiện tham gia.");
		return
	end
	if (CheckGetItem(NWP_EXTPOINT, NWP_E5_BIT_GetLevel165) ~= 1) then
			Talk(1, "", "Phần thưởng này chỉ nhận 1 lần !");
			return
	end
	SetBit2GetItem(NWP_EXTPOINT, NWP_E5_BIT_GetLevel165, 1)
	LevelUp(165)
	Msg2Player("Đại hiệp vừa được thăng lên cấp 165")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."nhận phần thưởng thăng 165 cấp")
end


function GetLevel120()
	if (CheckObject() ~= 1) then
		Talk(1, "", "Xin hãy kiểm tra lại điều kiện tham gia.");
		return
	end
	if (CheckGetItem(NWP_EXTPOINT, NWP_E5_BIT_GetLevel120) ~= 1) then
			Talk(1, "", "Phần thưởng này chỉ nhận 1 lần !");
			return
	end
	SetBit2GetItem(NWP_EXTPOINT, NWP_E5_BIT_GetLevel120, 1)
	LevelUp(120)
	Msg2Player("Đại hiệp vừa được thăng lên cấp 120")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."nhận phần thưởng thăng 120 cấp sau khi trùng sinh lần 1")
end
