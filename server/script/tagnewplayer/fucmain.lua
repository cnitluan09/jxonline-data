Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\tagnewplayer\\func_check.lua");
Include("\\script\\tagnewplayer\\func_itembonusweekly.lua");
Include("\\script\\tagnewplayer\\func_itemtim.lua");
Include("\\script\\tagnewplayer\\func_itemanbang.lua");
Include("\\script\\tagnewplayer\\bonusEXP.lua");
Include("\\script\\tagnewplayer\\func_bonusthanhtich.lua");
Include("\\script\\tagnewplayer\\func_quest180.lua");



function NWP_main()
do return end
	if (IsCode()~=1) then
		Talk(1, "", "Đại hiệp không thuộc đối tượng tham gia An Bang Hoàng Kim Lệnh bài ! .");
		return
	end
	local tbOpp = {}
	--local nDay = tonumber(GetLocalDate("%Y%m%d"))
	local str = "<#> Đại hiệp xin hãy chọn phần thưởng";
	if (CheckObject() == 1) then
		if (CheckGetItem(NWP_EXTPOINT, NWP_E5_BIT_GetLevel120) == 1) then
			tinsert(tbOpp,"Ta muốn nhận phần thưởng thăng đẳng cấp 120 sau khi đã trùng sinh/GetLevel120"); --đã trùng sinh lần 1, thăng cấp 120
		end
	end
	if (CheckObject() == 2) then
		local IsQ, IsFQ = GetCurQuest()
		if(IsQ == 0) then
			tinsert(tbOpp,"Ta muốn nhận nhiệm vụ liên hoàn thứ nhất/AcceptFirstQuest");
		end
		
		if (IsQ == 1) then
			if (IsFQ == 0) then
				tinsert(tbOpp,"Ta muốn xem nhiệm vụ đã nhận/ReviewCurQuest");
				tinsert(tbOpp,"Ta đã hoàn thành nhiệm vụ liên hoàn thứ nhất/FinishFirstQuest");
			elseif (IsFQ == 1) then
				tinsert(tbOpp,"Ta muốn nhận nhiệm vụ liên hoàn thứ hai/GetSecondQuest");
			end		
		end
		
		if (IsQ == 2) then
			if (IsFQ == 1) then
				tinsert(tbOpp,"Ta muốn xem nhiệm vụ đã nhận/ReviewCurQuest");
				tinsert(tbOpp,"Ta đã hoàn thành nhiệm vụ liên hoàn thứ hai/FinishSecondQuest");
			elseif (IsFQ == 2) then
				tinsert(tbOpp,"Ta muốn nhận nhiệm vụ liên hoàn thứ ba/GetThirdQuest");
			end	
		end
		
		if (IsQ == 3) then
			if (IsFQ == 2) then
				tinsert(tbOpp,"Ta muốn xem nhiệm vụ đã nhận/ReviewCurQuest");
				tinsert(tbOpp,"Ta đã hoàn thành nhiệm vụ liên hoàn thứ ba/FinishThirdQuest");
			end	
		end
		
	end
	if (CheckObject() == 3 and CheckGetItem(NWP_EXTPOINT, NWP_E5_BIT_GetLevel165) == 1) then
		tinsert(tbOpp,"Ta muốn nhận phần thưởng thăng đẳng cấp 165/GetLevel165");--chưa trùng sing, thang lên cấp 165
	end
	if (CheckGetItem(NWP_EXTPOINT, NWP_E5_BIT_GetItemBonusTim) == 1) then
			tinsert(tbOpp,"Ta muốn nhận phần thưởng trang bị Tím/GetItemTim");
	end
	if (CheckGetItem(NWP_EXTPOINT, NWP_E5_BIT_GetItemBonusAnBang) == 1) then
			tinsert(tbOpp,"Ta muốn nhận phần thưởng trang bị An Bang/GetItemAnBang");
	end
	tinsert(tbOpp,"Ta muốn nhận phần thưởng thành tích/GetBonusThanhTich_main");
	tinsert(tbOpp,"Ta muốn nhận phần thưởng hằng ngày/BonusEveryDay");
	tinsert(tbOpp, "<#>Thoát/OnCancel")
	if ( getn( tbOpp ) == 0 ) then
		Say(str, 0);
		return
	end;
	Say( str, getn( tbOpp ), tbOpp )
end
function OnCancel()
end 

