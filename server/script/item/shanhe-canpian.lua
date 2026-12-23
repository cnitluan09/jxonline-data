Include("\\script\\task\\newtask\\newtask_head.lua")

function main(nItemIdx)
	local _,_,detail = GetItemProp(nItemIdx)
	local nWorldMaps = nt_getTask(1027) -- 看看玩家身上有多少个山河社稷图
	if (detail == 440) then
		-- 给玩家增加100个山河社稷图残片
		nWorldMaps = nWorldMaps + 100;
		nt_setTask(1027,nWorldMaps);
		Msg2Player("Bạn nhận được 100 mảnh bản đồ Sơn Hà Xã Tắc! Hiện tại bạn có tổng cộng"..nWorldMaps.." mảnh bản đồ Sơn Hà Xã Tắc.");
	elseif (detail == 2514) then
		-- 给玩家增加1000个山河社稷图残片
		nWorldMaps = nWorldMaps + 1000;
		nt_setTask(1027,nWorldMaps);
		Msg2Player("Đại hiệp nhận được 1000 mảnh bản đồ sơn hà xã tắc! Tổng cộng có "..nWorldMaps.." mảnh bản đồ Sơn Hà Xã Tắc.");
	end
end
