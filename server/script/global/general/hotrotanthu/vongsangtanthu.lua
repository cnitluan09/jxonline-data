Include("\\script\\global\\pgaming\\configserver\\configall.lua")
IL("TITLE");
--30  *24*60 tương đương 30 ngày, 18*60 tương đương 1 phút (30*24*60*18*60)
function VongSangTanThu()
	if (GetLevel() > GioiHanCapNhanHoTroVongSang) then
		Talk(1, "", "Đẳng cấp "..GioiHanCapNhanHoTroVongSang.." trở xuống mới có thể nhận được vòng sáng hỗ trợ này.")
	return end
	AddSkillState(314,12,1,60*60*18) -- 60 là 60 phút --12 level skill
	local _,nX32,nY32 = GetWorldPos()
	CastSkill(1204, 1, nX32*32, nY32*32)
	Msg2Player("Nhận trạng thái hồi phục "..TocDoHoiPhucMauVongSangHoTro.." máu và "..TocDoHoiPhucManaVongSangHoTro.." mana trong vòng 60 phút")
end