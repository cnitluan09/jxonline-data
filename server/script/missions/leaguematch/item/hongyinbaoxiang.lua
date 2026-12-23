Include("\\script\\lib\\awardtemplet.lua")
local tbItem = 
{
	-- {szName="[Hoàn Mỹ] Hồng ảnh Trầm Viên Vãn Túy", nQuality=1, tbProp={0, 536}, nExpiredTime = 86400, nBindState = -2},
	-- {szName="[Hoàn Mỹ] Hồng ảnh Kiếm Qua Tây Phương", nQuality=1, tbProp={0, 537}, nExpiredTime = 86400, nBindState = -2},
	-- {szName="[Hoàn Mỹ] Hồng ảnh Mục Túc Tương Vong", nQuality=1, tbProp={0, 538}, nExpiredTime = 86400, nBindState = -2},
	-- {szName="[Hoàn Mỹ] Hồng ảnh Hồng Tụ Chiêu", nQuality=1, tbProp={0, 539}, nExpiredTime = 86400, nBindState = -2},
}
function main()
	
	if  CountFreeRoomByWH(2, 5, 1) < 1 then
		Talk(1, "", format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", 1, 2, 5))
		return 1
	end
	
	
	tbAwardTemplet:GiveAwardByList(%tbItem, "hongying baoxiang")
	
end