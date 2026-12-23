--Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\event\\vng\\MergeServer201010\\head.lua")
--Include("\\script\\tong\\tong_header.lua")
--Include("\\script\\missions\\citywar_global\\head.lua");
Include("\\script\\missions\\citywar_global\\infocenter_head.lua")

function MergeSV_TongGetBonus()
	if checkBangHuiLimit() == 0 then
			Say("Xin lỗi! Đại hiệp chưa gia nhập bang hội nào cả!",0);
			return 0;
	end
	local szTongName, nTongID = GetTongName();
	local figure = TONGM_GetFigure(nTongID, GetName())
	if (figure ~= TONG_MASTER) then
		Say("Thật đáng tiếc, chỉ có bang chủ mới có thể nhận phần thưởng.", 0)
		return
	end
	local IsTongGetItem = TONG_GetTaskValue(nTongID, Task_TongGet_Award) 
	if (IsTongGetItem ~= 0) then
		Say("Phần thưởng này mỗi bang hội chỉ nhận 1 lần.", 0)
		return
	end
	checkCreatLG(szTongName);
	checkJoinLG(szTongName);
	TONG_ApplySetTaskValue(nTongID, Task_TongGet_Award, 1)
	local nCurCount = LG_GetMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName,szTongName,LGTSK_TIAOZHANLING_COUNT)
	LG_ApplyAppendMemberTask(TIAOZHANLING_LGTYPE,TIAOZHANLING_LGName, szTongName, LGTSK_TIAOZHANLING_COUNT, 10000, "", "");
	Msg2Player("Đại hiệp nộp thành công 10000 Khiêu Chiến Lệnh cho Bang Hội !")
	WriteLog(date("%Y%m%d %H%M%S").."\t".."Event Merge Server 2001010"..GetAccount().."\t"..GetName().."\t".."Nộp thành công 10000 KCL cho Bang Hội")
end