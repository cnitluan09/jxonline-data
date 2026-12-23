IncludeLib("BATTLE")
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\task\\system\\task_string.lua");

Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")

Include("\\script\\lib\\awardtemplet.lua")

function cutdowntimefix(nWeekDay, nDay, nMonth, nYear, nMonthDay)
	if nDay > nMonthDay then
		nDay = nDay - nMonthDay
		nMonth = nMonth + 1
		if nMonth > 12 then
			nMonth = 1
			nYear = nYear + 1
		end
	end
	return nDay, nMonth, nYear
end

function getcutdowntime(nWeekDay, nCurTime)
	--									1,	2,	3,	4,	5,	6,	7,	8,	9,	10,	11,	12
	local tbMonthDay = {31, 28, 31, 30, 31, 30, 31, 31, 30,	31, 30, 31}
	local nTmp = nCurTime
	local nYear = floor(nTmp/100000000)
	nTmp = mod(nTmp, 100000000)
	local nMonth = floor(nTmp/1000000)
	nTmp = mod(nTmp, 1000000)
	local nDay = floor(nTmp/10000)
	nTmp = mod(nTmp, 10000)
	local nHour = floor(nTmp/100)
	nTmp = mod(nTmp, 100)
	local nMinute = nTmp;
	if ((0 == mod(nYear, 4)) and (0 ~= mod(nYear, 100))) or (0 == mod(nYear, 400)) then
		tbMonthDay[2] = tbMonthDay[2] + 1
	end
	if nWeekDay > 0 then
		nDay = nDay + 7 - nWeekDay
		nDay, nMonth, nYear = cutdowntimefix(nWeekDay, nDay, nMonth, nYear, tbMonthDay[nMonth])
	else
		if nHour < 23 then
		else
			nDay = nDay + 7
			nDay, nMonth, nYear = cutdowntimefix(nWeekDay, nDay, nMonth, nYear, tbMonthDay[nMonth])
		end
	end 
	local nResult = 0
	nResult = nMonth * 1000000 + nDay * 10000 + 2300
	return nResult
end


function wushuangmengjiang()
	Say("Để biểu dương công lao trong chiến trường, nếu như trong tuần có biểu hiện tốt sẽ được trọng thưởng!", 4, "Tìm hiểu chi tiết quy tắc/getrule", "Xem bảng tổng kết xếp hạng chiến trường/getranklist", "Xem bảng xếp hạng chiến trường hiện tại/getcurranklist", "Ta muốn lĩnh thưởng/guanghuan_sure", "Chỉ ghé chơi thôi./no")
end

function getrule()
	Say("Trong vòng 1 tuần được top 10 sẽ được từ 1 đến 10 điểm, trong một tuần nếu như đạt điểm cao nhất sẽ được triều đình sắc phong vô song mãnh tướng và ban trọng thưởng!", 2, "Ta muốn tìm hiểu việc khác/wushuangmengjiang", "Kết thúc đối thoại/no");
end

function getranklist()
	local tbNum = {"1", "2", "3", "4", "5", "6", "7", "8", "9", "10"}
	local szranklist = ""
	for i = 1, 10 do
		local szname, nrank, nsect, ngender= Ladder_GetLadderInfo(10251, i);
		if szname ~= nil and nrank ~= 0 then
			szranklist = format("%s xếp hạng %s: <%s> %d\n", szranklist, tbNum[i], szname, nrank);
		else
			szranklist = format("%s xếp hạng %s: <%s> %d\n", szranklist, tbNum[i], "Không", 0);
		end
	end
	local tbOpt = {}
	tinsert(tbOpt, {"Ta muốn tìm hiểu việc khác", wushuangmengjiang})
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	CreateNewSayEx(szranklist, tbOpt)
end

function guanghuan_sure()
	--[dinhhq][20101230]:thay doi phan thuong TKTT
--		local nWeekDay = tonumber(GetLocalDate("%w"));
--		local nCurTime = tonumber(GetLocalDate("%Y%m%d%H%M"));
--		local nCutDownTime = getcutdowntime(nWeekDay, nCurTime)
--		get_wushuangguanghuan(nCutDownTime)
	local szPlayerName = GetName()
	for i = 1, 3 do	
		local szname, nrank, nsect, ngender = Ladder_GetLadderInfo(10251, i);	
		if(szPlayerName == szname and 0 ~= nrank) then		
			local nWeek = tonumber(GetLocalDate("%W"));
			if (GetBitTask(2762, 12, 18) ~= nWeek) then
				SetBitTask(2762, 12, 18, nWeek)
				get_TTTCAward(i)				
			else
				Talk(1, "", "Chẳng phải Đại hiệp đã  nhận thưởng rồi sao?")				
			end
			return		
		end	
	end
	Say("Chỉ có mãnh tướng đạt điểm cao nhất trong tuần mới được nhận phần thưởng! Muốn nhận phần thưởng thì hãy nỗ lực giết địch!", 2, "Ta muốn tìm hiểu việc khác/wushuangmengjiang", "Kết thúc đối thoại/no")
