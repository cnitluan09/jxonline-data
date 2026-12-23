IncludeLib("RELAYLADDER")

Include("\\script\\lib\\awardtemplet.lua");
tbDenggaoItemAward =
{
	[1]		= {szName = "Túi thức ăn",		tbProp = {3, 6, 1, 2018, -1},	nScore = 10},
	[2]		= {szName = "Bình nước", 		tbProp = {3, 6, 1, 2019, -1},	nScore = 30},
	[3]		= {szName = "Túi vật dụng cá nhân", 	tbProp = {3, 6, 1, 2016, -1},	nScore = 260},
	[4]		= {szName = "Túi Y Tế", 		tbProp = {3, 6, 1, 2017, -1},	nScore = 60},
};

tbDenggaoScore =
{
	[1]	= {500, 	2000000,	"Xin chúc mừng! Bạn đã đạt đến độ cao 500m, con đường phía trước sẽ rất cheo leo và hiểm trở, hãy cố lên nhé!"},
	[2]	= {1000, 	3000000,	"Xin chúc mừng! Bạn đã đạt đến độ cao 1000m, con đường phía trước sẽ rất cheo leo và hiểm trở, hãy cố lên nhé!"},
	[3]	= {1500, 	5000000,	"Xin chúc mừng! Bạn đã đạt đến độ cao 1500m, con đường phía trước sẽ rất cheo leo và hiểm trở, hãy cố lên nhé!"},
	[4]	= {2000, 	10000000,	"Xin chúc mừng! Bạn đã đạt đến độ cao 2000m, con đường phía trước sẽ rất cheo leo và hiểm trở, hãy cố lên nhé!"},
	[5]	= {2200, 	15000000,	"Mặt trời đã đứng bóng, hãy dừng chân 1 lát. Từ đây trở đi, chúng ta sẽ phải vượt qua rất nhiều ngọn núi cao hơn"},
	[6]	= {2800, 	20000000,	"Trời đã tối rồi, hãy dựng lều để nghĩ ngơi, đêm nay chúng ta sẽ cùng đốt lửa và ca hát!"},
	[7]	= {2900, 	20000000,	"Chắc hẳn sức khỏe của bạn đã hồi phục sau 1 đêm ngon giấc. Còn chần chờ gì nữa, hãy tăng tốc thật nhanh để cùng lên đỉnh Fansipan nào"},
	[8]	= {3000, 	20000000,	"Cố gắng lên nào. Chúng ta đã nhìn thấy đỉnh Fansipan rồi!"},
	[9]	= {3143, 	30000000,	"Chúc mừng! Bạn đã chinh phục đỉnh FanXiPan rồi!"},
};

tbTop10Award	=
{
	[1]	=
	{
		[1]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}}, 
		[2]	= {szName = "Huyền Chân Đơn",	tbProp = {6, 1, 1678, 1, 0, 0}, tbParam = {1500000000}},
		[3]	= {szName = "Thần bí khoáng thạch", tbProp = {6, 1, 398, 1, 0, 0}},
	},
	[2]	=
	{
		[1]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}}, 
		[2]	= {szName = "Huyền Chân Đơn",	tbProp = {6, 1, 1678, 1, 0, 0}, tbParam = {1500000000}},
	},
	[3]	=
	{
		[1]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
		[3]	= {szName = "Thần bí khoáng thạch", tbProp = {6, 1, 398, 1, 0, 0}},
	},
	[4]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
	[5]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
	[6]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
	[7]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
	[8]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
	[9]	= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
	[10]= {szName = "Thiên Sơn Tuyết Liên", tbProp = {6, 1, 1431, 1, 0, 0}},
};

function item_exchange_score()
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Đại hiệp vẫn chưa đủ cấp 50 hoặc vẫn chưa nộp thẻ, vì vậy không thể tham gia hoạt động", 0);
		return
	end
	local ndate = tonumber(GetLocalDate("%m%d"));
	if (GetTask(jf0904_TSK_denggao_ndate) ~= ndate) then
		SetTask(jf0904_TSK_denggao_ndate, ndate);
		SetTask(jf0904_TSK_denggao_curscore, 0);
	end
	tbDialog = {};
	for i = 1, getn(tbDenggaoItemAward) do
		tinsert(tbDialog, format("%s/#useitem(%d)", tbDenggaoItemAward[i].szName, i));
	end
	tinsert(tbDialog, getn(tbDialog)+1, "Ta chỉ tiện đường đến chơi./OnCancel");
	Say("Xin mời chọn vật phẩm muốn đổi", getn(tbDialog), unpack(tbDialog));
