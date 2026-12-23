Include("\\script\\item\\shengdan_jieri\\200811\\head.lua");

repute_reward_taskid	= 1865;
repute_reward_date_s	= 20081205;
repute_reward_date_e	= 20200104;

function christmas_repute_main()
	local n_dateD	= tonumber(GetLocalDate("%y%m%d"));
	local n_dateH	= tonumber(GetLocalDate("%H"));
	local n_dateW	= tonumber(GetLocalDate("%w"));
	
	if (n_dateW ~= 0 or n_dateH < 12 or n_dateH >= 14) then	-- 活动时间判断
		Say("Lễ Quan: Hiện tại vẫn chưa đến thời gian nhận thưởng. Xin mời các hạ quay trở lại sau.", 0);
		return
	end
	
	if (GetLevel() < 50) then	-- 等级判断
		Say("Lễ Quan: Đại hiệp vẫn chưa đến cấp 50. Hãy luyện tập thêm rồi nhận thưởng nhé.", 0);
		return
	end
	
	if (GetRepute() < 450) then
		Say("Lễ Quan: Điểm danh vong của các hạ vẫn chưa đủ 450, không thể nhận được phần thưởng này.", 0);
		return
	end
	
	if (GetTask(repute_reward_taskid) == n_dateD) then	-- 一天只能领取一次的判断
		Say("Lễ Quan: Hôm nay đại hiệp đã nhận vật phẩm này rồi.", 0);
		return
	end
	
	if ( CalcFreeItemCellCount() < 1 ) then
		Say("Hành trang của đại hiệp không đủ chỗ trống!",0);
		return
	end
	
	SetTask(repute_reward_taskid, n_dateD);
	local szName 		= "";
	local nItemIndex	= 0;
	if (GetRepute() > 10000) then
		nItemIndex	= AddItem(6, 1, 1838, 1, 0, 0);
		szName	= "Bạch Kim Bội";		
	elseif (GetRepute() > 3600) then
		nItemIndex	= AddItem(6, 1, 1837, 1, 0, 0);
		szName	= "Hoàng Kim Bội";
	else
		nItemIndex	= AddItem(6, 1, 1836, 1, 0, 0);
		szName	= "Bạch Ngân Bội";
	end
	if (ITEM_GetExpiredTime(nItemIndex) == 0) then
		ITEM_SetExpiredTime(nItemIndex,christmas_box_expiredtime);
		SyncItem(nItemIndex);
	end
	Msg2Player(format("Chúc mừng đại hiệp đã thu được 1 %s!", szName));
	WriteLog(format("[%s]\t Date:%s\t Account:%s\t Name:%s\t GetItem:%s",
			"Hoạt động giáng sinh 2008  Nhận Thưởng Theo Cấp Độ Danh Vọng",
			GetLocalDate("%y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			szName));
end

function christmas_repute_info()
	Say("Lễ Quan: Hoạt động nhận thưởng theo danh vọng được diễn ra từ 05-12-2008 đến 04-01-2009 chủ nhật hàng tuần vào 12:00 đến 14:00. Trong thời gian hoạt động, các vị đồng đạo đến NPC Lễ Quan và đối thoại để nhận thưởng. Người chơi phải đạt đẳng cấp từ 50 trở lên và danh vọng phải đạt 450 mới có thể nhận được phần quà tương ứng.", 0);
end