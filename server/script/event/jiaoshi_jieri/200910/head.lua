tbJiaoShi2009 = {}

tbJiaoShi2009.nStartTime = 20091113
tbJiaoShi2009.nEndTime = 20201202

function tbJiaoShi2009:IsActive()
	local nNow = tonumber(GetLocalDate("%Y%m%d"))
	if (self.nStartTime <= nNow and nNow <= self.nEndTime) then
		return 1
	end
	return 0
end

function tbJiaoShi2009:buy_fenbi()
	if GetCash() < 30000 then
			Say(format("Hàng rong: Hàng trang không đủ tiền, ta cần %d lượng.", 30000),0)
			return
	end
	Pay(30000)
	local n_itemidx = AddItem(6,1,2166,1,0,0);
	ITEM_SetExpiredTime(n_itemidx, 20201207);
	SyncItem(n_itemidx);
	local szstr = format("Chúc mừng đại hiệp nhận được %s", "Viên phấn")
	Msg2Player(szstr)
end