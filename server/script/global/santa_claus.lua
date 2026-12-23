-- 南蛮老人.lua (圣诞活动)
Include([[\script\missions\chrismas\ch_head.lua]]);
Include([[\script\missions\chrismas\xmas_day.lua]]);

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
500000
};

tabRate = {
	{0, 0.69, 0.27, 0.04},
	{0, 0.83, 0.14, 0.03},
	{0, 0.86, 0.13, 0.01},
	{0, 0.85, 0.15, 0},
	{0, 0.9, 0.1, 0},
	{0, 0.95, 0.05, 0},
	{0.27, 0.68, 0.05, 0},
	{0.37, 0.59, 0.04, 0},
	{0.61, 0.36, 0.03, 0},
	{0.72, 0.26, 0.02, 0}
};

function main()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if (nDate < 20061222) then
		Describe(DescLink_LiGuan.."Chúc giáng sinh vui vẻ!", 1, "Kết thúc đối thoại/oncancel");
	else
		Describe(DescLink_LiGuan.."Ha ha, chúc giáng sinh vui vẻ! Có muốn biết giáng sinh năm nay có hoạt động gì không?", 5, 
			"Nghe nói ông bị mất bao hành lý/want_xmasevent",
			"Ta muốn tạo người tuyết./want_snowman",
			"Ta muốn đem người tuyết đổi quà./want_gift",
			"Ta muốn tìm hiểu nội dung hoạt động/xmas_about",
			"Ta hiện tại rất bận, khi khác sẽ quay lại./oncancel");
	end;
end;

function want_xmasevent()
	if (isXmasTime() ~= 1) then
		Describe(DescLink_LiGuan.."Cảm ơn ngươi, ta đã tìm lại được bao hành lý.",1, "Kết thúc đối thoại/oncancel");
		return 0;
	end;
	Describe(DescLink_LiGuan.."Ta vừa bị mất bao hành lý, bên trong có rất nhiều quà giáng sinh của mọi người. Ngươi có thể giúp ta tìm lại không?", 4,
	"Đương nhiên là được rồi./onok",
	"Ta đã tìm ra bọn chúng rồi./award",
	"Giới thiệu hoạt động giáng sinh./detail",
	"Ta hiện tại rất bận, khi khác sẽ quay lại./oncancel")
end;


function onok()
	if (50 > GetLevel()) then
		strTalk = DescLink_LiGuan.."Bạn chưa đạt đến cấp 50, không thể tham gia hoạt động Giáng Sinh.";
		Describe(strTalk, 1, "Kết thúc đối thoại/oncancel");
		return
	end;
	Describe(DescLink_LiGuan.."Cảm ơn ngươi nhiều, ta sẽ đưa ngươi đến nơi ta làm rơi bao quà.", 2, "Được rồi./wantjoin", "Hiện thời ta bận quá, không có thời gian đâu./oncancel");
end;

function award()
	local nCount = GetTask(TK_COUNT_ONETIME);
	local nRank = GetTask(TK_RANK);
	SetTask(TK_COUNT_ONETIME, 0);
	SetTask(TK_RANK, 0);
	if (nCount == 0 or nRank == 0) then
		Describe(DescLink_LiGuan.."Hình như ngươi vẫn chưa tìm được các món quà của ta.", 1, "Kết thúc đối thoại/oncancel");
		return
	end;
	local strSay = format("Ôi, đây chính là quà mà ta làm mất đấy mà! Để ta xem, ngươi tìm được tổng cộng %d bao <color=yellow>quà giáng sinh<color>, xếp hạng thứ %d trong nhóm người đi tìm. Đây là quà của ngươi, hãy nhận lấy.", nCount, nRank);
	Describe(DescLink_LiGuan..strSay, 1, "Nhận lấy lễ vật./oncancel");
	giveaward(nRank);
end;

function detail()
	Describe(DescLink_LiGuan.."Hoạt động tìm quà giáng sinh thất lạc mỗi đợt chia thành <color=yellow>15<color> phút, trong đó có <color=yellow>5<color> phút để báo danh và chuẩn bị. Khi báo danh xong, người chơi sẽ được đưa đến một bản đồ chung để chuẩn bị. Khi chính thức bắt đầu đợt tìm kiếm quà, người chơi sẽ được đưa ngẫu nhiên đến khu vực hoạt động để tham gia tìm kiếm quà bị thất lạc. Khi phát hiện quà, nhấp chuột trái vào <color=yellow>quà giáng sinh<color> để nhặt chúng. Trong lúc đi tìm, người chơi sẽ phải sử dụng các đạo cụ để ngăn cản và thoát khỏi sự cản trở của người chơi khác. Nhặt càng nhiều quà, phần thưởng nhận được sẽ càng lớn.", 1, "Có thần kỳ như vậy không? Để ta thử xem./oncancel");
end;

function giveaward(nRank)
	expaward(nRank);
	goodsaward(nRank);
end;

function expaward(nRank)
	AddOwnExp(tabExp[nRank]);
end;

function goodsaward(nRank)
	local nGoodsType = getgoodtype(nRank);
	if (nGoodsType == 1) then
		AddItem(6, 1, 1008, 1, 0, 0, 0);
		local strsay = "Bạn nhận được một hạt Hoàng Kim"
		Msg2Player(strsay);
	elseif (nGoodsType == 2) then
		AddItem(6, 1, 1007, 1, 0, 0, 0);
		local strsay = "Bạn nhận được một hạt Thủy Tinh"
		Msg2Player(strsay);
	elseif (nGoodsType == 3) then
		AddItem(6, 1, 1006, 1, 0, 0, 0);
		local strsay = "Bạn nhận được một hạt Hoa hồng"
		Msg2Player(strsay);
	elseif (nGoodsType == 4) then
		AddItem(6, 1, 1005, 1, 0, 0, 0);
		local strsay = "Bạn nhận được một hạt May mắn"
		Msg2Player(strsay);
	end;
end;

function getgoodtype(nRank)
	local nSeed = random(100);
	local nRate = {}
	local i;
	for i = 1, 4 do
		nRate[i] = tabRate[nRank][i] * 100;
	end;
	local nBase = 0;
	for i = 1, 4 do
		nBase = nBase + nRate[i];
		if (nBase >= nSeed) then
			return (5 - i);
		end;
	end;
end;

function onsale()

end;

function wantjoin()
	local w, x, y;
	w, x, y = GetWorldPos();
	SetTask(TK_LEAVERMAPID, w);	--存储玩家离开的坐标
	SetTask(TK_LEAVERPOSX, x);
	SetTask(TK_LEAVERPOSY, y);
	joingame() --加入到游戏中
end;

function xmas_about()
	Describe(DescLink_LiGuan.."Trong thời gian hoạt động, người chơi sẽ phải đánh quái vật để thu thập hộp quà, bên trong sẽ có <color=yellow>bông tuyết, cà rốt, cành thông, nón, cây thông, khăn choàng<color>, là các nguyên liệu dùng để tạo ra <color=yellow>người tuyết đặc biệt<color>. Nếu chế tạo thất bại, sẽ cho ra  <color=yellow>người tuyết thường<color>. Sau đó, có thể dùng người tuyết để đổi quà tại đây.", 1, "Ta biết rồi/main");
end;

function oncancel()	--取消

end;