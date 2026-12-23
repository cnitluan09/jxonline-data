Include([[\script\event\springfestival07\item\libcracker.lua]]);

function main_entrance()
	if (sf07_isactive() == 0) then
		Say("Trong thời gian hoạt động (02/02/2007 đến 06/03/2007), ta sẽ giúp mọi người làm pháo.", 0);
		return 1;
	end;
	if (sf07_isrightuser() ~= 1) then
		Say("<color=yellow>Chỉ có người chơi nạp thẻ trên cấp 50<color> mới có thể tham gia hoạt động Tết Nguyên Đán", 0);
		return
	end;
	Say("Ta sẽ giúp mọi người làm pháo để đón năm mới rộn rã. Quý khách muốn làm loại pháo nào?", 7,
	"Ta muốn làm Pháo trung/#confirm_make(1)",
	"Ta muốn làm Pháo đại/#confirm_make(3)",
	"Ta muốn làm phong pháo tiểu/#confirm_make(2)",
	"Ta muốn làm phong pháo trung/#confirm_make(4)",
	"Ta muốn làm phong pháo đại/#confirm_make(5)",
	"Ta muốn tìm hiểu hoạt động Đốt pháo giao thừa/detail",
	"Ta sẽ quay lại sau!/no"
	);
end;

function detail()
	Describe("Trong thời gian hoạt động, người chơi luyện công có thể ngẫu nhiên nhận được Bao lì xì, bên trong chứa các loại pháo. Ta có thể giúp mọi người làm bất cứ loại pháo nào. Nhưng cũng có lúc thất bại! Hi! Hi! Nếu thành công sẽ thành Phong pháo đặc biệt. Nếu thất bại sẽ mất đi Phong pháo thường. Chủng loại pháo khác nhau hiệu quả cũng khác nhau.", 1, "Ta biết rồi! (Lên trang trước)/main_entrance");
end;

tab_Content = {
	{"Pháo trung", "3 viên pháo tiểu", 50, {1352, "Pháo trung"}, {1, 1351, "Pháo tiểu"}, "Nếu làm thất bại, quý khách sẽ mất đi 1 viên pháo tiểu"},
	{"Phong pháo tiểu", "10 viên pháo tiểu, 2 viên pháo trung và 1000 lượng.", 20, {1354, "phong pháo tiểu đặc biệt"}, {0, 1357, "phong pháo tiểu thường"}, "Nếu làm thất bại, quý khách sẽ nhận được 1 Phong pháo tiểu thường. Nếu thành công, sẽ nhận được 1 Phong pháo tiểu đặc biệt"},
	{"Pháo đại", "3 viên pháo trung", 50, {1353, "Pháo đại"}, {1, 1352, "Pháo trung"}, "Nếu làm thất bại, quý khách sẽ mất đi 1 viên pháo trung"},
	{"Phong pháo trung", "10 viên pháo trung, 2 viên pháo đại và 3000 lượng.", 20, {1355, "Phong pháo trung đặc biệt"}, {0, 1358, "Phong pháo trung thường"}, "Nếu làm thất bại, quý khách sẽ nhận được Phong pháo trung thường. Nếu thành công, sẽ nhận được Phong pháo trung đặc biệt"},
	{"Phong pháo đại", "100 viên pháo đại và 5000 lượng.", 15, {1356, "Phong pháo đại đặc biệt"}, {0, 1359, "Phong pháo đại thường"}, "Nếu làm thất bại, quý khách sẽ nhận được Phong pháo đại thường. Nếu thành công, sẽ nhận được Phong pháo đại đặc biệt"},
};
function confirm_make(nIndex)
	Say("Muốn chế tạo 1 <color=yellow>"..tab_Content[nIndex][1].."<color> cần có <color=yellow>"..tab_Content[nIndex][2].."<color>. Nhưng chưa chắc thành công đâu nhé! "..tab_Content[nIndex][6].."Làm chứ?", 2, "Ta muốn làm /#make_crackers("..nIndex..")", "Ta chưa sẵn sàng!/no");
end;

tab_material = {
{1351, "Pháo tiểu"},
{1352, "Pháo trung"},
{1353, "Pháo đại"},
{-1, " lượng"},
};
tab_Count = {
{3, 0, 0, 0},
{10, 2, 0, 1000},
{0, 3, 0, 0},
{0, 10, 2, 3000},
{0, 0, 100, 5000},
}
function make_crackers(nIndex)
	if (CalcFreeItemCellCount() < 2) then
		Say("Xin hãy sắp xếp lại hành trang trước đã!", 0);
		return 1;
	end;
	
	local nSucc = 1;
	for i = 1, 3 do
		if (CalcEquiproomItemCount(6,1,tab_material[i][1],-1) < tab_Count[nIndex][i]) then
			nSucc = 0;
			break;
		end;
	end;
	
	if (GetCash() < tab_Count[nIndex][4]) then
		nSucc = 0;
	end;
	
	if (nSucc == 0) then
		Say("Khách quan chưa đủ vật liệu! Xin quay lại sau nhé!", 1, "ồ! Ta đi chuẩn bị thêm!/no");
		return
	end;
	
	Pay(tab_Count[nIndex][4]);
	
	local nSeed = random(1, 100);
	local str;
	if (nSeed <= tab_Content[nIndex][3]) then	-- 成功了
		delmaterial(nIndex);
		AddItem(6, 1, tab_Content[nIndex][4][1], 1,0,0,0);
		str = "Thành công rồi! Đây là <color=yellow>"..tab_Content[nIndex][4][2].."<color>.";
		Say(str.." Xin nhận lấy!", 0);
		Msg2Player(str);
	else
		if (tab_Content[nIndex][5][1] == 1) then
			ConsumeEquiproomItem(1, 6, 1, tab_Content[nIndex][5][2], -1);
			str = "Không may rồi! Quý khách đã mất 1 <color=yellow>"..tab_Content[nIndex][5][3].."<color>.";
			Say(str, 0);
			Msg2Player(str);
		else
			delmaterial(nIndex);
			AddItem(6, 1, tab_Content[nIndex][5][2], 1,0,0,0);
			str = "Không may rồi! Lần này chỉ nhận được 1 <color=yellow>"..tab_Content[nIndex][5][3].."<color>."
			Say(str.." Xin nhận lấy!", 0);
			Msg2Player(str);
		end;
	end;
end;


function delmaterial(nIndex)
	for i = 1, 3 do
		ConsumeEquiproomItem(tab_Count[nIndex][i],6,1,tab_material[i][1],-1);
	end;
end;
