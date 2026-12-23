-- 120级技能任务，120级技能书

Include("\\script\\task\\lv120skill\\head.lua")
Include("\\script\\item\\skillbook.lua")

function main(idxItem)
	-- SHXT u33b: khong cap ky nang 120 cho Thien Nhan.
	if GetLastFactionNumber() == 7 then return 1 end
	
	if GetLastFactionNumber()==-1 then	
		Msg2Player("<color=yellow>Chưa gia nhập môn phái, không thể học kỹ năng này!<color>");
		return 1;
	end;
	
	if GetLevel()<120 then
		Msg2Player("<color=yellow>Đẳng cấp chưa đủ 120, không thể học kỹ năng này!<color>");
		return 1;
	end;
	
	if GetTask(LV120_SKILL_ID)>0 then
		Msg2Player("<color=yellow>Đã lĩnh hội được kỹ năng 120 rồi, còn muốn học thêm nữa sao?<color>");
		return 1;
	end;
	
	if (LearnSkillByBook(GetLastFactionNumber(), LV120SKILL_LIST) == 0) then
		SetTask(LV120_SKILL_ID, LV120SKILL_LIST[GetLastFactionNumber()][1])
		WriteLog("[Ghi lại việc học kỹ năng cấp 120]"..date(" [%y năm %m tháng %d ngày  %H giờ %M phút]").." [mật mã:"..GetAccount().."] [nhân vật:"..GetName().."] Sử dụng sách kỹ năng cấp 120, học được kỹ năng:"..GetLastFactionNumber());
		return 0
	end
	return 1
end
