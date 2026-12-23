-- 文件名　：chuangongdan.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-02-25 16:25:21
IncludeLib("SETTING");
Include("\\script\\lib\\pay.lua");
Include("\\script\\task\\task_addplayerexp.lua");
Include("\\script\\event\\BeiDouChuanGong\\lib\\addaward.lua");
Include("\\script\\event\\BeiDouChuanGong\\head.lua")
Include("\\script\\lib\\awardtemplet.lua")

function main(nItemIndex)
	
	local nContainExp	= GetItemParam(nItemIndex, 1);
	nContainExp = nContainExp + GetItemParam(nItemIndex, 2)*1e8;
	
	if ST_GetTransLifeCount() <= 0  then
		Say("Chỉ có nhân vật đã trùng sinh mới có thể sử dụng Tử Kim Chân Đơn", 0)
		return 1;
	end
	
	if nContainExp <= 0 then
		Say("Sử dụng chân đan này không thể nhận được kinh nghiệm.", 0)
		return 0;
	end
	
	local nCurTime			= GetCurServerTime()
	local nTSKVTime_ZiJin	= GetTask(TSK_BeiDouChuanGong_USEDTIME_ZIJIN);	
	local szMsg_ZiJin  		= nil;
			
	if nTSKVTime_ZiJin + TSKV_BeiDouChuanGong_UseLimit >= nCurTime then
			
		local nTime = (nTSKVTime_ZiJin + TSKV_BeiDouChuanGong_UseLimit - nCurTime);
		local nDay	= floor(nTime  / (24*60*60) );
			  nTime	= mod( nTime, 24*60*60);
		local nHour	= floor( nTime / (60*60) );
			  nTime	= mod(nTime, 60*60);
		local nMin	= floor(nTime / 60 );
		local nSec	= mod(nTime, 60);
			
		szMsg_ZiJin = format("<color=yellow>%d ngày %d giờ %d phút %d giây<color>",nDay,nHour,nMin,nSec);
	end
		
	local szTitle;
	local tbOpt;
	
	if szMsg_ZiJin ~= nil then
		szTitle	= format("Xin chào <color=yellow>%s<color>, trong thời gian 60 ngày chỉ được sử dụng 1 lần Tử Kim Chân Đơn, đại hiệp đợi thêm %s rồi hãy thử lại.",GetName(),szMsg_ZiJin)
		tbOpt = 
		{
			"Xác nhận/OnCancel"
		}
	else
		szTitle	= format("Xin chào <color=yellow>%s<color>, sử dụng tiên đơn này có thể nhận được <color=yellow>%s<color> kinh nghiệm. Xác nhận muốn sử dụng?",GetName(), nContainExp)
		tbOpt = 
		{
			format("Xác nhận/#BeiDouChuanGong_UseItem(%d)", nItemIndex),
			"Hủy bỏ /OnCancel"
		}
	end
	Say(szTitle, getn(tbOpt), tbOpt);
	return 1;
end

function BeiDouChuanGong_UseItem(nItemIndex)
	
	local nContainExp	= GetItemParam(nItemIndex, 1);
	nContainExp = nContainExp + GetItemParam(nItemIndex, 2)*1e8;
	
	if ST_GetTransLifeCount() <= 0  then
		Say("Chỉ có nhân vật đã trùng sinh mới có thể sử dụng Tử Kim Chân Đơn", 0)
		return 1;
	end
	
	if nContainExp <= 0 then
		Say("Sử dụng chân đan này không thể nhận được kinh nghiệm.", 0)
		return 0;
	end
	
	local nCurTime			= GetCurServerTime()
	local nTSKVTime_ZiJin	= GetTask(TSK_BeiDouChuanGong_USEDTIME_ZIJIN);	
	local szMsg_ZiJin  		= nil;
			
	if nTSKVTime_ZiJin + TSKV_BeiDouChuanGong_UseLimit >= nCurTime then
			
		local nTime = (nTSKVTime_ZiJin + TSKV_BeiDouChuanGong_UseLimit - nCurTime);
		local nDay	= floor(nTime  / (24*60*60) );
			  nTime	= mod( nTime, 24*60*60);
		local nHour	= floor( nTime / (60*60) );
			  nTime	= mod(nTime, 60*60);
		local nMin	= floor(nTime / 60 );
		local nSec	= mod(nTime, 60);
			
		szMsg_ZiJin = format("<color=yellow>%d ngày %d giờ %d phút %d giây<color>",nDay,nHour,nMin,nSec);
	end	
	
	
	if szMsg_ZiJin ~= nil then
		local szTitle = format("Xin chào <color=yellow>%s<color>, trong thời gian 60 ngày chỉ được sử dụng 1 lần Tử Kim Chân Đơn, đại hiệp đợi thêm %s rồi hãy thử lại.",GetName(),szMsg_ZiJin)
		local tbOpt = 
		{
			"Xác nhận/OnCancel"
		}
		Say(szTitle, getn(tbOpt), tbOpt);
	else
		if RemoveItemByIndex(nItemIndex) == 1 then
			
			tbAwardTemplet:GiveAwardByList({nExp_tl = nContainExp;}, format("%s sử dụng Tử Kim Chân Đơn", GetName()));
			SetTask(TSK_BeiDouChuanGong_USEDTIME_ZIJIN, GetCurServerTime());
			AddSkillState( 509, 1, 0, 180);
			
		end
	end
end

function OnCancel()
	
end

function GetDesc(nItem)
	local nContainExp = GetItemParam(nItem, 1);
	nContainExp = nContainExp + GetItemParam(nItem, 2)*1e8;
	return format("\nChứa <color=yellow>%s<color> kinh nghiệm", nContainExp);
end