end

function get_wushuangguanghuan(nCutDownTime)
do
	 return
end
	AddSkillState(966, 1,2, nCutDownTime, 1)
	AddSkillState(979, 1,2, nCutDownTime, 1)
end

--Change Song Jin Box bind state - Modified By DinhHQ - 20120319
local tbProduct = {szName="Tống Kim Bí Bảo",tbProp={6, 1, 2741, 1, 0, 0},nBindState=-2}	

function tetan2mibao()
	local G = 6
	local D = 1
	local P = 2740	-- 特探宝箱的p
	if GetTask(751) < 2000 then 
		Say("Điểm tích lũy của ngươi không đủ.", 1, "Đóng/no")
		return 
	end
	-- 判定是否存在特探宝箱
	local nCount = CalcItemCount(3, G, D, P, -1) 
	
	if nCount == 0 then
		Say("Không có Bảo Rương Đặc Thám không thể đổi.", 1, "Đóng/no")
		return
	end
	-- 减去宝箱
	ConsumeItem(3, 1, G, D, P, -1)	-- 特探宝箱的p
	tbAwardTemplet:GiveAwardByList(%tbProduct, "tetanbaoxiang2songjingmibao", 1)
end

function jifen2mibao()
	local nEnergyMark = 100
	local nJifenMark = 500
	local nEnergy = GetEnergy()
	if nEnergy < nEnergyMark then
		Say("Tinh Lực của ngươi không đủ, lần sau lại đến nhé", 1, "Đóng/no")
		return
	end
	
	local nJifen = nt_getTask(747)
	if nJifen < nJifenMark then
		Say("Điểm tích lũy của ngươi không đủ.", 1, "Đóng/no")
		return
	end
	
	ReduceEnergy(nEnergyMark)	-- 扣掉精力
	nt_setTask(747, floor(nt_getTask(747) - nJifenMark)) -- 扣掉积分
	tbAwardTemplet:GiveAwardByList(%tbProduct, "jifenjingli2songjingmibao", 1)
	Jilu_jinglixiaohao(nEnergyMark)	-- 数据埋点第一期
end

nWidth = 1
nHeight = 1
nFreeItemCellLimit = 0.02

function duihuangmibao()
	local szMsg = format("Chọn hình thức đổi :")
	local tbOpt = {}
	
	if CountFreeRoomByWH(nWidth, nHeight, nFreeItemCellLimit) < nFreeItemCellLimit then
		Say(format("Để bảo vệ sự an toàn vật phẩm của ngươi, vin hãy bảo đảm hành trang còn dư 1 %dx%d", nWidth, nHeight))
		return 
	end
	
	tinsert(tbOpt, {"Đặc Thám Bảo Rương", tetan2mibao})
	tinsert(tbOpt, {"Điểm tích lũy và Tinh Lực", jifen2mibao})
	CreateNewSayEx(szMsg, tbOpt)	
end

function Jilu_jinglixiaohao(nCount)
	AddStatData("jlxiaohao_duihuansongjinmibao", nCount)
end

function getcurranklist()
	local tbNum = {"1", "2 ", "3", "4", "5", "6", "7", "8", "9", "10"}
	local szranklist = ""
	for i = 1, 10 do
		local szname, nrank, nsect, ngender= Ladder_GetLadderInfo(10250, i);
		if szname ~= nil and nrank ~= 0 then
			szranklist = format("%s xếp hạng %s: <%s> %d\n", szranklist, tbNum[i], szname, nrank);
		else
			szranklist = format("%s xếp hạng %s: <%s> %d\n", szranklist, tbNum[i], "Không", 0);
		end
	end
	local tbOpt = {}
	tinsert(tbOpt, {"Ta muốn tìm hiểu việc khác", wushuangmengjiang})
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	CreateNewSayEx(szranklist, tbOpt)
end

function get_TTTCAward(nRank)
	local tbExp =
		 {
			{nExp =400e6},
			{nExp =300e6},
			{nExp =200e6}								
		};
	local szLog = format("Phần thưởng Tống Kim Thiên Tử Tham Chiến hạng %d", nRank)
	tbAwardTemplet:GiveAwardByList(tbExp[nRank], szLog)
end