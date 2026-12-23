-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南收费版 - 战胜礼包
-- 文件名　：zhansheng_libao.lua
-- 创建者　：子非魚
-- 创建时间：2009-04-14 14:08:44

-- ======================================================

Include("\\script\\lib\\pay.lua");
Include("\\script\\lib\\awardtemplet.lua");
IncludeLib("ITEM")

SONGJIN_LIBAO_TASK_NO = 2619
SONGJIN_LIBAO_LIMIT   = 20


if not TB_QIANQIU_YINGLIE0904 then
	Include("\\script\\event\\jiefang_jieri\\200904\\qianqiu_yinglie\\head.lua");
end


function main(nItemIdx)
	local n_item_date = tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIdx)));
	local n_cur_date = tonumber(GetLocalDate("%Y%m%d%H%M"));
	if n_cur_date > n_item_date then
		Msg2Player("Vật phẩm quá hạn sử dụng, tự động mất đi.")
		return 0;
	end
	
--	TB_QIANQIU_YINGLIE0904:reset_task()
	
	if IsCharged() == 0 or GetLevel() < 50 then
		Say("Chỉ có người chơi cấp trên 50 đã nạp thẻ mới có thể sử dụng.", 0)
		return 1;
	end
	
	if (CalcFreeItemCellCount() < 5) then
		Say(format("Để tránh mất mát tài sản, hãy bảo đảm hành trang còn đủ %d ô trống.", 5), 0);
		return 1;
	end
	
	local tb_award = {
		{szName = "Khiêu chiến Lễ bao", tbProp = {6,1,2006,1,1,0}, nRate = 25},
--		{szName = "Thần bí khoáng thạch", tbProp = {6,1,398,1,0,0}, nRate = 0.05},
		{szName = "Lam Thủy Tinh", tbProp = {4,238,1,1,1,0}, nRate = 10},
		{szName = "Tử Thủy Tinh", tbProp = {4,239,1,1,1,0}, nRate = 10},
		{szName = "Lục Thủy Tinh", tbProp = {4,240,1,1,1,0}, nRate = 10},
		{szName = "Quả Hoàng Kim", tbProp = {6,1,907,1,0,0}, nRate = 5,nExpiredTime=10800},
--		{szName = "Thiên Vương Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,907,1,0,0}, nRate = 0.5},
--		{szName = "Ngũ Độc Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4640,1,0,0}, nRate = 0.5},
--		{szName = "Thúy Yên Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4641,1,0,0}, nRate = 0.5},
--		{szName = "Côn Lôn Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4642,1,0,0}, nRate = 0.5},
--		{szName = "Thiên Nhẫn Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4643,1,0,0}, nRate = 0.5},
--		{szName = "Thiếu Lâm Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4644,1,0,0}, nRate = 0.5},
--		{szName = "Đường Môn Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4645,1,0,0}, nRate = 0.5},
--		{szName = "Nga Mi Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4645,1,0,0}, nRate = 0.5},
--		{szName = "Võ Đang Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4646,1,0,0}, nRate = 0.5},
--		{szName = "Cái Bang Hoàng Kim Trang Bị Bảo Rương", tbProp = {6,1,4647,1,0,0}, nRate = 0.5},		
--		{szName = "Lam Thủy Tinh", tbProp = {4,238,1,1,1,0}, nRate = 10},
--		{szName = "Tinh Hồng Bảo Thạch", tbProp = {4,353,1,1,1,0}, nRate = 20},
		-- {szName = "Vinh Diệu Kim Bài", tbProp = {6,1,4657,1,0,0}, nRate = 70},
--		{szName = "Bạch Chân Đơn", tbProp = {6,1,1676,1,0,0}, nRate = 0.03, tbParam = {500000000}},
--		{szName = "Huyết Chân Đơn", tbProp = {6,1,1677,1,0,0}, nRate = 0.02, tbParam = {1000000000}},
--		{szName = "Huyền Chân Đơn", tbProp = {6,1,1678,1,0,0}, nRate = 0.01, tbParam = {1500000000}},
--		{szName = "An Bang Băng Tinh Thạch Hạng Liên", nQuality=1, tbProp = {0,164}, nRate = 5,nExpiredTime=42800},
--		{szName = "An Bang Kê Huyết Thạch Giới Chỉ ", nQuality=1, tbProp = {0,167}, nRate = 5,nExpiredTime=42800},
--		{szName = "An Bang Cúc Hoa Thạch Chỉ hoàn", nQuality=1, tbProp = {0,165}, nRate = 5,nExpiredTime=42800},
--		{szName = "An Bang Điền Hoàng Thạch Ngọc Bội", nQuality=1, tbProp = {0,166}, nRate = 5,nExpiredTime=42800},
--		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 1000000, nRate = 50},
	}
	
	local rtotal = 10000000
	local rcur=random(1,rtotal);
	local rstep=0;
	local n_award_idx = 0;
	for i=1,getn(tb_award) do
		rstep=rstep+floor(tb_award[i].nRate*rtotal/100);
		if(rcur <= rstep) then
			n_award_idx = i;
			break
		end
	end
	
	if (n_award_idx == 0 or n_award_idx > getn(tb_award)) then
		return 1;
	end
	
	-- 限制每天使用20个
	local ndate = tonumber(GetLocalDate("%m%d"));
	local nUseTimes = GetBitTask(SONGJIN_LIBAO_TASK_NO, 0, 8) -- 使用次数
	local nLastUseDate = GetBitTask(SONGJIN_LIBAO_TASK_NO, 8, 24) -- 上次使用时间
	
	if( nLastUseDate ~= ndate) then
		nLastUseDate =  ndate;
		nUseTimes = 0;
	end
	
	if (nUseTimes >= SONGJIN_LIBAO_LIMIT) then
		Say(format("Một ngày chỉ có thể sử dụng %d Tống Kim lễ bao", SONGJIN_LIBAO_LIMIT), 0)
		return 1;
	end
		
	nUseTimes = nUseTimes + 1;
	SetBitTask(SONGJIN_LIBAO_TASK_NO, 0, 8,  nUseTimes);
	SetBitTask(SONGJIN_LIBAO_TASK_NO, 8, 24, nLastUseDate);
	
	tbAwardTemplet:GiveAwardByList(tb_award[n_award_idx], "Tống Kim lễ bao");
end
