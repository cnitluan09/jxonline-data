Include("\\script\\event\\other\\caipiao\\head_gs.lua")
Include("\\script\\event\\poster\\head.lua")

function main()
	

	local nDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	if (nDate >= 201006190000 and nDate <= 201007310000) then
		local tbOpt = {}
		local szTitle = "<#>".."Xin hỏi Đại hiệp cần gì?";
		tinsert(tbOpt, "Ta muốn nhận phần thưởng Poster/GetDialogPoster")
		tinsert(tbOpt, "Thoát/OnCancel")
		Say(szTitle, getn(tbOpt), tbOpt)
	end

	
	if 201002040000 > nDate or nDate > 201003220000 then
		--return Talk(1, "", "Hoạt động đã kết thúc.")	
	else
	
		local szTitle = "<npc>".."Phát tài rồi! Thật là may mắn, xem ra các hạ rất có duyên với trò này!";
		
		
		
		local nWeekDay = tbCaiPiao:GetCurAwardWeekDay()
		
		local szKey = ""
		local szKey2 = ""
		if not nWeekDay or nWeekDay <=0 then
			
			szKey = nil
		elseif mod(nWeekDay, 10) == 0 then
			szKey = "Phần thưởng mỗi tuần"
			szKey2 = szKey
		else
			szKey = "đợt này"
			szKey2 = "Phần thưởng đợt này"
		end
		
		
		
		local tbOpt = {}
		if szKey then
			local szOpt1 = format("Xem số trúng thưởng %s", szKey)
			local szOpt2 = format("Nhận %s", szKey2)	
			tinsert(tbOpt, {szOpt1, tbCaiPiao.QueryResult,{tbCaiPiao, nWeekDay}})
			tinsert(tbOpt, {szOpt2, tbCaiPiao.ApplyGetAward,{tbCaiPiao, nWeekDay}})
			tinsert(tbOpt, {"Ta chỉ tiện đường ghé chơi"})
		else
			tinsert(tbOpt, {"Hiện tại vẫn chưa có kết quả, đợi có kết quả rồi lại đến nhé!"})
		end
			
		
		CreateNewSayEx(szTitle, tbOpt)
	end
end

