Include("\\script\\lib\\award.lua")
--award_give
function main(nItemIdx)
	local nDate = tonumber(GetLocalDate("%y%m%d"));
	if (nDate >= 70331) then
		Msg2Player("Bảo rương đã rỉ sét, không còn sử dụng được nữa.");
		return 0;
	end;
	
	local tb_goldenbox = {
						{1,	{6,1,124,1,0,0,0},	1,	23860,	"Phúc Duyên Lộ (Đại) ", 0},
						{1,	{6,1,71,1,0,0},	1,	17010,	"Tiên Thảo Lộ ", 0},
						{1,	{6,1,26,1,0,0,0},	1,	100,	"Võ Lâm Mật Tịch", 0},
						{1,	{6,1,22,1,0,0,0},	1,	100,	"Tẩy Tủy Kinh", 0},
						{1,	{6,1,147,1,0,0},	1,	38590,	"Huyền Tinh Khoáng Thạch cấp 1", 0},
						{1,	{6,1,147,2,0,0},	1,	12280,	"Huyền Tinh Khoáng Thạch cấp 2", 0},
						{1,	{6,1,147,3,0,0},	1,	2150,	"Huyền Tinh Khoáng Thạch cấp 3 ", 0},
						{1,	{4,353,1,1,0,0},	1,	2830,	"Tinh Hồng Bảo Thạch", 0},
						{1,	{4,238,1,1,0,0},	1,	2830,	"Lam Thủy Tinh", 0},
						{2,	{0,159},	1,	50,	"Định Quốc Thanh Sa Trường Sam", 1},
						{2,	{0,160},	1,	50,	"Định Quốc Ô Sa Phát Quán", 1},
						{2,	{0,161},	1,	50,	"Định Quốc Xích Quyên Nhuyễn Ngoa", 1},
						{2,	{0,162},	1,	50,	"Định Quốc Tử Đằng Hộ uyển", 1},
						{2,	{0,163},	1,	50,	"Định Quốc Ngân Tàm Yêu đái", 1},
		};
	local sum = 0;
	local nrand = random(100000);
	local strInfo=format("%s\t%s\tName:%s\tAccount:%s\t", 
								"[Hoạt động thu thập mảnh mật đồ thần bí]", 
								GetLocalDate("%Y-%m-%d %H:%M"),
								GetName(), GetAccount());	
	for i = 1, getn(tb_goldenbox) do
		sum = sum + tb_goldenbox[i][4]
		if (sum >= nrand) then
			award_give(tb_goldenbox[i]);
			Msg2Player(format("Chúc mừng bạn đã nhận được - %s",tb_goldenbox[i][5]));
			WriteLog(strInfo..format("Mở Rương bạc nhận được %s", tb_goldenbox[i][5]));
			if (tb_goldenbox[i][6] == 1) then
				AddGlobalNews(format("%s đã tham gia hoạt động thu thập mật đồ thần bí và nhận được 1 bộ trang bị Hoàng Kim!", GetName()));
			end;
			return 0;
		end;
	end;
	return 1;
end;