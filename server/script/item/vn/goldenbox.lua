Include("\\script\\lib\\award.lua")
--award_give
function main(nItemIdx)
	local nDate = tonumber(GetLocalDate("%y%m%d"));
	if (nDate >= 70331) then
		Msg2Player("Bảo rương đã rỉ sét, không còn sử dụng được nữa.");
		return 0;
	end;
	
	local tb_goldenbox = {
								{1,	{6,1,124,1,0,0,0},	1,	38340,	"Phúc Duyên Lộ (Đại) ", 0},
								{1,	{4,353,1,1,0,0},	1,	18320,	"Tinh Hồng Bảo Thạch", 0},
								{1,	{6,1,71,1,0,0},	1,	17200,	"Tiên Thảo Lộ ", 0},
								{1,	{4,238,1,1,0,0},	1,	15320,	"Lam Thủy Tinh", 0},
								{1,	{6,1,147,3,0,0},	1,	10320,	"Huyền Tinh Khoáng Thạch cấp 3 ", 0},
								{1,	{6,1,26,1,0,0,0},	1,	100,	"Võ Lâm Mật Tịch", 0},
								{1,	{6,1,22,1,0,0,0},	1,	100,	"Tẩy Tủy Kinh", 0},
								{1,	{6,1,147,4,0,0},	1,	100,	"Huyền Tinh Khoáng Thạch cấp 4", 0},
								{2,	{0,164},	1,	20,	"An Bang Băng Tinh Thạch Hạng Liên", 1},
								{2,	{0,165},	1,	20,	"An Bang Cúc Hoa Thạch Chỉ hoàn", 1},
								{2,	{0,166},	1,	20,	"An Bang Điền Hoàng Thạch Ngọc Bội", 1},
								{2,	{0,167},	1,	20,	"An Bang Kê Huyết Thạch Giới Chỉ ", 1},
								{1,	{6,1,147,5,0,0},	1,	20,	"Huyền Tinh Khoáng Thạch cấp 5", 0},
								{2,	{0,159},	1,	20,	"Định Quốc Thanh Sa Trường Sam", 1},
								{2,	{0,160},	1,	20,	"Định Quốc Ô Sa Phát Quán", 1},
								{2,	{0,161},	1,	20,	"Định Quốc Xích Quyên Nhuyễn Ngoa", 1},
								{2,	{0,162},	1,	20,	"Định Quốc Tử Đằng Hộ uyển", 1},
								{2,	{0,163},	1,	20,	"Định Quốc Ngân Tàm Yêu đái", 1},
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
			WriteLog(strInfo..format("Mở Rương vàng nhận được %s", tb_goldenbox[i][5]));
			if (tb_goldenbox[i][6] == 1) then
				AddGlobalNews(format("%s đã tham gia hoạt động thu thập mật đồ thần bí và nhận được 1 bộ trang bị Hoàng Kim!", GetName()));
			end;
			return 0;
		end;
	end;
	return 1;
end;