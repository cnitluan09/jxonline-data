Include("\\script\\activitysys\\config\\1005\\main_func.lua")
function main(nItemIdx)
	if tbPVLB_Check:IsNewPlayer() ~= 1 then
		Talk(1, "", "Các hạ không đủ điều kiện tham gia chương trình.")
		return 1
	end
	if tbPVLB_Check:CheckTime() ~= 1 then
		Talk(1, "", "Hiện tại không phải là thời gian diễn ra chương trình.")
		return 1
	end
	if PlayerFunLib:VnCheckInCity () ~= 1 then
		return 1
	end
	tbPVLB_Main:MainDialog()
	return 1
end