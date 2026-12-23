Include("\\script\\tagnewplayer\\func_check.lua");
Include("\\script\\tagnewplayer\\killmonster.lua");
Include("\\script\\task\\task_addplayerexp.lua");
tbQuest=
{
	tbQuest2=
	{
		{szQuestName = "Quyết chiến Tống Kim", nId = 1},
		{szQuestName = "Truy tìm Thủy Tặc", nId = 2},
		{szQuestName = "Nâng cấp Danh Vọng", nId = 3},
		{szQuestName = "Tiêu diệt Đao Yêu", nId = 4}
	},
	tbQuest3=
	{
		{szQuestName = "Thu gom Huyền Tinh", nId = 1},
		{szQuestName = "Thu gom Mật Đồ", nId = 2},
		{szQuestName = "Thu gom Phúc Duyên", nId = 3},
		{szQuestName = "Thu gom Khiêu Chiến Lệnh", nId = 4}
	}
};
function AcceptFirstQuest()
	SetTask(Task_IsQuest, 1)
	tbAnBangHKL:AcceptTask(1, 21)
end

function FinishFirstQuest()
	if (tbAnBangHKL:CheckTaskComplete() ~= 1) then
		return
	end
	 tbAnBangHKL:CompleteTask()
	 SetTask(Task_IsFinishQuest, 1)
end

function GetSecondQuest()
	SetTask(Task_IsQuest, 2)
	local nTskRandom = random(1, getn(tbQuest.tbQuest2))
	if (nTskRandom == nil) then
		nTskRandom = 1
	end
	local nTskID = tbQuest.tbQuest2[nTskRandom].nId
	if (nTskID == nil) then
		nTskID = 1
	end
	if (nTskID == 1) then
		QuestTongKim()
	elseif (nTskID == 2) then
		QuestThuyTac()
	elseif (nTskID == 3) then
		QuestDanhVong()
	elseif (nTskID == 4) then
		QuestDaoYeu()
	end
end
function QuestTongKim()
	SetTask(Task_lag_TskID, 1)
	local nCurScoreTK = GetTask(747)
	SetTask(Task_SCore,nCurScoreTK)
	Msg2Player("Đại hiệp hãy tăng điểm tích lũy tống Kim 1000 điểm")
end
function QuestThuyTac()
	SetTask(Task_lag_TskID, 2)
	SetTask(Task_KillNPC, 0)
	Msg2Player("Đại hiệp hãy tiêu diệt Thủy Tặc đầu lĩnh")
end
function QuestDanhVong()
	SetTask(Task_lag_TskID, 3)
	SetTask(Task_SCore, GetRepute())
	Msg2Player("Đại hiệp hãy tăng điểm Danh Vọng 50 điểm")
end
function QuestDaoYeu()
	SetTask(Task_lag_TskID, 4)
	SetTask(Task_KillNPC, 0)
	Msg2Player("Đại hiệp hãy tiêu diệt 4 tên Đao Yêu ở Sơn Thần Miếu")
end

function FinishSecondQuest()
		if (GetTask(Task_lag_TskID) == 1) then --hoan thanh nhiem vu tong kim
			if (GetTask(747) >= GetTask(Task_SCore) + 1000) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 2)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành nhiệm vụ liên hoàn thứ 2, Đại hiệp có thể nhận tiếp nhiệm vụ liên hoàn thứ 3")
			else
				Talk(1, "", "Đại hiệp chưa hoàn thành nhiệm vụ !");
				return
			end
		end
		if (GetTask(Task_lag_TskID) == 2) then  --hoan thanh nhiem vu thuy tac
			if (GetTask(Task_KillNPC) == 1) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 2)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành nhiệm vụ liên hoàn thứ 2, Đại hiệp có thể nhận tiếp nhiệm vụ liên hoàn thứ 3")
			else
				Talk(1, "", "Đại hiệp chưa hoàn thành nhiệm vụ !");
				return
			end
		end
		if (GetTask(Task_lag_TskID) == 3) then
			if (GetRepute() >= GetTask(Task_SCore)+50) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 2)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành nhiệm vụ liên hoàn thứ 2, Đại hiệp có thể nhận tiếp nhiệm vụ liên hoàn thứ 3")
			else
				Talk(1, "", "Đại hiệp chưa hoàn thành nhiệm vụ !");
				return
			end
		end
		if (GetTask(Task_lag_TskID) == 4) then
			if (GetTask(Task_KillNPC) >= 4) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 2)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành nhiệm vụ liên hoàn thứ 2, Đại hiệp có thể nhận tiếp nhiệm vụ liên hoàn thứ 3")
			else
				Talk(1, "", "Đại hiệp chưa hoàn thành nhiệm vụ !");
				return
			end
		end
		
