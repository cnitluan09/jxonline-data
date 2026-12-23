--by 廖志山 [2006-09-12]
--2006中秋活动:用10个五彩灯笼到礼官处领奖
--Illustration: 灯笼 -- lightcage au06- -- midautumn2006

if (not __H_ITEM_LIGUAN__) then
	__H_ITEM_LIGUAN__ = 1;

Include([[\script\event\mid_autumn06\head.lua]]);

tab_lg_award = {
	{	"Võ Lâm Mật Tịch",	125,	6,	1,	26, 1},
	{	"Tẩy Tủy Kinh",	125,	6,	1,	22, 1},
	{	"ngựa cấp 80",	250,	0,	10,	2,	4},
	{	"sách kỹ năng môn phái",	400,	-1},
	{	"Tiên Thảo Lộ và Phúc Duyên Lộ",	4550,	-1},
	{	"bánh trung thu Bát Trân Phúc Nguyệt",	4550,	6,	1,	126, 1},
};

tab_sbook_list =
{	-- 格式：{技能ID, 技能书名称}
	{27, "'Tụ Tiễn thuật. Bạo Vũ Lê Hoa' "},
	{28, "'Hãm Tĩnh thuật. Loạn Hoàn Kích' "},
	{33, "Thái Cực Quyền Phổ- Quyển 3 "},
	{34, "'Thái Cực Kiếm Phổ. Quyển 2' "},
	{35, "'Vân Long Kích. Mâu pháp' "},
	{36, "'Lưu Tinh. Đao pháp' "},
	{37, "'Thiên Vương Chùy Pháp. Quyển 1' "},
	{38, "Thiên Vương Thương pháp- Quyển 2 "},
	{39, "Thiên Vương Đao pháp - Quyển 3 "},
	{40, "'Thúy Yên Đao pháp' "},
	{41, "'Thúy Yên Song đao' "},
	{42, "'Diệt Kiếm Mật Tịch' "},
	{43, "'Nga Mi Phật Quang Chưởng Mật Tịch' "},
	{45, "'Phi Đao thuật. Nhiếp Hồn Nguyệt ảnh' "},
	{46, "'Phi Tiêu thuật. Cửu Cung Phi Tinh' "},
	{47, "'Ngũ Độc Chưởng Pháp. Quyển 1' "},
	{48, "'Ngũ Độc Đao pháp. Quyển 2' "},
	{49, "'Ngũ Độc Nhiếp Tâm thuật. Quyển 3' "},
	{50, "'Ngự Phong thuật' "},
	{51, "'Ngự Lôi thuật' "},
	{52, "'Ngự Tâm thuật' "},
	{53, "Nhiếp Hồn - Trước Chú "},
	{54, "'Cái Bang Chưởng Pháp' "},
	{55, "Cái Bang Côn Pháp "},
	{56, "'Thiếu Lâm Quyền Pháp. Quyển 1' "},
	{57, "'Thiếu Lâm Côn pháp. Quyển 2' "},
	{58, "'Thiếu Lâm Đao pháp. Quyển 3' "},
	{59, "'Phổ Độ Mật Tịch' "},
}

--礼官换奖品入口
function au06_lg_award()
	if (au06_is_inperiod() == 0) then --
		Say("Hoạt động đã kết thúc.", 0);
		return 1;
	end;
	
	if (au06_IsPayed_player() == 0) then
		Say("Chỉ có người chơi nạp thẻ mới có thể tham gia hoạt động Trung thu", 0);
		return
	end;
	
	local tab_Content = {
		"Được thôi! Ta đổi 10 Lồng đèn kéo quân đặc biệt lấy quà của ông!/au06_shangjialingpai",
		"Chỉ đến thăm ông chút thôi!/oncancel"
	};
	Say("Trung thu vui vẻ! Ngươi có muốn đổi 10 Lồng đèn kéo quân đặc biệt lấy quà của ta không?", getn(tab_Content), tab_Content);
end;

function au06_shangjialingpai()
	if (CalcEquiproomItemCount(6, 1, 1234, -1) < 10) then
		Say("Tìm đủ <color=yellow>10 Lồng đèn kéo quân đặc biệt<color> rồi hãy đến đây!", 0);
		return
	end;
	
	--扣除物品
	if (ConsumeEquiproomItem(10, 6, 1, 1234, -1) ~= 1) then
		return
	end
	
	--随即种子
	local nIndex = 6;
	local nSeed = random(1, 10000);
	local nSum = 0;
	for i = 1, getn(tab_lg_award) do
		nSum = nSum + tab_lg_award[i][2];
		if (nSeed <= nSum) then
			nIndex = i;
			break;
		end;
	end;
	
	local szName = tab_lg_award[nIndex][1];
	--给予奖励
	if (nIndex == 4) then -- 增加技能书
		local bIdx = random(1, getn(tab_sbook_list));
		AddItem(6, 1, tab_sbook_list[bIdx][1], 1, 0, 0, 0);
		szName = "quyển"..tab_sbook_list[bIdx][2];
	elseif (nIndex == 5) then -- 增加仙草和福缘
		AddItem(6, 1, 71, 1, 0, 0, 0);
		AddItem(6, 1, 124, 1, 0, 0, 0);
	elseif (nIndex == 3) then -- 增加仙草和福缘
		AddItem(0, 10, 2, 4, random(0, 4), 0, 0);
	else
		AddItem(tab_lg_award[nIndex][3], tab_lg_award[nIndex][4], tab_lg_award[nIndex][5], tab_lg_award[nIndex][6], 0, 0, 0);
	end;
	
	--给予提示
	Say("Có lồng đèn này Trung Thu càng thêm vui! Tặng ngươi! Chúc trung thu vui vẻ!", 0);
	Msg2Player("Bạn nhận được<color=yellow>"..szName.."<color>");
end

end; --//end of __H_ITEM_LIGUAN__