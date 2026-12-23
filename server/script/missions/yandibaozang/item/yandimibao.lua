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
SONGJIN_LIBAO_LIMIT   = 50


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
--		{szName = "Khiêu chiến Lễ bao", tbProp = {6,1,2006,1,1,0}, nRate = 50},
--		{szName = "Thần bí khoáng thạch", tbProp = {6,1,398,1,0,0}, nRate = 0.05},
--		{szName = "Tử Thủy Tinh", tbProp = {4,239,1,1,1,0}, nRate = 0.2},
--		{szName = "Lục Thủy Tinh", tbProp = {4,240,1,1,1,0}, nRate = 0.2},
--		{szName = "Lam Thủy Tinh", tbProp = {4,238,1,1,1,0}, nRate = 0.2},
--		{szName = "Tinh Hồng Bảo Thạch", tbProp = {4,353,1,1,1,0}, nRate = 0.5},
--		{szName = "Bạch Chân Đơn", tbProp = {6,1,1676,1,0,0}, nRate = 0.03, tbParam = {500000000}},
--		{szName = "Huyết Chân Đơn", tbProp = {6,1,1677,1,0,0}, nRate = 0.02, tbParam = {1000000000}},
--		{szName = "Huyền Chân Đơn", tbProp = {6,1,1678,1,0,0}, nRate = 0.01, tbParam = {1500000000}},
--		{szName = "An Bang Băng Tinh Thạch Hạng Liên", nQuality=1, tbProp = {0,164}, nRate = 0.01},
--		{szName = "An Bang Kê Huyết Thạch Giới Chỉ ", nQuality=1, tbProp = {0,167}, nRate = 3},
--		{szName = "An Bang Cúc Hoa Thạch Chỉ hoàn", nQuality=1, tbProp = {0,165}, nRate = 3},
--		{szName = "An Bang Điền Hoàng Thạch Ngọc Bội", nQuality=1, tbProp = {0,166}, nRate = 3},
		{szName = "Kế Nghiệp Kim Bài", nQuality=1, tbProp = {6,1,2075,1,1,0}, nRate = 3},
		{szName = "Mộng Long Kim Bài", nQuality=1, tbProp = {6,1,2076,1,1,0},nRate = 3},
		{szName = "Minh ảo Kim Bài", nQuality=1, tbProp = {6,1,2077,1,1,0}, nRate = 3},
		{szName = "Bích Hải Kim Bài", nQuality=1, tbProp = {6,1,2080,1,1,0}, nRate = 3},
		{szName = "Ma Thị Kim Bài", nQuality=1, tbProp = {6,1,2082,1,1,0}, nRate = 3},
		{szName = "U lung kim bài", nQuality=1, tbProp = {6,1,2204,1,1,0}, nRate = 3},
		{szName = "Ma sát kim bài", nQuality=1, tbProp = {6,1,2205,1,1,0}, nRate = 3},	
		{szName = "Địch khái kim bài", nQuality=1, tbProp = {6,1,2206,1,1,0}, nRate = 3},	
		{szName = "Hám Thiên Kim Bài", nQuality=1, tbProp = {6,1,2237,1,1,0}, nRate = 3},
		{szName = "Thiên Quang Kim Bài", nQuality=1, tbProp = {6,1,2238,1,1,0}, nRate = 3},
		{szName = "Vô Ma Kim Bài", nQuality=1, tbProp = {6,1,2240,1,1,0}, nRate = 3},
		{szName = "Lăng Nhạc Kim Bài", nQuality=1, tbProp = {6,1,2241,1,1,0}, nRate = 3},	
		{szName = "Sương Tinh Kim Bài", nQuality=1, tbProp = {6,1,2242,1,1,0}, nRate = 3},	
		{szName = "Vô Danh Kim Bài", nQuality=1, tbProp = {6,1,4320,1,1,0}, nRate = 3},
		{szName = "Vinh Diệu Kim Bài", nQuality=1, tbProp = {6,1,4321,1,1,0}, nRate = 3},
		{szName = "Tứ Không Kim Bài", nQuality=1, tbProp = {6,1,4309,1,1,0}, nRate = 3},
		{szName = "Phục Ma Kim Bài", nQuality=1, tbProp = {6,1,4310,1,1,0}, nRate = 3},	
		{szName = "Ngự Long Kim Bài", nQuality=1, tbProp = {6,1,4311,1,1,0}, nRate = 3},	
		{szName = "Vô Gian Kim Bài", nQuality=1, tbProp = {6,1,4312,1,1,0}, nRate = 3},
		{szName = "Tê Hoàng Kim Bài", nQuality=1, tbProp = {6,1,4313,1,1,0}, nRate = 3},
		{szName = "Băng Hàn Kim Bài", nQuality=1, tbProp = {6,1,4314,1,1,0}, nRate = 3},
		{szName = "Sâm Hoàng Kim Bài", nQuality=1, tbProp = {6,1,4315,1,1,0}, nRate = 3},	
		{szName = "Đồng Cừu Kim Bài", nQuality=1, tbProp = {6,1,4316,1,1,0}, nRate = 3},	
		{szName = "Cập Phong Kim Bài", nQuality=1, tbProp = {6,1,4317,1,1,0}, nRate = 3},
		{szName = "Lôi Khung Kim Bài", nQuality=1, tbProp = {6,1,4318,1,1,0}, nRate = 3},
		{szName = "Sương Tinh Kim Bài", nQuality=1, tbProp = {6,1,2242,1,1,0}, nRate = 3},
		{szName = "Sương Tinh Kim Bài", nQuality=1, tbProp = {6,1,2242,1,1,0}, nRate = 3},		
		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 2000000, nRate = 4},
		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 3000000, nRate = 3},
		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 4000000, nRate = 3},
		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 5000000, nRate = 3},
		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 6000000, nRate = 3},
		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 7000000, nRate = 3},
		{szName = "Hai trăm vạn điểm kinh nghiệm", nExp = 8000000, nRate = 3},
	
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
