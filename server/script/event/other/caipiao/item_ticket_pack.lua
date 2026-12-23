Include("\\script\\event\\other\\caipiao\\head_gs.lua")


function main()
	
	
	
	if tbCaiPiao:UseCailuLimit() ~= 1 then
		return 1
	end
	
	local nWidth, nHeight, nCount = 1,1,2
	--判断背包空间
	if CountFreeRoomByWH(nWidth, nHeight, nCount) < nCount then
		Talk(1, "", format("Để bảo đảm tài sản của đại hiệp, xin hãy để trống %d %dx%d hành trang", nCount, nWidth, nHeight))
		return 1
	end
	
	tbAwardTemplet:GiveAwardByList(tbCaiPiao.tbTicket, "use cailuhongbao", 2)
	TaskManager:AddTask(tbCaiPiao.TSKG_ID, tbCaiPiao.TSK_USE_CAILU, 1)
	return 0
end