end

function useitem(nIdx)
	local nCount = CalcItemCount(unpack(tbDenggaoItemAward[nIdx].tbProp));	-- 背包中的当前物品数量
	
	if (nCount == 0) then
		Say(format("Trong hành trang không có %s!", tbDenggaoItemAward[nIdx].szName), 0);
		return
	end
	
	if (GetTask(jf0904_TSK_denggao_totscore) >= 3143) then
		SetTask(jf0904_TSK_denggao_totscore, 3143);
		Say("Điểm tích lũy của đại hiệp đã đến giới hạn cao nhất, hãy đổi phần thưởng trước đi đã.", 0);
		return
	end
	
	local nCurScore = GetTask(jf0904_TSK_denggao_curscore);
	if (nCurScore + tbDenggaoItemAward[nIdx].nScore > 500) then
		Say(format("Mỗi người mỗi ngày chỉ được  500 điểm tích lũy từ hoạt động, hôm nay đã thu được %d điểm, không thể sử dụng thêm %s", nCurScore, tbDenggaoItemAward[nIdx].szName));
		return
	end
	
	if (floor((500 - nCurScore)/tbDenggaoItemAward[nIdx].nScore) < nCount) then
		nCount = floor((500 - nCurScore) / tbDenggaoItemAward[nIdx].nScore);
	end
	SetTaskTemp(114, nIdx);
	AskClientForNumber("exchangeitem", 0, nCount, "Nhập số cần đổi")
end

function exchangeitem (nCount)
	local nIdx = GetTaskTemp(114);
	local tbProp = tbDenggaoItemAward[nIdx].tbProp;
	
	local n_Count 	= CalcItemCount(unpack(tbProp));	-- 背包中的当前物品数量
	local nCurScore	= GetTask(jf0904_TSK_denggao_curscore);
	if (floor((500 - nCurScore)/tbDenggaoItemAward[nIdx].nScore) < n_Count) then
		n_Count = floor((500 - nCurScore) / tbDenggaoItemAward[nIdx].nScore);
	end
	if (nCount > n_Count) then
		Msg2Player("Nhập số sai!", 0);
		return
	end
	
	local bP = ConsumeItem(tbProp[1], nCount, tbProp[2], tbProp[3], tbProp[4], tbProp[5]); --  返回1扣除成功，返回0失败，nCount为指定扣除的数量
	if (bP <= 0) then
		print(format("Trừ %s thất bại!", tbDenggaoItemAward[nIdx].szName));
		return
	end
	
	local nAddedScore = nCount * tbDenggaoItemAward[nIdx].nScore;
	SetTask(jf0904_TSK_denggao_curscore, GetTask(jf0904_TSK_denggao_curscore) + nAddedScore);	-- 每天的积分要加个当前的分数
	Say(format("Đổi thành công %d %s, điểm tích lũy hôm nay là %d.", nCount, tbDenggaoItemAward[nIdx].szName, GetTask(jf0904_TSK_denggao_curscore)), 0);
	SetTask(jf0904_TSK_denggao_totscore, GetTask(jf0904_TSK_denggao_totscore) + nAddedScore);
	if (GetTask(jf0904_TSK_denggao_totscore) >= 3143) then
		SetTask(jf0904_TSK_denggao_totscore, 3143);
		Say("Điểm tích lũy đã đạt đến giới hạn cao nhất, trước tiên hãy đổi điểm thành phần thưởng đi đã.", 0);
	end
end

function view_score()
	Say(format("Điểm tích lũy hiện thời là %d, đại hiệp có muốn đổi phần thưởng không?", GetTask(jf0904_TSK_denggao_totscore)), 2, "Muốn/turn_score_2_exp", "Ta chỉ hỏi qua cho biết/OnCancel");
