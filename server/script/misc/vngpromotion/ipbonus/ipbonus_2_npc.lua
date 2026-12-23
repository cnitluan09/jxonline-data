Include("\\script\\misc\\vngpromotion\\ipbonus\\ipbonus_2_head.lua")

function IpBonus()
	local nPromotionSay = {	}
	
	tinsert(nPromotionSay,"Ta muốn xem thời gian trên mạng/ShowTimeNow")
	tinsert(nPromotionSay,"Nhận phần thưởng Lam Bảo Hạp/GetBonusGreenItem")	
	tinsert(nPromotionSay,"Nhận phần thưởng Hoàng Bảo Hạp/GetBonusYellowItem")	
	--tinsert(nPromotionSay,"Nhận phần thưởng Nhân đôi kinh nghiệm/GetBonusExp")	
	tinsert(nPromotionSay,"Nhận phần thưởng Nhân 1.5 điểm tích lũy Tống Kim/GetTongKimBonus")	
	tinsert(nPromotionSay,"Tại hạ chỉ ghé qua thôi!/OnCancel")
	
	Say("Trong ngày, cứ 4 giờ đại hiệp trên mạng ở máy có cài đặt CSM sẽ nhận được <color=red>1 Lam Bảo Hạp<color>. Trường hợp đại hiệp rời mạng, ủy thác trên mạng hoặc ủy thác rời mạng sẽ không được tính. Ngoài ra, đại hiệp có thể nhận hiệu quả nhân đôi kinh nghiệm trong 1 giờ.",getn(nPromotionSay),nPromotionSay)
end;

function ShowTimeNow()
	if CheckIPBonus() == 0 then
		Say("Hiện tại đại hiệp chưa thể xem tin tức, hãy thử lại sau!",0)
		return
	end
	IpBonus_Close()	
	local nHour, nMin, nSec = ShowTime()
	local nHour2, nMin2, nSec2 = ShowTimeYellowBox()
	local strMsg = format("Thời gian trên mạng ở máy cài đặt CSM có thể quy đổi Lam Bảo Hạp là: %d giờ %d phút %d giây.<enter>Tổng thời gian trên mạng: %d giờ %d phút %d giây",nHour, nMin, nSec,nHour2, nMin2, nSec2)
	IpBonus_Start()
	Talk(1,"IpBonus",strMsg)
end

function GetBonusGreenItem()
	if CheckIPBonus() == 0 then
		Say("Hiện tại đại hiệp chưa thể nhận thưởng, hãy thử lại sau!",0)
		return
	end	
	
	IpBonus_Close()	
	IpBonus_Start()
	IpResetTask()	
		
	if GetTask(TASKID_GET_TIMES) >= 6 then
		Say("Hôm nay đại hiệp đã nhận thưởng 6 lần rồi. Ngày mai quay lại nhé!",0)
		return
	end	
	
	local nHour, nMin, nSec = ShowTime()
	if nHour < 4 then
		Say("Đại hiệp chưa đủ 4 giờ trên mạng!",0)
		return
	end	
	
	if CalcFreeItemCellCount() < 2 then
		Say("Không đủ 2 ô trống trong hành trang của đại hiệp!",0)
		return
	end
	
	if IpBonus_Minus(4*60*60) == 1 then	
		SetTask(TASKID_GET_TIMES,GetTask(TASKID_GET_TIMES) + 1);
--		local  nExpireTime = GetNextExpireTime(GetLocalDate("%Y%m%d"),2)
		local nExpireTime = 7*24*60
		local nItemIndex = AddItem(6,1,30000,1,1,0);
--		SetSpecItemParam(nItemIndex, 1, nExpireTime);
		ITEM_SetExpiredTime(nItemIndex, nExpireTime);
		SyncItem(nItemIndex);	
		SetItemBindState(nItemIndex, -2);
		Say("Chúc mừng đại hiệp nhận được 1 Lam Bảo Hạp.");
		Msg2Player("Bạn nhận được 1 Lam Bảo Hạp.");	
		WriteLog(format("[IPBonus]\t%s\t%s\t%s","nhận Lam Bảo Hạp",GetAccount(),GetName()))		
	end
end;

