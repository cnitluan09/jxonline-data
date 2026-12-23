-- 文件名　：sapling.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-01-16 10:54:26
--´ể 2008Äờ02ễÂ02ºÅ ăC 2008Äờ03ễÂ02ºÅ 24àó00
--性质:
--- 可交易, 摆摊, 废弃, 卖 shop = 0 两.
--- 不可以叠加

--界限: 
--- 使用道具时不限制角色等级.
--- 每角色每天只可种8棵.
--使用方法: 右健点击


--Include("\\script\\event\\springfestival08\\luckplanting\\head.lua")
Include("\\script\\event\\springfestival08\\luckplanting\\treehead.lua")
Include("\\script\\global\\judgeoffline_limit.lua")
IncludeLib("ITEM")
--Event trồng cây may mắn - Modified by DinhHQ - 20110518

nTSK_USE_COUNT_LIMIT = 2728
nUSE_COUNT_LIMIT = 500

function main(nItemIndex)
	local n_item_date = tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIndex)));
	local n_cur_date = tonumber(GetLocalDate("%Y%m%d%H%M"));
	if n_cur_date > n_item_date then		
		Msg2Player("Vật phẩm đã quá hạn, không thể sử dụng.")
		return 1;
	end
	
	if (GetTask(nTSK_USE_COUNT_LIMIT) >= nUSE_COUNT_LIMIT) then
		Talk(1, "", "Trồng cây đạt đến giới hạn, không thể trồng thêm!")
		return 1
	end
	
	if not sapling_checkmap() then
		Msg2Player("Chỉ có thể sử dụng ở tân thủ thôn và thành thị.")
		return 1
	end
	
	if offlineCheckPermitRegion() == 0 then
		Msg2Player("Tốt nhất không nên trồng cây gần khu vực đông người.")
		return 1;
	end
	
	SetTask(nTSK_USE_COUNT_LIMIT, GetTask(nTSK_USE_COUNT_LIMIT) + 1)
	local _, nX, nY = GetWorldPos();
	if (plantTree_0801(1, SubWorld, nX*32, nY*32, format("Cây của %s",GetName()), FileName2Id(GetName()), GetRoleCreateTimeData() ) == 0) then
		return 1;
	end;
	return 0
end

function bak_main(nItemIndex)
do return end
	local nData_E			= GetItemParam(nItemIndex, 1);
	local nUseCountLimit	= 8
	local nDate				= tonumber(GetLocalDate("%y%m%d"))
	local nDateYmd			= tonumber(GetLocalDate("%Y%m%d"))
	local nTSKV				= GetTask(TSK_sapling_UseCountLimit)
	
	if nData_E <= nDateYmd then
		Msg2Player("Vật phẩm này đã quá hạn, không thể sử dụng.", 0)
		return 0;
	end
	if not sapling_checkmap() then
		Msg2Player("Chỉ có thể sử dụng ở khu vực phi chiến đấu của các thôn trấn.")
		return 1
	end
	
	if offlineCheckPermitRegion() == 0 then
		Msg2Player("Tốt nhất không nên trồng cây gần khu vực đông người.")
		return 1;
	end
	
	if nDate ~= floor(nTSKV/256) then
		nTSKV = nDate * 256 --清零并更新时间
	end
	if mod(nTSKV,256) >= nUseCountLimit then --次数
		Say(format("Bạn hôm nay đã trồng <color=yellow>%d<color> cây, ngày mai hãy trồng tiếp nhé!", nUseCountLimit), 0)
		return 1;
	end
	
	--产生
	local _, nX, nY = GetWorldPos();
	--local nNpcIdx = AddNpc(711, 1, SubWorld, (nX-1)*32, (nY-1)*32, 1, format("%s的树",GetName()));
	if (plantTree_0801(1, SubWorld, (nX+random(-2,2))*32, (nY+random(-2,2))*32, format("Cây của %s",GetName()), FileName2Id(GetName()), GetRoleCreateTimeData() ) == 0) then
		return 1;
	end;
	
	SetTask(TSK_sapling_UseCountLimit, nTSKV+1);
end

function sapling_checkmap()
	local tbCityMap = 
	{
		[174]	= 1,--Long tuyền
		[121]	= 1, --Long Môn
		[153]	= 1, --Thạch Cổ
		[101]	= 1,--đạo hương thôn
		[99]	= 1, --Vĩnh Lạc
		[100]	= 1,--Chu Tiên Trấn
		[20]	= 1, --giang tân
		[53]	= 1, --Ba Lăng
		[11]	= 1,
		[1]		= 1,
		[37]	= 1,
		[176]	= 1,
		[162]	= 1,
		[78]	= 1,
		[80]	= 1,
	}
	return tbCityMap[SubWorldIdx2ID(SubWorld)] and (GetFightState() == 0)
end