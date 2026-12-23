-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南版 - 挑战礼包
-- 文件名　：tiaozhan_libao.lua
-- 创建者　：子非魚
-- 创建时间：2009-04-26 13:16:50

-- ======================================================

Include("\\script\\lib\\pay.lua");
Include("\\script\\lib\\awardtemplet.lua");

function main(nItemIdx)
	local n_level = GetLevel();
	if (n_level < 50 or IsCharged() ~= 1) then
		Say("Chỉ có người chơi cấp trên 50 đã nạp thẻ mới có thể sử dụng.", 0)
		return 1;
	end
	
	if (CalcFreeItemCellCount() < 20) then
		Say(format("Để tránh mất mát tài sản, hãy bảo đảm hành trang còn đủ %d ô trống.", 20), 0);
		return 1;
	end
	tbItem = { tbProp = {6,1,1499,1,1,0}, nCount = 20};
	tbAwardTemplet:GiveAwardByList(tbItem, "Khiêu chiến Lễ bao")
end

