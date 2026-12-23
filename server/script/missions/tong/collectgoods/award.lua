-- 奖励.lua (帮会招募弟子活动)
if (not __COLLG_AWARD_H__) then
	__COLLG_AWARD_H__ = 1;
Include([[\script\missions\tong\collectgoods\head.lua]]);
IncludeLib("FILESYS");

tabExp = {
2000000,
2000000,
2000000,
1500000,
1500000,
1500000,
1000000,
1000000,
1000000,
1000000
};

collg_tabRate = {--小福缘 仙草露 随机PK丸 中福缘 4级玄晶 大福缘 5级玄晶 随机水晶 任务卷轴 6级玄晶 7级玄晶 8级玄晶
	{0, 0, 0, 0, 0, 0.27, 0.2755, 0.12, 0.2, 0.1, 0.03, 0.0045},	--第一名
	{0, 0, 0, 0, 0.2, 0.172, 0.2, 0.1, 0.2, 0.1, 0.025, 0.003},	--
	{0, 0, 0, 0.061, 0.2, 0.137, 0.2, 0.1, 0.2, 0.08, 0.02, 0.002},	--
	{0.04, 0.04, 0.04, 0.061, 0.17, 0.137, 0.2, 0.05, 0.18, 0.072, 0.01, 0},	--
	{0.05, 0.05, 0.06, 0.068, 0.17, 0.137, 0.2, 0.05, 0.15, 0.06, 0.005, 0},	--
	{0.059, 0.06, 0.1, 0.1, 0.12, 0.15, 0.15, 0.05, 0.15, 0.06, 0.001, 0},		--
	{0.15, 0.12, 0.14, 0.1, 0.1, 0.1, 0.1, 0.01, 0.12, 0.06, 0, 0},	--
	{0.18, 0.17, 0.14, 0.1, 0.1, 0.05, 0.1, 0.01, 0.1, 0.05, 0, 0},	--
	{0.17, 0.15, 0.1, 0.2, 0.1, 0.05, 0.1, 0.01, 0.1, 0.02, 0, 0},	--
	{0.15, 0.13, 0.16, 0.25, 0.15, 0.05, 0.1, 0.01, 0, 0, 0, 0}	--第十名
};

--物品种类
tab_goods = {
	{122, 0, "Phúc Duyên (tiểu) "},
	{71, 0, "Tiên Thảo Lộ "},
	{"PK hoàn"},
	{123, 0, "Phúc Duyên (trung) "},
	{147, 4, "Huyền Tinh cấp 4"},
	{124, 0, "Phúc Duyên (đại) "},
	{147, 5, "Huyền Tinh cấp 5"},
	{"Thủy tinh"},
	{"Mật đồ nhiệm vụ "},
	{147, 6, "Huyền Tinh cấp 6"},
	{147, 7, "Huyền Tinh cấp 7"},
	{147, 8, "Huyền Tinh cấp 8"},
}


function collg_about()
	Say("Một đợt hoạt động diễn ra trong <color=red>15<color> phút. Trong đó có <color=red>5<color> phút chuẩn bị. Sau khi báo danh tham gia, người chơi sẽ được đưa đến khu vực chuẩn bị. Khi hoạt động bắt đầu thì trong khu vực sẽ xuất hiện 'Túi hàng hóa', người chơi chỉ cần nhặt các 'Túi hàng hóa' này; nhưng cần phải cẩn thận những con 'sâu nổ' ngẫu nhiên xuất hiện bám vào thân người và phát nổ.", 1, "Trang kế /collg_about_next");
end;

function collg_about_next()
	Say("Nếu như người chơi bị sâu phát nổ thì những 'Túi hàng hóa' sẽ bị rơi ra ở gần đó, đồng thời bị choáng trong 30 giây. Trong thời gian bị choáng sẽ không bị 'sâu nổ' tấn công. Khi bị sâu nổ bám vào thì sẽ có thêm kỹ năng 'ném chuyền', có thể dùng kỹ năng này để ném sâu vào người chơi khác. Sau khi hoạt động kết thúc, '<color=yellow>Tổng quản Hoạt động phường<color>' sẽ căn cứ vào bảng xếp hạng số lượng 'Túi hàng hóa' để phát thưởng.", 0);
end;

