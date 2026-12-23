--武林荣誉令

Include("\\script\\missions\\leaguematch\\head.lua")

WLLS_HONOUR_ITEM_TB	= {
	[1254]	= {500, "Lệnh bài vinh dự Hoàng Kim"},
	[1255]	= {100, "Lệnh bài vinh dự Bạch Ngân"},
	[1256]	= {50, "Lệnh bài vinh dự Thanh đồng"},
	[1257]	= {10, "Lệnh bài vinh dự Hàn thiết"},
}

--主对话框
function main(nItemIndex)
	local nG, nD, nP	= GetItemProp(nItemIndex)
	local tbItem	= WLLS_HONOUR_ITEM_TB[nP]
	if (not tbItem) then
		Say("Cần thương dược gì không?",0)
		return 1
	end
	SetTask(WLLS_TASKID_HONOUR, GetTask(WLLS_TASKID_HONOUR) + tbItem[1])
	SyncTaskValue(WLLS_TASKID_HONOUR)
	local szlog = format("Đã sử dụng %s, điểm vinh dự tăng thêm <color=yellow>%d<color> điểm.", 
									tbItem[2], tbItem[1])
	Msg2Player(szlog)
	wlls_award_log(format("%s, tổng cộng có %d điểm", szlog, GetTask(WLLS_TASKID_HONOUR)))
end
