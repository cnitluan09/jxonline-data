Include("\\script\\lib\\awardtemplet.lua")
local tbItem = 
{
	{szName="Kim Đơn Chân Kinh", tbProp={6, 1, 2217, 1, 0, 0}, nExpiredTime = 10080},
	-- {szName="Hồng ảnh Bảo Rương", tbProp={6, 1, 2218, 1, 0, 0} , nBindState = -2},
}
function main()
	
	
	if  CountFreeRoomByWH(1, 1, 1) < 1 then
		Talk(1, "", format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", 1, 1, 1))
		return 1
	end
	
	
	tbAwardTemplet:GiveAwardByList(%tbItem, "jindanbaoxiang")
	
end