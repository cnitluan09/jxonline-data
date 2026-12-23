--以福缘出售物品的NPC
--2004.8.5

Include( "\\script\\global\\fuyuan.lua" )
Include("\\script\\event\\mid_autumn06\\head.lua")
Include("\\script\\skill\\lvlup150_l21_limit.lua")
-- [stripped post-SHXT] Include("\\script\\vng_feature\\thuongnhanthanbi\\moruongfour\\openchestfour.lua")

function main()
	local tab_Content = {
		"Giao dịch/OnBuy", 
		"Không giao dịch/OnCancel", 
		--"Hợp thành mở sách kĩ năng cấp 150/#tbLvUp150L21Limit:Compose()",
		"Xin hãy đưa ta đến ngọn núi Trường Bạch/GotoHuanZhuan",
		"Liên quan đến phúc duyên/OnAbout"
	};
	if (au06_is_inperiod() == 1) then
		--tinsert(tab_Content, " Hoạt động Trung Thu/au06_lpaw_entrance");
	end;
	--tinsert(tab_Content, "Mở rương 4/#tbChectfour:main()");
	Say ( "Khách quan muốn mua gì? Bổn tiệm không thiếu món gì!", getn(tab_Content), tab_Content);
end

function OnBuy()
	Sale( 93, 2 );
end

function OnAbout()
	Talk( 3, "", "Số điểm phúc duyên: Thông qua tích lũy thời gian Online sẽ đổi lấy một số điểm ảo, có thể dùng để đổi các loại vật phẩm đặc biệt  ở Thần bí Thương Nhân Liễu ất(Tương Dương) .", "Đổi phúc duyên: Sau khi online > 2 giờ, đến Võ Lâm Truyền Nhân ở các Đại thành thị để đổi. Nếu 1 ngày đổi phúc duyên thành công 2 lần, sẽ nhận được phần thưởng. Nếu Online < 4 giờ, mỗi giờ đổi được 1 điểm. Sau đó, mỗi 2 giờ đổi được 1 điểm. Thành viên trong đội có thể nhận điểm giúp cho cả đội.", "Điều kiện hạn chế: Đang ở đại lao và Đào Hoa Đảo sẽ không được tính tích lũy thời gian online" );
end

function au06_lpaw_entrance()
	if (au06_IsPayed_player() == 0) then
		Say("Chỉ có người chơi nạp thẻ mới có thể tham gia hoạt động Trung thu", 0);
		return
	end;
	Say("Nếu ngươi có <color=yellow> 10 Thương Cổ lệnh bài<color> ta sẽ đổi cho 1  <color=yellow>Phụng Nguyệt Quả Dung<color> tăng điểm kỹ năng hoặc 1 <color=yellow>Cống Nguyệt Phù Dung<color> tăng điểm tiềm năng.", 3, "Đổi 10 Thương Cổ lệnh bài lấy Phụng Nguyệt Quả Dung/#shangjialingpai(1)", "Đổi 10 Thương Cổ lệnh bài lấy Cống Nguyệt Phù Dung/#shangjialingpai(2)", "Nhân tiện ghé qua thôi/oncancel");
end;

function shangjialingpai(nIndex)
	if (CalcEquiproomItemCount(6, 1, 1252, -1) < 10) then
		Say("Ngươi chưa đủ 10 Thương Cổ lệnh bài", 0);
		return
	end;
	
	--扣除物品
	if (ConsumeEquiproomItem(10, 6, 1, 1252, -1) ~= 1) then
		return
	end
	
	--给予奖励
	local str = "<color=yellow>Phụng Nguyệt Quả Dung<color>";
	if (nIndex == 1) then -- 增加一个技能点
		AddItem(6, 1, 127, 1, 0, 0, 0);
	else -- 增加5个潜能点
		AddItem(6, 1, 128, 1, 0, 0, 0);
		str = "<color=yellow>Cống Nguyệt Phù Dung<color>";
	end;
	
	--给予提示
	Say("Hay quá! Xin nhận chút quà mọn đáp lễ!", 0);
	Msg2Player(" Bạn nhận được "..str);
end;

function OnCancel()
end
function GotoHuanZhuan()
	NewWorld(934, 49632 / 32, 105696 /32)
end
