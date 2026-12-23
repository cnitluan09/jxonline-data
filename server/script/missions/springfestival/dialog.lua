if (not _H_DIALOG_FESTIVAL2006_H_) then
	_H_DIALOG_FESTIVAL2006_H_ = 1;
Include([[\script\missions\springfestival\head.lua]]);
Include([[\script\missions\springfestival\award.lua]]);
Include([[\script\missions\springfestival\signin.lua]]);

--	对换函数主入口
function sf06_mainentrance()
	local tab_Content = {
	"Không thành vấn đề!/signin_temp",
	"Ta đã đuổi 'Ông Ba Mươi' đi rồi!/sf07_getaward",
	"Liên quan đến hoạt động đuổi 'Ông Ba Mươi'/sf07_detail",
	"Dạo này ta bận quá, tìm người khác đi!/no"
	}
	Describe("Cứ mỗi độ xuân về là <color=yellow>Ông Ba Mươi<color> đều đến gây hại dân làng. Để giúp dân làng giải quyết tai họa này, Võ Lâm Minh Chủ đã tập họp các vị võ lâm nhân sỹ giúp dân làng đuổi <color=yellow>Ông Ba Mươi<color>, giúp họ có một năm mới yên bình. Để đáp tạ nghĩa cử cao quý của Minh chủ, quan phủ đã dán cáo thị treo thưởng cho nhiệm vụ đuổi <color=yellow>Ông Ba Mươi<color>. ở nhiệm vụ này, người chơi sẽ phải sử dụng đạo cụ Pháo hoa Tết để đánh đuổi Ông ba mươi, Ông ba mươi cũng có thể sử dụng đạo cụ để tấn công lại người chơi. Các nhân sỹ có thể đến đây để báo danh nhiệm vụ <color=yellow>Đuổi ông ba mươi<color>. Ngươi có muốn tham gia không?", getn(tab_Content), tab_Content);
end;

function signin_temp()
	Say("Đuổi ông ba mươi cứu giúp dân làng là một nghĩa cử cao quý, lại vừa thể hiện tinh thần yêu quý động vật.", 2, "Ha ha, mau đưa ta đến nơi có 'Ông Ba Mươi'./signin", "Đợi một lát! Ta phải chuẩn bị./no");
end;

--	介绍函数
function sf07_detail()
	Describe("Mỗi đợt hoạt động 'Đuổi ông ba mươi' sẽ diễn ra trong vòng <color=yellow>15 phút<color>, trong đó có <color=yellow>5 phút<color> để chuẩn bị. Sau khi báo danh, bạn sẽ được đưa đến khu vực chuẩn bị, khi hoạt động bắt đầu thì bạn sẽ được đưa đến khu vực hoạt động. <color=yellow>15 giây<color> sau khi hoạt động bắt đầu, trong số những người tham gia sẽ có 1 đến 2 người chơi hóa thân thành 'Ông ba mươi'. Người chơi biến thành 'Ông ba mươi' sẽ phải bắt <color=yellow>Heo rừng<color> xuất hiện trong khu vực. Những người chơi còn lại sẽ phải dùng <color=yellow>pháo viên<color> để 'đuổi' Ông ba mươi, ngăn không cho 'Ông ba mươi' bắt heo rừng. Sau khi hoạt động kết thúc, <color=yellow>Nha môn sai dịch<color> sẽ căn cứ vào số lần dùng <color=yellow>pháo<color> ném trúng 'Ông ba mươi' của người chơi để tặng thưởng.", 1, "Ta biết rồi./sf06_mainentrance");
end;

--	给予奖励主函数
function sf07_getaward()
	local nCount = GetTask(TK_CO_COUNT_ONETIME);
	local nRank = GetTask(TK_CO_RANK);
	
	if (nCount == 0 or nRank == 0) then
		Say("Hình như ngươi chưa đi 'đuổi Ông ba mươi'. Muốn nhận thưởng hãy mau chóng góp sức."..CO_ANIMALNAME.."Chạy đi.", 0);
		return
	end;
	
	if (CalcFreeItemCellCount() < 2) then
		Say("Không đủ chỗ chứa, hãy mau sắp xếp lại hành trang.", 0);
		return
	end;
	SetTask(TK_CO_COUNT_ONETIME, 0);
	SetTask(TK_CO_RANK, 0);
	nRank1 = festival_award_rank(nRank);
    festival_expaward(nRank1);
	festival_goodsaward(nRank1);
	if (GetTask(TK_CO_GROUPID) > CO_SMALLMAPCOUNT) then
		Say("Haha, làm tốt lắm! Vừa rồi ngươi đã tìm thấy <color=yellow>"..nCount.."cái<color>"..CO_MOUSENAME..", xếp hạng thứ <color=yellow>"..nRank.."<color>,đây là phần thưởng của ngươi, hãy nhận lấy!", 0)
	else
		Say("Ha ha, làm tốt lắm! Ngươi đánh trúng tổng cộng <color=yellow>"..nCount.." lần<color>"..CO_ANIMALNAME..", xếp hạng thứ <color=yellow>"..nRank.."<color>,đây là phần thưởng của ngươi, hãy nhận lấy!", 0)
	end;
end;

end;	--	end of _H_DIALOG_FESTIVAL2006_H_