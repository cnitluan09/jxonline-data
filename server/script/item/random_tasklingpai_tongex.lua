--特殊任务令牌文件
Include([[\script\tong\workshop\tongcolltask.lua]]);

function main(nItem)
	_, nTongID = GetTongName();
	if (nTongID <= 0) then
		Say("Chưa gia nhập <color=yellow>bang phái<color>, không thể sử dụng lệnh bài nhiệm vụ đặc biệt.", 0);
		Msg2Player("Chưa gia nhập <color=yellow>bang phái<color>, không thể sử dụng lệnh bài nhiệm vụ đặc biệt.");
		return 1;
	end;
	local nCount = GetTask(TASK_LP_COUNT);
	SetTask(TASK_LP_ITEMID, nItem); --获取令牌等级
	
	if (nCount > 0) then
		Say("<color=green>Lệnh bài nhiệm vụ<color>: Hiện tại có nhiệm vụ ngẫu nhiên chưa hoàn thành, vẫn muốn tiếp nhận nhiệm vụ mới sao?", 2,
			"Đúng vậy, ta muốn hủy bỏ nhiệm vụ trước đây/cancelformertask",
			"Không phải, đợi một lát đã!/OnCancel");
		return 1;
	else
		wanttask()
		return 1;
	end;
end;

--取消一个任务令牌任务。
function cancelformertask()
	if (GetTask(TASK_LP_COUNT) ~= 0) then
		rwlp_cleartask();
		Say("Đã hủy bỏ nhiệm vụ <color=yellow>Lệnh bài nhiệm vụ đặc biệt<color>.", 0);
		Msg2Player("Đã hủy bỏ nhiệm vụ <color=yellow>Lệnh bài nhiệm vụ đặc biệt<color>.");
	end;
end;

-- 接受令牌任务
function wanttask()
	if (GetTask(TASK_LP_COUNT) ~= 0) then
		Say("Hiện có nhiệm vụ Lệnh bài nhiệm vụ đặc biệt, không thể tiếp nhận nhiệm vụ mới.", 0);
		return
	end;
	
	local nLevel, nWorkshopIdx, nCount, nItem, nResult;
	
	nItem = GetTask(TASK_LP_ITEMID);
	nLevel = GetItemParam(nItem, 3);
	nWorkshopIdx = GetItemParam(nItem, 4);
	nCount = GetItemParam(nItem, 5);
	if (not nCount or nCount == 0) then
		nResult = init_task()
		nLevel = GetItemParam(nItem, 3);
		nWorkshopIdx = GetItemParam(nItem, 4);
		nCount = GetItemParam(nItem, 5);
	end;
	
	local szContent = "<color=yellow>"..nLevel.."<color> trở lên ở các bang hội khác nhau<color=yellow>"..tab_Workshop[nWorkshopIdx].."Phường tổng quản<color>, ";
	if (nResult == 0) then
		Say("vốn muốn ngươi đi tìm vài vị "..szContent..", nhưng tiếc là đẳng cấp <color=yellow>"..tab_Workshop[nWorkshopIdx].." phường<color> của các bang hội đều không đủ, lần sau đến thử xem.", 0);
		Msg2Player("Tạm thời không có đủ "..szContent..", lần sau đến thử xem.");
		return
	end;
	
	szContent = "<color=yellow>"..nCount.."<color> vị"..szContent;
	Say("bổn bang<color=yellow>"..tab_Workshop[nWorkshopIdx].."Phường tổng quản<color> dạo này tinh thần không được tốt, muốn lên kinh ứng thí nhưng cần phải thu thập đủ Thư tiến cử của các danh sỹ nơi đây. Phiền ngươi đi tìm giúp "..szContent.."Thư tiến cử của họ.", 2,
	"Được, ta sẽ cố gắng./#lp_confirm("..nLevel..","..nWorkshopIdx..","..nCount..", 1)",
	"Nhiệm vụ này khó quá, ta không dám nhận./#lp_confirm("..nLevel..","..nWorkshopIdx..","..nCount..", 0)");
end;

--初始化一个任务
function init_task()
	local nLPLvl = GetItemParam(GetTask(TASK_LP_ITEMID), 1); -- 令牌的等级
	
	local nLevel, nWorkshopIdx, nCount;
	nLevel = 1;
	nWorkshopIdx = random(1, 7); -- 随机一个作坊
	
	if (nLPLvl == 1) then
		nLevel = random(1, 3);
	elseif (nLPLvl == 2) then
		nLevel = random(4, 6);
	elseif (nLPLvl == 3) then
		nLevel = random(7, 8);
	end;
	
	nCount = random(1, 9);
	local nMax = get_workshop_count(nWorkshopIdx, nLevel);
	if (not nMax) then
		nMax = 0;
	end;
	if (nCount > nMax) then
		nCount = nMax;
	end;
	
	local nItem = GetTask(TASK_LP_ITEMID);
	SetSpecItemParam(nItem, 3, nLevel);
	SetSpecItemParam(nItem, 4, nWorkshopIdx);
	SetSpecItemParam(nItem, 5, nCount);
	SyncItem(nItem);
	if (nCount > 0) then
		return 1;
	end;
	return 0;
end;

function lp_confirm(nLevel, nWorkshopIdx, nCount, bOK)
	local szContent = "<color=yellow>"..nCount.."<color>vị <color=yellow>"..nLevel.."<color> trở lên ở các bang hội khác nhau<color=yellow>"..tab_Workshop[nWorkshopIdx].."Phường tổng quản<color>";
	
	nt_SetTask(TASK_LP_ZONGGUANIDX, nWorkshopIdx);
	nt_SetTask(TASK_LP_ZONGGUANLEVEL, nLevel);
	
	if (bOK == 1) then
		Say("bổn bang<color=yellow>"..tab_Workshop[nWorkshopIdx].."Phường tổng quản<color> dạo này tinh thần không được tốt, muốn lên kinh ứng thí nhưng cần phải thu thập đủ Thư tiến cử của các danh sỹ nơi đây. Phiền ngươi đi tìm giúp "..szContent.."Thư tiến cử của họ.", 1, "Ta biết rồi!/lp_confirmtwo");
	else
		Say("bổn bang<color=yellow>"..tab_Workshop[nWorkshopIdx].."Phường tổng quản<color> muốn ngươi tìm giúp "..szContent.."Thư tiến cử, ngươi không có thời gian sao?",2 ,"Ta vẫn chưa nhận nhiệm vụ này./lp_confirmtwo", "Ta thật sự không muốn nhận nhiệm vụ này./OnCancel");
	end;
end;

function lp_confirmtwo()
	local nItem = GetTask(TASK_LP_ITEMID);

	local nCount = GetItemParam(nItem, 5);
	local nWorkshopIdx = GetTask(TASK_LP_ZONGGUANIDX);
	local nLevel = GetTask(TASK_LP_ZONGGUANLEVEL);
	
	if (nItem > 0) then
		if (RemoveItemByIndex(nItem) ~= 1) then
			return
		end;
	end;

	nt_SetTask(TASK_LP_COUNT, nCount);
	Msg2Player("Bạn đồng ý đi gặp <color=yellow>"..nCount.."<color> <color=yellow>"..tab_Workshop[nWorkshopIdx].."Phường tổng quản<color> để nhận nhiệm vụ Thư tiến cử, đẳng cấp <color=yellow>"..tab_Workshop[nWorkshopIdx].." phường<color> cần đạt cấp <color=yellow>"..nLevel.."<color>.");
end;
