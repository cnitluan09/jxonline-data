IL("TITLE");
IncludeLib("SETTING");
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\misc\\eventsys\\type\\npc.lua");

function VongSangChuyenSinh()
	local tbOption = {"Ngươi muốn nhận vòng sáng nào?"};
		tinsert(tbOption, "Vòng sáng chuyển sinh lần 1/vongsang_ts1")
		tinsert(tbOption, "Vòng sáng chuyển sinh lần 2/vongsang_ts2")
		tinsert(tbOption, "Vòng sáng chuyển sinh lần 3/vongsang_ts3")
		tinsert(tbOption, "Vòng sáng chuyển sinh lần 4/vongsang_ts4")
		tinsert(tbOption, "Vòng sáng chuyển sinh lần 5/vongsang_ts5")
		tinsert(tbOption, "Kết thúc đối thoại./no")
	CreateTaskSay(tbOption)
end

function vongsang_ts1()
	local n_transcount = ST_GetTransLifeCount();
	if (n_transcount < 1) then
		Talk(1, "", "Bạn chưa đủ điều kiện để nhận được hỗ trợ này, hãy đi tu luyên tiếp đi.")
	return end
	local nID = 5001;
	if (Title_GetActiveTitle() == nID) then
		Talk(1, "", "Bạn đang sử dụng vòng sáng này, không thể nhận thêm lần nửa. Khi nào mất vòng sáng rồi đến đây gặp ta để nhận lại.")
	return end
	SetTask(1122, nID)
	Title_AddTitle(nID, 1, 30*24*60*60*18);
	Title_ActiveTitle(nID);
end

function vongsang_ts2()
	local n_transcount = ST_GetTransLifeCount();
	if (n_transcount < 2) then
		Talk(1, "", "Bạn chưa đủ điều kiện để nhận được hỗ trợ này, hãy đi tu luyên tiếp đi.")
	return end
	local nID = 5002;
	if (Title_GetActiveTitle() == nID) then
		Talk(1, "", "Bạn đang sử dụng vòng sáng này, không thể nhận thêm lần nửa. Khi nào mất vòng sáng rồi đến đây gặp ta để nhận lại.")
	return end
	SetTask(1122, nID)
	Title_AddTitle(nID, 1, 30*24*60*60*18);
	Title_ActiveTitle(nID);
end

function vongsang_ts3()
	local n_transcount = ST_GetTransLifeCount();
	if (n_transcount < 3) then
		Talk(1, "", "Bạn chưa đủ điều kiện để nhận được hỗ trợ này, hãy đi tu luyên tiếp đi.")
	return end
	local nID = 5003;
	if (Title_GetActiveTitle() == nID) then
		Talk(1, "", "Bạn đang sử dụng vòng sáng này, không thể nhận thêm lần nửa. Khi nào mất vòng sáng rồi đến đây gặp ta để nhận lại.")
	return end
	SetTask(1122, nID)
	Title_AddTitle(nID, 1, 30*24*60*60*18);
	Title_ActiveTitle(nID);
end

function vongsang_ts4()
	local n_transcount = ST_GetTransLifeCount();
	if (n_transcount < 4) then
		Talk(1, "", "Bạn chưa đủ điều kiện để nhận được hỗ trợ này, hãy đi tu luyên tiếp đi.")
	return end
	local nID = 5004;
	if (Title_GetActiveTitle() == nID) then
		Talk(1, "", "Bạn đang sử dụng vòng sáng này, không thể nhận thêm lần nửa. Khi nào mất vòng sáng rồi đến đây gặp ta để nhận lại.")
	return end
	SetTask(1122, nID)
	Title_AddTitle(nID, 1, 30*24*60*60*18);
	Title_ActiveTitle(nID);
end

function vongsang_ts5()
	local n_transcount = ST_GetTransLifeCount();
	if (n_transcount < 5) then
		Talk(1, "", "Bạn chưa đủ điều kiện để nhận được hỗ trợ này, hãy đi tu luyên tiếp đi.")
	return end
	local nID = 5005;
	if (Title_GetActiveTitle() == nID) then
		Talk(1, "", "Bạn đang sử dụng vòng sáng này, không thể nhận thêm lần nửa. Khi nào mất vòng sáng rồi đến đây gặp ta để nhận lại.")
	return end
	SetTask(1122, nID)
	Title_AddTitle(nID, 1, 30*24*60*60*18);
	Title_ActiveTitle(nID);
end


--pEventType:Reg("Lễ Quan", "Nhận vòng sáng chuyển sinh", VongSangChuyenSinh);