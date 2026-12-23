-- ====================== 文件信息 ======================

-- 剑侠情缘网络版越南版 - 千年何首乌
-- 文件名　：qiannian_heshouwu.lua
-- 创建者　：子非魚
-- 创建时间：2009-05-21 12:17:35
-- 转生后角色使用，通过此物品最多获得25点潜能点

-- ======================================================

IncludeLib("SETTING");

TSK_QIANNIAN_HESHOUWU_PROP = 2597;

function main()
	if (GetTask(TSK_QIANNIAN_HESHOUWU_PROP) >= 25) then
		Msg2Player("Vật phẩm này không thể nâng cấp công lực của đại hiệp được.");
		return 1;
	end
	
	if (ST_IsTransLife() ~= 1) then
		Msg2Player("Đại hiệp không thể thu được bất kỳ hiệu quả nào.");
		return 1;
	end
	
	local tb_prop = {
		{pot=3,msg="Một điểm "},
		{pot=4,msg="Chưa hứa "},
		{pot=5,msg="Một số "},
		{pot=6,msg="Không ít "},
		{pot=7,msg="Hơi nhiều "},
		};
	
	local n_rand = random(1,5);
	local n_prop = tb_prop[n_rand].pot
	if (n_prop + GetTask(TSK_QIANNIAN_HESHOUWU_PROP) > 25) then
		n_prop = 25 - GetTask(TSK_QIANNIAN_HESHOUWU_PROP);
	end
	
	AddProp(n_prop);
	
	SetTask(TSK_QIANNIAN_HESHOUWU_PROP,GetTask(TSK_QIANNIAN_HESHOUWU_PROP)+ n_prop);
	
	Msg2Player(format("Sau khi sử dụng có thể thu được %s hiệu quả",tostring(n_prop)));
end
