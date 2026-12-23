Include("\\script\\event\\other\\xunmashu\\class.lua")
Include("\\script\\lib\\awardtemplet.lua")
local tbItem = 
{
	{szName="Càn Khôn Giới Chỉ", nQuality=1, tbProp={0, 428}, nExpiredTime = 10080, nBindState = -2},
	
}
function main()
	
	if  CountFreeRoomByWH(2, 5, 1) < 1 then
		Talk(1, "", format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", 1, 2, 5))
		return 1
	end
	
	
	tbAwardTemplet:GiveAwardByList(%tbItem, "hongying baoxiang")
	
end