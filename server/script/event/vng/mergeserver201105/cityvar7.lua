Include("\\script\\tong\\tong_header.lua")
Include("\\script\\missions\\citywar_global\\infocenter_head.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\functionlib.lua")
Include("\\script\\event\\vng\\MergeServer201105\\head.lua")

tbItemBonus_TongCityWar = 
{
	{szName = "Điểm kinh nghiệm", nExp_tl = 20000000},
	{szName ="Công Thành Chiến Lễ Bao",tbProp={6,1,2377,1,0,0},nExpiredTime=14400, nCount = 2},
	{szName ="Huyết Chiến Lệnh Kỳ",tbProp={6,1,2212,1,0,0},nExpiredTime=14400, nCount = 2},
	{szName ="Thần Hành Phù",tbProp={6,1,1266,1,0,0},nExpiredTime=10080, nCount = 1},
}
function GetBonus_CityTongWar()
do return end
	if checkBangHuiLimit() == 0 then
			Say("Xin lỗi! Đại hiệp chưa gia nhập bang hội nào cả!",0);
			return
	end
	if (MergerSV_TongGetBonusCitywar_Time() ~= 1) then
		Say("Xin lỗi! Hiện tại không thích hợp để nhận phần thưởng này",0);
		return
	end
	if (Check_PlayerObj() ~= 1) then
		Say("Xin lỗi! Đẳng cấp đại hiệp không thích hợp nhận phần thưởng này  !",0);
		return
	end
	if (PlayerFunLib:CheckTaskDaily(Task_TongCityWar_Date,1,"Xin lỗi đại hiệp, Phần thưởng này mỗi tuần chỉ có thể nhận 1 lần !","<") ~= 1) then
		return
	end
	if (GetJoinTongTime() < 60*24) then
		Talk(1,"","Đại hiệp là người mới gia nhạp vào bang nên không thể nhận thưởng !")
		return
	end
	if (GetTask(Task_TongCityWar_Bonus) >=  4) then
		Say("Xin lỗi! Phần thưởng này chỉ nhận tối đa 4 lần !",0);
		return
	end
	if (CalcFreeItemCellCount() <10) then
		Say("Xin lỗi! Hành trang đại hiệp không đủ 10 ô trống !",0);
		return
	end
	if (Check_CityTongWar() ==1) then
		PlayerFunLib:AddTaskDaily(Task_TongCityWar_Date,1)
		SetTask(Task_TongCityWar_Bonus, GetTask(Task_TongCityWar_Bonus) + 1)
		tbAwardTemplet:GiveAwardByList(tbItemBonus_TongCityWar, "MergerSV_201010");
	else
		Say("Xin lỗi! bang của đại hiệp không có chiếm thành nào cả !",0);
		return
	end
end

function MergerSV_TongGetBonusCitywar_Date()
		local nDate = tonumber(GetLocalDate("%Y%m%d"))
		if (nDate > End_TongGetCityWarBonus_Date) then
			return 0
		end
		return 1
end