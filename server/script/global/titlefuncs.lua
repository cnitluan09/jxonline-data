IL("TITLE");
MAX_TITLE_PERPAGE = 5
TASK_ACTIVE_TITLE = 1122

function change_title()
	Say("Bạn muốn ta giúp việc gì?", 3,  "Tìm xem hoặc kích hoạt danh hiệu đã có /#title_ShowTitleList(1)", "Không kích hoạt danh hiệu hiện thời/#title_choose(0)", "Không cần/OnCancel")
end

function title_ShowTitleList(nPage)
	local tab = Title_GetTitleTab()
	
	if (tab == nil or getn(tab) == 0) then
		Say("Trước mặt bạn không có danh hiệu nào hết!",0)
		return
	end
	
	local titletab = {};
	local iter = 1
	--非第一页则显示上一页
	if (nPage > 1) then
		titletab[iter] = "Trang trước/#title_ShowTitleList("..(nPage - 1)..")"
		iter = iter + 1
	end
	
	--如果页数用完的话
	if (getn(tab) <= MAX_TITLE_PERPAGE * nPage) then
		for i = MAX_TITLE_PERPAGE * (nPage - 1) + 1, getn(tab) do 
			titletab[iter] = Title_GetTitleName(tab[i]).."/#title_choose("..tab[i]..")";
			iter = iter + 1
		end
	else
		for i = 1, MAX_TITLE_PERPAGE do 
			tabiter = i + (nPage - 1)*MAX_TITLE_PERPAGE 
			titletab[iter] = Title_GetTitleName(tab[tabiter]).."/#title_choose("..tab[tabiter]..")";
			iter = iter + 1
		end
		titletab[iter] = "Trang kế /#title_ShowTitleList("..(nPage + 1)..")"
		iter = iter + 1
	end
	
	titletab[iter] = "Giữ lại ban đầu/OnCancel"
	iter = iter + 1
	Say("Trước mắt bạn đang nhận danh hiệu là "..getn(tab)..", bạn muốn kích hoạt danh hiệu nào?", getn(titletab), titletab);
end

function title_choose(titleid)
	Title_ActiveTitle(titleid)
	SetTask(TASK_ACTIVE_TITLE,titleid)
end

function title_loginactive()
	Title_ActiveTitle(GetTask(TASK_ACTIVE_TITLE))
end;