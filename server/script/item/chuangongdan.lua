-- 文件名　：chuangongdan.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-02-25 16:25:21
IncludeLib("SETTING");
Include("\\script\\lib\\pay.lua");
Include("\\script\\task\\task_addplayerexp.lua");
Include("\\script\\event\\BeiDouChuanGong\\lib\\addaward.lua");
Include("\\script\\event\\BeiDouChuanGong\\head.lua")
function main(nItemIndex)
	local itemgenre, detailtype, parttype = GetItemProp(nItemIndex)
	if (parttype == 30036 or parttype == 30037) then	
			return 1
	end

	local nContainExp	= GetItemParam(nItemIndex, 1);
	nContainExp = nContainExp + GetItemParam(nItemIndex, 2)*1e8;
	
	local nTSKVExp		= GetBeiDouChuanGongExp();
	local nTSKVTime		= GetTask(TSK_BeiDouChuanGong_NIANYUE);
	local nCurTime		= GetCurServerTime()
	if GetLevel() < 50 or IsCharged() ~= 1 then
		Say("Nhân vật đẳng cấp trên 50 đã nạp thẻ mới có thể sử dụng các loại chân đan (bạch chân đan, huyết chân đan, huyền chân đan).", 0)
		return 1;
	end
	
	if nContainExp <= 0 then
		Say("Sử dụng chân đan này không thể nhận được kinh nghiệm.", 0)
		return 0
	end
	
	local szTime = 0;
	
	if nTSKVExp >= 30e8 then
		if nTSKVTime + TSKV_BeiDouChuanGong_UseLimit < nCurTime then
			nTSKVExp = 0
			SetBeiDouChuanGongExp(nTSKVExp)
		else
			local nTime = (nTSKVTime + TSKV_BeiDouChuanGong_UseLimit - nCurTime)
			nDay		= floor(nTime  / (24*60*60) )
			nTime		= mod( nTime, 24*60*60)
			local nHour	= floor( nTime / (60*60) )
			nTime		= mod(nTime, 60*60)
			local nMin	= floor(nTime / 60 )
			local nSec	= mod(nTime, 60)
			szTime 		= format("%d ngày %d giờ %d phút %d giây", nDay, nHour, nMin, nSec);
		end
	end
	
	local nRemnant	= 30e8 - nTSKVExp;
	local nExp = nContainExp
	
	if nRemnant < nContainExp then
		nExp = nRemnant
	end
	
	
	local szTitle
	local tbOpt
	if nExp <= 0 then
		szTitle	= format("Xin chào <color=yellow>%s<color>, đại hiệp sử dụng các loại tiên đơn và nhận được tổng kinh nghiệm cao nhất là 3 tỷ điểm, vì vậy không thể sử dụng thêm tiên đơn được nữa. Hãy đợi <color=yellow>%s<color> rồi thử lại.",GetName(),szTime)
		tbOpt = 
		{
			"Xác nhận/OnCancel"
		}
	else
		szTitle	= format("Xin chào <color=yellow>%s<color>, đại hiệp sử dụng các loại tiên đơn nhận được <color=yellow>%s<color> kinh nghiệm, còn có thể nhận được thêm <color=yellow>%s<color> kinh nghiệm. <enter>Tiên đơn này chứa <color=yellow>%s<color> kinh nghiệm, nếu sử dụng loại tiên đơn này có thể nhận được <color=yellow>%s<color> kinh nghiệm, các hạ có muốn sử dụng không?",GetName(), nTSKVExp, nRemnant, nContainExp, nExp)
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
	
	local nTSKVExp		= GetBeiDouChuanGongExp();
	local nTSKVTime	= GetTask(TSK_BeiDouChuanGong_NIANYUE);
	local nCurTime	= tonumber(GetLocalDate("%Y%m"));
	if GetLevel() < 50 or IsCharged() ~= 1 then
		Say("Nhân vật đẳng cấp trên 50 đã nạp thẻ mới có thể sử dụng các loại chân đan (bạch chân đan, huyết chân đan, huyền chân đan).", 0)
		return 1;
	end
	
	
	if nContainExp <= 0 then
		Say("Sử dụng chân đan này không thể nhận được kinh nghiệm.", 0)
		return 1
	end
	
	
	local nDay = 0;
	
	if nTSKVExp >= 30e8 then
		if nTSKVTime + TSKV_BeiDouChuanGong_UseLimit <= nCurTime then
			nTSKVExp = 0
			SetBeiDouChuanGongExp(nTSKVExp)
		else
			local nTime = (nTSKVTime + TSKV_BeiDouChuanGong_UseLimit - nCurTime)
			nDay		= floor(nTime  / (24*60*60) )
			nTime		= mod( nTime, 24*60*60)
			local nHour	= floor( nTime / (60*60) )
			nTime		= mod(nTime, 60*60)
			local nMin	= floor(nTime / 60 )
			local nSec	= mod(nTime, 60)
			szTime 		= format("%d ngày %d giờ %d phút %d giây", nDay, nHour, nMin, nSec);
		end
	end
	
	
	local nRemnant	= 30e8 - nTSKVExp;
	local nExp = nContainExp
	if nRemnant < nContainExp then
		nExp = nRemnant
	end
	local szTitle
	local tbOpt
	if nExp <= 0 then
		szTitle	= format("Xin chào <color=yellow>%s<color>, đại hiệp sử dụng các loại tiên đơn và nhận được tổng kinh nghiệm cao nhất là 3 tỷ điểm, vì vậy không thể sử dụng thêm tiên đơn được nữa. Hãy đợi <color=yellow>%s<color> rồi thử lại.",GetName(), szTime)
		tbOpt = 
		{
			"Xác nhận/OnCancel"
		}
		Say(szTitle, getn(tbOpt), tbOpt);
	else
		if RemoveItemByIndex(nItemIndex) == 1 then
			tl_addPlayerExp(nExp);
			SetBeiDouChuanGongExp(nTSKVExp+nExp);
			if nTSKVExp+nExp >= 30e8 then 
				SetTask(TSK_BeiDouChuanGong_NIANYUE, GetCurServerTime());
			end
			AddSkillState( 509, 1, 0, 180);
		end
	end
end

function OnCancel()
	
end

function GetDesc(nItem)
	local itemgenre, detailtype, parttype = GetItemProp(nItem)
	if (itemgenre == 6 and detailtype == 1 and parttype == 30003 or parttype == 30004) then	
			local nVar = GetItemParam(nItem, 1);
			return format("\nMang mã số <color=yellow>%s<color>", nVar);
	end
	local nContainExp = GetItemParam(nItem, 1);
	nContainExp = nContainExp + GetItemParam(nItem, 2)*1e8;
	return format("\nChứa <color=yellow>%s<color> kinh nghiệm", nContainExp);
end