function collg_aword()
	if (GetTaskTemp(193) == 1) then
		return
	end;
	SetTaskTemp(193, 1);
	
	local nCount = GetTask(COLLG_COUNT_ONETIME);
	local nRank = GetTask(COLLG_TK_RANK);
	SetTask(COLLG_COUNT_ONETIME, 0);
	SetTask(COLLG_TK_RANK, 0);
	if (nCount == 0 or nRank == 0) then
		Say("Tổng quản Hoạt động phường: Ngươi muốn nhận thưởng ư, hãy mau đi tìm túi hàng hóa đã, nếu không có thì tìm ta cũng là phí thời gian mà thôi.", 1, "Theo cú phất tay bay ra/oncancel");
		SetTaskTemp(193, 0);
		return
	end;
	
	Say("Tổng quản Hoạt động phường: Làm rất tốt, ngươi tìm được <color=yellow>"..nCount.."<color> túi hàng hóa, xếp hạng thứ <color=yellow>"..nRank.."<color>, đây là phần thưởng dành cho ngươi, xin hãy nhận lấy.", 1, "Nhận lấy lễ vật./oncancel");
	collg_giveaward(nRank);
	SetTaskTemp(193, 0);
end;


function collg_giveaward(nRank)
	AddOwnExp(tabExp[nRank]);
	collg_goodsaward(nRank);
end;

function collg_festival_addpkwan()--加PK丸
    local itemidx = random(1, 10);
    AddItem(6, 0, itemidx, 1, 0, 0, 0);
    tab_pkwan_name = {"Trường Mệnh hoàn", "Gia Bào hoàn", "Đại Lực hoàn", "Cao Thiểm hoàn", "Cao Trung hoàn", "Phi Tốc hoàn", "Băng Phòng hoàn", "Lôi Phòng hoàn", "Hỏa Phòng hoàn", "Độc Phòng hoàn"};
    Msg2Player("Bạn nhận được một"..tab_pkwan_name[itemidx]);
end;

function collg_goodsaward(nRank)
	local nGoodsType = collg_getgoodtype(nRank);
	
	if (nGoodsType == 3) then	--加一个PK丸
		collg_festival_addpkwan();
		return
	end;
	
	if (nGoodsType == 8) then	--随机一个水晶
		collg_givecrystal();
		return
	end;
	
	if (nGoodsType == 9) then	--加一个任务卷轴
		collg_giveTaskBook();
		return
	end;
	AddItem(6, 1, tab_goods[nGoodsType][1], tab_goods[nGoodsType][2], 0, 0, 0);
	local strsay = "Bạn nhận được một"..tab_goods[nGoodsType][3];
	Msg2Player(strsay);
end;

function collg_givecrystal()
	local nIdx = random(1, 3);
	local tab_Crystal = {{238, "Lam Thủy Tinh"}, {239, "Tử Thủy Tinh"}, {240, "Lục Thủy Tinh"}};
	AddItem(4, tab_Crystal[nIdx][1], 0, 0, 0, 0, 0);
	Msg2Player("Bạn nhận được <color=yellow>"..tab_Crystal[nIdx][2].."<color>.");
end;

function collg_getgoodtype(nRank)
	local nSeed = random(100);
	local nRate = {}
	local i;
	local nBase = 0;
	for i = 1, getn(collg_tabRate[nRank]) do
		nBase = nBase + collg_tabRate[nRank][i] * 100;
		if (nBase >= nSeed) then
			return i;
		end;
	end;
end;

-- 生成一个任务卷轴
function collg_giveTaskBook()
	local nRandomTaskID, nRandomItemIndex = 0, 0;
	-- 选择一个第二层的随机任务
	nRandomTaskID = TaskNo(selectNextTask());
	-- 生成一个任务卷轴
	nRandomItemIndex = AddItem(6, 2, 2, 0, 1, 0, 0);
	SetItemMagicLevel(nRandomItemIndex, 1, nRandomTaskID);
	-- 同步物品魔法属性
	SyncItem(nRandomItemIndex);	
	Msg2Player("Bạn nhận được một <color=green>quyển nhiệm vụ<color>!");
	WriteTaskLog("Nhận được 1 mật tịch nhiệm vụ, mã số là:"..nRandomTaskID);
	return nRandomTaskID;
end;


-- 任务系统的写入 LOG 过程
function WriteTaskLog(strMain)
	-- 如果是空值则不写入
	if strMain==nil then return end;
	WriteLog("[Hoạt động thu thập vật phẩm bang hội năm 2006]"..GetLocalDate(" [%y năm %m tháng %d ngày  %H giờ %M phút]").." [mật mã:"..GetAccount().."] [nhân vật:"..GetName().."]:"..strMain);
end;

function oncancel()	--取消

end;

end; --// end of __COLLG_AWARD_H__