function GetBonusYellowItem()
	if CheckIPBonus() == 0 then
		Say("Hiện tại đại hiệp chưa thể nhận thưởng, hãy thử lại sau!",0)
		return
	end	
	
	IpBonus_Close()	
	IpBonus_Start()
	IpResetTask()	
	if tbVNG_BitTask_Lib:getBitTask(tbBITTSK_CHECK_GET_YELLOW_BOX) ~= 0 then
		Talk(1, "", "Đại hiệp đã nhận phần thưởng này rồi.")
		return
	end
	if IsCharged() == 0 then
		Talk(1, "", "Phải qua nạp thẻ mới có thể nhận thưởng.")
		return
	end
	
	if GetLevel() < 130 and  ST_IsTransLife() < 1 then
		Talk(1, "", "Chưa trùng sinh phải cấp 130 mới có thể nhận thưởng.")
		return
	end
	
	if CalcFreeItemCellCount() < 2 then
		Say("Không đủ 2 ô trống trong hành trang của đại hiệp!",0)
		return
	end
	
	if IpBonus_Minus_Yellow_Box(50*60*60) == 1 then
		tbVNG_BitTask_Lib:setBitTask(tbBITTSK_CHECK_GET_YELLOW_BOX, 1)
		if tbVNG_BitTask_Lib:getBitTask(tbBITTSK_CHECK_GET_YELLOW_BOX) ~= 1 then		
			return
		end
--		local  nExpireTime = GetNextExpireTime(GetLocalDate("%Y%m%d"),2)
		local nExpireTime = 7*24*60
		local nItemIndex = AddItem(6,1,30001,1,1,0);
--		SetSpecItemParam(nItemIndex, 1, nExpireTime);
		ITEM_SetExpiredTime(nItemIndex, nExpireTime);
		SyncItem(nItemIndex);
		SetItemBindState(nItemIndex, -2);
		Say("Chúc mừng đại hiệp nhận được 1 Hoàng Bảo Hạp.");
		Msg2Player("Bạn nhận được 1 Hoàng Bảo Hạp.");	
		WriteLog(format("[IPBonus]\t%s\t%s\t%s","nhận Hoàng Bảo Hạp",GetAccount(),GetName()))
	else
		Say("Đại hiệp chưa đủ điều kiện nhận phần thưởng này!",0)
		return
	end
end;

function GetBonusExp()
	if CheckIPBonus() == 0 then
		Say("Hiện tại đại hiệp chưa thể nhận thưởng, hãy thử lại sau!",0)
		return
	end	
	
	IpBonus_Close()	
	IpBonus_Start()
	
	local nDay = tonumber(date("%w"))
	if nDay ~= 0 and nDay ~= 5 and nDay ~= 6  then
		Say("Phần thưởng này chỉ nhận được vào các ngày thứ sáu, thứ bảy và chủ nhật hằng tuần!" ,1,"Thật ngại quá!/OnCancel")
		return
	end

	if GetSkillState(451) > 0 then
		Say("Chẳng phải đại hiệp đã nhận thưởng rồi sao?" ,1,"Thật ngại quá!/OnCancel")
		return
	end	
		
	AddSkillState(451, 20, 1, 18*60*60);
	Say("Chúc mừng đại hiệp nhận được hiệu quả Nhân đôi kinh nghiệm!");
	Msg2Player("Bạn nhận được hiệu quả nhân đôi kinh nghiệm trong vòng 60 phút.");
	WriteLog(format("[IPBonus]\t%s\t%s\t%s","nhân đôi kinh nghiệm",GetAccount(),GetName()))
end

function GetTongKimBonus()
	if CheckIPBonus() == 0 then
		Say("Hiện tại đại hiệp chưa thể nhận thưởng, hãy thử lại sau!",0)
		return
	end	
	
	IpBonus_Close()	
	IpBonus_Start()
	
	local nDay = tonumber(date("%w"))
	
--	if nDay ~= 0 and nDay ~= 5 and nDay ~= 6  then
--		Say("Phần thưởng này chỉ nhận được vào các ngày thứ sáu, thứ bảy và chủ nhật hằng tuần!" ,1,"Thật ngại quá!/OnCancel")
--		return
--	end
	
	if (PlayerFunLib:CheckTaskDaily(TASKID_DAILY_X2TONGKIM,3,"Hôm nay đại hiệp đã nhận thưởng 3 lần rồi. Ngày mai quay lại nhé!","<") ~= 1) then
			return
	end
	
	if (GetTask(TASKID_COUNT_X2TONGKIM) ~= 0) then
		Talk(1,"","Chẳng phải Đại hiệp đã nhận rồi sao, hãy mau đi tham gia chiến trường Tống Kim!!!!")
		return
	end
	
	PlayerFunLib:AddTaskDaily(TASKID_DAILY_X2TONGKIM,1)
	SetTask(TASKID_COUNT_X2TONGKIM,1)
	Say("Chúc mừng đại hiệp nhận được hiệu quả Nhân 1.5 điểm tích lũy Tống Kim!");
	Msg2Player("Bạn nhận được hiệu quả nhân đôi điểm tích lũy Tống Kim.");
	WriteLog(format("[IPBonus]\t%s\t%s\t%s","nhân đôi điểm tích lũy Tống Kim",GetAccount(),GetName()))
	
end


function OnCancel()
end;
