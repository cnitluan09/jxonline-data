Include("\\script\\global\\signet_head.lua")
Include("\\script\\missions\\fengling_ferry\\fld_head.lua")
Include("\\script\\event\\jiefang_jieri\\200904\\shuizei\\shuizei.lua");
Include("\\script\\event\\change_destiny\\mission.lua");	
-------------Phần Thưởng Hoạt Động-----------------------
Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")
----------------------------------------------------------
SIGNET_DROPCOUNT = 2

function OnDeath( nNpcIndex )

	local x, y, world = GetNpcPos(nNpcIndex);
	local maxcount = SIGNET_DROPCOUNT;
	local _, nTongID = GetTongName();
	if (nTongID > 0) then
		if (IsDoubledMoneyBox(nTongID)) then
			maxcount = getSignetDropRate(SIGNET_DROPCOUNT);
		end;
	end;
	local nCurtime = GetCurServerTime() + 7 * 24 *60 * 60
	local nYear = tonumber(FormatTime2String("%Y", nCurtime))
	local nMonth = tonumber(FormatTime2String("%m", nCurtime))
	local nDay = tonumber(FormatTime2String("%d", nCurtime))
	for i = 1, maxcount do
		local nItemIdx = DropItem(world, x, y, PlayerIndex, 6, 1, 1094, 1, 0, 0, 0, 0, 0, 0, 0, 0);
		SetSpecItemParam(nItemIdx, 1, nCurtime);
		SetSpecItemParam(nItemIdx, 2, nYear)
		SetSpecItemParam(nItemIdx, 3, nMonth)
		SetSpecItemParam(nItemIdx, 4, nDay)
		SyncItem(nItemIdx);
	end;
	tbChangeDestiny:completeMission_WaterThief();
	-------------Phần Thưởng Hoạt Động-----------------------
		PhanThuong_BossThuyTacPhongLangDo()
	---------------------------------------------------------
	str = "<color=red>Chúc mừng cao thủ <color=yellow>"..GetName().."<color> <color=red>đã nhận được phần thưởng khi tiêu diệt Thủy Tặc Đầu Lĩnh tại Phong Lăng Độ"
	AddGlobalCountNews(str, 2)
	Msg2SubWorld("Chúc mừng cao thủ <color=yellow>"..GetName().." <color=red>đã nhận được phần thưởng Tiêu diệt Thủy Tặc Đầu Lĩnh tại Phong Lăng Độ")
end