end

function GetThirdQuest()
	SetTask(Task_IsQuest, 3)
	local nTskRandom = random(1, getn(tbQuest.tbQuest3))
	if (nTskRandom == nil) then
		nTskRandom = 1
	end
	local nTskID = tbQuest.tbQuest3[nTskRandom].nId
	if (nTskID == nil) then
		nTskID = 1
	end
	if (nTskID == 1) then
		QuestHuyenTinh()
	elseif (nTskID == 2) then
		QuestMatDo()
	elseif (nTskID == 3) then
		QuestPhucDuyen()
	elseif (nTskID == 4) then
		QuestKCL()
	end
end

function QuestHuyenTinh()
		SetTask(Task_lag_TskID, 1)
		Msg2Player("Đại hiệp hãy giao nộp 1 Huyền Tinh cấp 5")
end
function QuestMatDo()
		SetTask(Task_lag_TskID, 2)
		Msg2Player("Đại hiệp hãy giao nộp 10 Mật Đồ Thần Bí")
end
function QuestPhucDuyen()
		SetTask(Task_lag_TskID, 3)
		Msg2Player("Đại hiệp hãy giao nộp 1 Phúc Duyên Lộ(lớn)")
end
function QuestKCL()
		SetTask(Task_lag_TskID, 4)
		Msg2Player("Đại hiệp hãy giao nộp 2 Khiêu Chiến Lệnh")
end

function FinishThirdQuest()
		--check cue Exp
		local curexp = GetExp()
		if (curexp < 0) then
			Talk(1, "", "Đại hiệp đang bị âm điểm kinh nghiệm, không thể nhận thưởng !.");
			return
		end
		GiveItemUI( "Nhiệm vụ giao vật phẩm", "Những thứ ta cần ngươi tìm được chưa", "yestask", "no" );
end
function yestask(nCount)
		if (GetTask(Task_lag_TskID)==1) then
			if (CheckIQuestItem(nCount,6,1,147,5,1)==1) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 3)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành chuỗi nhiệm vụ liên hoàn của ngày hôm nay! Các hạ nhận  2000000000 điểm kinh nghiệm")
				--Bonus 2 tỷ exp có cộng dồn
				tl_addPlayerExp(2000000000);
				WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."hoàn thành chuỗi nhiệm vụ nhận nhận  2000000000 điểm kinh nghiệm")
			end
		end
		if (GetTask(Task_lag_TskID)==2) then
			if (CheckIQuestItem(nCount,6,1,196,0,10)==1) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 3)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành chuỗi nhiệm vụ liên hoàn của ngày hôm nay! Các hạ nhận  2000000000 điểm kinh nghiệm")
				--Bonus 2 tỷ exp có cộng dồn
				tl_addPlayerExp(2000000000);
				WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."hoàn thành chuỗi nhiệm vụ nhận nhận  2000000000 điểm kinh nghiệm")
			end
		end
		if (GetTask(Task_lag_TskID)==3) then
			if (CheckIQuestItem(nCount,6,1,124,0,1)==1) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 3)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành chuỗi nhiệm vụ liên hoàn của ngày hôm nay! Các hạ nhận  2000000000 điểm kinh nghiệm")
				--Bonus 2 tỷ exp có cộng dồn
				tl_addPlayerExp(2000000000);
				WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."hoàn thành chuỗi nhiệm vụ nhận nhận  2000000000 điểm kinh nghiệm")
			end
		end
		if (GetTask(Task_lag_TskID)==4) then
			if (CheckIQuestItem(nCount,6,1,1499,0,2)==1) then
				SetTask(Task_lag_TskID, 0)
				SetTask(Task_IsFinishQuest, 3)
				Msg2Player("Chúc mừng đại hiệp đã hoàn thành chuỗi nhiệm vụ liên hoàn của ngày hôm nay! Các hạ nhận  2000000000 điểm kinh nghiệm")
				--Bonus 2 tỷ exp có cộng dồn
				tl_addPlayerExp(2000000000);
				WriteLog(date("%Y%m%d %H%M%S").."\t".."An Bang Hoàng Kim Lệnh"..GetAccount().."\t"..GetName().."\t".."hoàn thành chuỗi nhiệm vụ nhận nhận  2000000000 điểm kinh nghiệm")
			end
		end
			
