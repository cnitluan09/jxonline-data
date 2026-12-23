--by 廖志山 [2006-09-12]
--2006中秋活动之活动二：寻找云游图和仙舞图.
--Illustration: 仙女 -- fairy au06- -- midautumn2006

Include([[\script\event\mid_autumn06\head.lua]]);

--仙女活动入口函数
function au06_entrance_fairy()
	if (au06_IsPayed_player() == 0) then
		Say("Chỉ có người chơi nạp thẻ mới có thể tham gia hoạt động Trung thu", 0);
		return
	end;
	
	local tab_Content = {
		"Ta đã thu thập đủ các mảnh tranh./handup_picture",
		"Chỉ đến thăm ông chút thôi!/oncancel"
	};
	Describe("Liễu ất thương nhân đang muốn tìm hai bức danh họa Hằng Nga Tiên Tử. 2 bức tranh này đã bị phân thành nhiều mảnh tản lạc khắp nơi. Nghe nói Dã Tẩu đang có đủ các mảnh tranh đó. Nếu ngươi có được những mảnh này, ta sẽ giúp ngươi ghép lại.", getn(tab_Content), tab_Content);
end;

--给予界面
function handup_picture()
	--如果经验达到上限
	GiveItemUI("Giao tranh", "Cách ghép: xếp theo đúng vị trí, dùng ô đầu tiên bên trái làm chuẩn để ghép tranh.", "pic_award", "oncancel");
end;

tab_boxcheck = 
{{1207, 1208, 1209, 1210, 1211, 1212},
 {1213, 1214, 1215, 1216, 1217, 1218}
}
--判断是否给奖励
function pic_award(nCount)
	local bCorrectItem = 0
	local idxItem = 0

	if (nCount ~= 6) then
		Describe("Một bức tranh có sáu mảnh, ngươi đem đến chưa đủ.", 1, "Vậy ta xin cáo từ./oncancel");
		return
	end
	
	bFull = 1;
	idxItem = GetGiveItemUnit(1);
	local g, d, p = GetItemProp(idxItem);
	local nIndex = 0;
	if (p <= 1212 and p >= 1207 and d == 1 and g == 6) then
		nIndex = 1;
	elseif(p <= 1218 and p >= 1213 and d == 1 and g == 6) then
		nIndex = 2;
	end;
	if (0 == nIndex) then
		Describe("Những mảnh tranh của ngươi không đủ để ghép, hãy tìm đủ rồi quay về gặp ta.", 1, "Vậy ta xin cáo từ./oncancel");
		return
	end

	tab_items = {};
	for i = 1, nCount do
		idxItem = GetGiveItemUnit(i)
		g, d, p = GetItemProp(idxItem)
		if (d ~= 1 or g ~= 6) then
			bFull = 0;
			break
		end
		tab_items[i] = p;
	end
	
	tab_items = au06_sort(tab_items); -- 升序排序
	
	for i = 1, getn(tab_items) do
		if (tab_items[i] ~= tab_boxcheck[nIndex][i]) then
			bFull = 0;
			break;
		end;
	end;
	
	if (0 == bFull) then
		Describe("Những mảnh tranh của ngươi không đủ để ghép, hãy tìm đủ rồi quay về gặp ta.", 1, "Vậy ta xin cáo từ./oncancel");
		return
	end
	
	--删除画
	for i = 1, nCount do
		idxItem = GetGiveItemUnit(i);
		RemoveItemByIndex(idxItem);
	end
	
	--给奖励
	local str = "1 <color=yellow>Thương Cổ Lệnh Bài<color>";
	AddItem(6, 1, 1252, 1, 0, 0, 0);
	
	--给提示
	Describe("Thật không ngờ ngươi có thể tìm đủ bộ. Đây là <color=yellow>Thương Cổ Lệnh Bài<color>, mang đủ 10 tấm lệnh bài này đến gặp Liễu ất thương nhân ở Tương Dương để đổi lấy bánh trung thu thần kỳ", 1, "Nhận phần thưởng/oncancel")
	Msg2Player("Bạn đạt được"..str);
end;

function au06_sort(table)
	if (not table or type(table) ~= "table") then
		return {};
	end;
	
	local nCount = getn(table);
	for i = 2, nCount do	--采用一个冒泡排序
		for j = nCount, i, -1 do
			if (table[j] < table[j - 1]) then	--采用降升序排序
				temptab = table[j];
				table[j] = table[j - 1];
				table[j - 1] = temptab;
			end;
		end;
	end;
	
	return table;
end