end

function turn_score_2_exp()
	if (GetTask(jf0904_TSK_denggao_totscore) < tbDenggaoScore[GetTask(jf0904_TSK_denggao_nidx)][1]) then
		Say("Hiện tại đại hiệp không thể đổi thành phần thưởng được.", 0);
		return
	end
	
	for i = GetTask(jf0904_TSK_denggao_nidx), getn(tbDenggaoScore) do
		if (GetTask(jf0904_TSK_denggao_totscore) >= tbDenggaoScore[i][1]) then
			Say(tbDenggaoScore[i][3], 0);
			if (tbDenggaoScore[i][2] + GetTask(jf0904_TSK_denggao_totexp) > 500000000)then
				AddOwnExp(500000000 - GetTask(jf0904_TSK_denggao_totexp))
				SetTask(jf0904_TSK_denggao_totexp, 500000000);
			else
				AddOwnExp(tbDenggaoScore[i][2]);
				SetTask(jf0904_TSK_denggao_totexp, GetTask(jf0904_TSK_denggao_totexp) + tbDenggaoScore[i][2]);	
			end
		else
			SetTask(jf0904_TSK_denggao_nidx, i);
			break;
		end
	end
	if (GetTask(jf0904_TSK_denggao_totscore) >= 3143) then
		SetTask(jf0904_TSK_denggao_nidx, 1);
		SetTask(jf0904_TSK_denggao_totscore, 0);
		SetTask(jf0904_TSK_denggao_gettoptimes, GetTask(jf0904_TSK_denggao_gettoptimes)+1);
		if (GetTask(jf0904_TSK_denggao_gettoptimes) == 1) then
			Ladder_NewLadder(10262, GetName(), 3143, 0);
		end
	end
end

function view_top10_player()
	tbRoleName = {};
	for i = 1, 10 do
		RoleName = Ladder_GetLadderInfo(10262, i);
		if (RoleName == "" and i == 1) then
			Say("Bảng xếp hạng tạm thời chưa có thông tin!", 0);
			return
		end
		tinsert(tbRoleName, getn(tbRoleName)+1, "hạng thứ "..i.."Thứ hạng: \t"..RoleName.."/OnCancel");
	end
	tinsert(tbRoleName, getn(tbRoleName)+1, "Ta chỉ đến xem!/OnCancel");
	Say("Bảng xếp hạng:", getn(tbRoleName), unpack(tbRoleName));
end

function get_award()
	if CalcFreeItemCellCount() < 3 then
		Say("Để bảo đảm an toàn cho vật phẩm, xin mời để hành trang còn thừa 3 ô trống", 0);
		return
	end
	local nrank = 0;
	for i = 1, 10 do
		RoleName = Ladder_GetLadderInfo(10262, i);
		if (RoleName == GetName()) then
			nrank = i;
			break;
		end
	end
	if (nrank <= 0 or nrank > 10) then
		Say("Đại hiệp vẫn chưa vào bảng xếp hạng nên không thể nhận thưởng được", 0);
		return
	end
	if(GetTask(jf0904_TSK_denggao_getaward) == 0) then
		tbAwardTemplet:GiveAwardByList(tbTop10Award[nrank], "Nhận thưởng top 10 chinh phục đỉnh FanXiPan");
		Say(format("Chúc mừng đại hiệp là người thứ %d chinh phục đỉnh FanXiPan!  Đây là phần thưởng của ngươi xin hãy nhận lấy!", nrank),0);
		AddGlobalNews(format("Chúc mừng %s là người thứ %d chinh phục đỉnh FanXiPan!", GetName(), nrank));
		SetTask(jf0904_TSK_denggao_getaward, 1);
	else
		Say("Ngươi đã nhận phần thưởng này rồi", 0);
	end
end

function about_denggao()
	Say("Lễ Quan: Hoạt động chinh phục FanXiPan diễn ra từ 28-04-2009 đến 24:00 31-05-2009. Trong thời gian hoạt động, các vị đại hiệp có thể đến Hoàng Liên Lão Lão (390/317) đăng ký chinh phục đỉnh FanXiPan.", 0);
end