end
function CheckIQuestItem(nCount,nG,nD,nP,nLevel,nItemNeedCount)
		local nItemCount =0
		for i=1, nCount do
			local nItemIdx = GetGiveItemUnit(i);
			itemgenre, detailtype, parttype = GetItemProp(nItemIdx)
			if (itemgenre ~= nG or detailtype ~= nD or parttype ~= nP or GetItemLevel(nItemIdx) < nLevel) then	
				Talk(1, "", "Đại hiệp xin hãy giao đúng vật phẩm ta cần !");
				return 0
			end--if
			nItemCount = nItemCount + GetItemStackCount(nItemIdx)
		end --for
		if (nItemCount ~= nItemNeedCount) then
			Talk(1, "", "Đại hiệp xin hãy giao đúng số lượng vật phẩm ta cần !");
			return 0
		end
		for i = 1, nCount do
			local nItemIdx = GetGiveItemUnit(i);
			RemoveItemByIndex(nItemIdx)
		end
		return 1
end

function ReviewCurQuest()
	local IsQ, _ = GetCurQuest()
	if (IsQ == 1) then
		 tbAnBangHKL:ReviewCurKillMonsterTask()
	elseif (IsQ == 2) then
		ReviewQuest2()
	elseif (IsQ == 3) then
		ReviewQuest3()
	else
	
	end
end

function ReviewQuest2()
	local nTskID = tbQuest.tbQuest2[GetTask(Task_lag_TskID)].nId
	local szShow = ""
		if (nTskID == nil) then
			return
		elseif (nTskID == 1) then 
			szShow = "Đại hiệp hãy tăng điểm tích lũy tống Kim 1000 điểm"
		elseif (nTskID == 2) then
			szShow = "Đại hiệp hãy tiêu diệt Thủy Tặc đầu lĩnh"
		elseif (nTskID == 3) then
			szShow = "Đại hiệp hãy tăng điểm Danh Vọng 50 điểm"
		elseif (nTskID == 4) then
			szShow = "Đại hiệp hãy tiêu diệt 4 tên Đao Yêu ở Sơn Thần Miếu"
		end
		Talk(1, "", szShow);
end

function ReviewQuest3()
	local nTskID = tbQuest.tbQuest3[GetTask(Task_lag_TskID)].nId
		local szShow = ""
		if (nTskID == nil) then
			return
		elseif (nTskID == 1) then 
			szShow ="Đại hiệp hãy giao nộp 1 Huyền Tinh cấp 5"
		elseif (nTskID == 2) then
			szShow = "Đại hiệp hãy giao nộp 10 Mật Đồ Thần Bí"
		elseif (nTskID == 3) then
			szShow = "Đại hiệp hãy giao nộp 1 Phúc Duyên Lộ(lớn)"
		elseif (nTskID == 4) then
			szShow = "Đại hiệp hãy giao nộp 2 Khiêu Chiến Lệnh"
		end
		Talk(1, "", szShow);
end

function no()
end
