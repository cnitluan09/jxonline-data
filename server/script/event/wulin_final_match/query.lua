IncludeLib("LEAGUE")
function query()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "Tin tức thi đấu của mình/selfmatch", "Tin tức thi đấu của khu vực mình/owntong", "Tin tức thi đấu của khu vực khác/whichtong", "Nhân tiện ghé qua thôi/no");
end

function owntong()
	Say("Ngươi muốn xem tin tức hạng mục thi đấu nào?", 7, "Danh sách môn phái thi đấu/owntong_SINGLE", "Song đấu/owntong_DOUBLE", "Ngũ hành đấu/owntong_FIVE", "Thập phái đấu/owntong_TEN", "Thập lục đấu/owntong_SIXTEEN", "Trang trước/query", "Đóng/no");
end

function owntong_SINGLE()
	Say("Ngươi muốn xem tin tức đơn đấu của môn phái nào?", 12, "Thiếu Lâm/owntong_sl", "Thiên Vương/owntong_tw", "Đường Môn/owntong_tm", "Ngũ Độc/owntong_wu", "Nga Mi/owntong_em", "Thúy Yên/owntong_cy", "Cái Bang/owntong_gb", "Thiên Nhẫn/owntong_tr", "Võ Đang/owntong_wd", "Côn Lôn/owntong_kl", "Trang trước/owntong", "Đóng/no");
end

function owntong_sl()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 1_";
	Say("Ngươi muốn xem tin tức Thiếu Lâm đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(1,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(1,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(1,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(1,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(1,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_tw()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 2_";
	Say("Ngươi muốn xem tin tức Thiên Vương đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(2,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(2,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(2,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(2,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(2,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_tm()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 3_";
	Say("Ngươi muốn xem tin tức Đường Môn đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(3,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(3,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(3,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(3,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(3,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_wu()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 4_";
	Say("Ngươi muốn xem tin tức Ngũ Độc đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(4,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(4,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(4,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(4,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(4,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_em()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 5_";
	Say("Ngươi muốn xem tin tức Nga My đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(5,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(5,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(5,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(5,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(5,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_cy()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 6_";
	Say("Ngươi muốn xem tin tức Thúy Yên đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(6,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(6,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(6,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(6,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(6,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_gb()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 7_";
	Say("Ngươi muốn xem tin tức Cái Bang đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(7,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(7,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(7,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(7,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(7,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_tr()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 8_";
	Say("Ngươi muốn xem tin tức Thiên Nhẫn đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(8,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(8,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(8,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(8,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(8,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_wd()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 9_";
	Say("Ngươi muốn xem tin tức Võ Đang đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(9,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(9,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(9,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(9,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(9,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_kl()
	local owntongteamname = getowntongname().."Môn phái đơn đấu 10_";
	Say("Ngươi muốn xem tin tức Côn Lôn đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(10,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(10,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(10,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(10,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(10,'"..owntongteamname.."5')", "Trang trước/owntong_SINGLE", "Đóng/no");
end

function owntong_DOUBLE()
	local owntongteamname = getowntongname().."Song đấu";
	Say("Ngươi muốn xem tin tức Song Nhân đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(11,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(11,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(11,'"..owntongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(11,'"..owntongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(11,'"..owntongteamname.."5')", "Trang trước/owntong", "Đóng/no");
end

function owntong_FIVE()
	local owntongteamname = getowntongname().."Ngũ hành đấu";
	Say("Ngươi muốn xem tin tức Ngũ hành đấu của chiến đội nào?", 5, "Nhóm thứ 1".."/#tonginfo(12,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(12,'"..owntongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(12,'"..owntongteamname.."3')", "Trang trước/owntong", "Đóng/no");
end

function owntong_TEN()
	local owntongteamname = getowntongname().."Thập toàn đấu";
	Say("Ngươi muốn xem tin tức Thập toàn đấu của chiến đội nào?", 4, "Nhóm thứ 1".."/#tonginfo(13,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(13,'"..owntongteamname.."2')", "Trang trước/owntong", "Đóng/no");
end

function owntong_SIXTEEN()
	local owntongteamname = getowntongname().."Thập lục đấu";
	Say("Ngươi muốn xem tin tức Thập lục đấu của chiến đội nào?", 4, "Nhóm thứ 1".."/#tonginfo(14,'"..owntongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(14,'"..owntongteamname.."2')", "Trang trước/owntong", "Đóng/no");
end

function whichtong()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 6, "Khu 1 ~   Khu 5/tong_1to5", "Khu 6 ~ Khu10/tong_6to10", "Khu 11 ~ Khu15/tong_11to15", "Khu 16 ~ Khu 22/tong_16to22", "Trang trước/query", "Đóng/no");
end

function tong_1to5()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 7, "Khu 1/tong_1", "Khu 2/tong_2", "Khu 3/tong_3", "Khu 4/tong_4", "Khu 5/tong_5", "Trang trước/whichtong", "Đóng/no");
end

function tong_6to10()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 7, "Khu 6/tong_6", "Khu 7/tong_7", "Khu 8/tong_8", "Khu 9/tong_9", "Khu 10/tong_10", "Trang trước/whichtong", "Đóng/no");
end

function tong_11to15()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 7, "Khu 11/tong_11", "Khu 12/tong_12", "Khu 13/tong_13", "Khu 14/tong_14", "Khu 15/tong_15", "Trang trước/whichtong", "Đóng/no");
end

function tong_16to22()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 8, "Khu 16/tong_16", "Khu 17/tong_17", "Khu 18/tong_18", "Khu 19/tong_19", "Khu 20/tong_20", "Khu 22/tong_22", "Trang trước/whichtong", "Đóng/no");
end

function tong_1()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 5, "1-1/#othertong('1-1')", "1-2/#othertong('1-2')", "1-3/#othertong('1-3')", "Trang trước/tong_1to5", "Đóng/no");
end

function tong_2()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 5, "2-1/#othertong('2-1')", "2-2/#othertong('2-2')", "2-3/#othertong('2-3')", "Trang trước/tong_1to5", "Đóng/no");
end

function tong_3()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 5, "3-1/#othertong('3-1')", "3-2/#othertong('3-2')", "3-3/#othertong('3-3')", "Trang trước/tong_1to5", "Đóng/no");
end

function tong_4()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 5, "4-1/#othertong('4-1')", "4-2/#othertong('4-2')", "4-3/#othertong('4-3')", "Trang trước/tong_1to5", "Đóng/no");
end

function tong_5()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "5-1/#othertong('5-1')", "5-2/#othertong('5-2')", "Trang trước/tong_1to5", "Đóng/no");
end

function tong_6()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 5, "6-1/#othertong('6-1')", "6-2/#othertong('6-2')", "6-3/#othertong('6-3')", "Trang trước/tong_6to10", "Đóng/no");
end

function tong_7()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 5, "7-1/#othertong('7-1')", "7-2/#othertong('7-2')", "7-3/#othertong('7-3')", "Trang trước/tong_6to10", "Đóng/no");
end

function tong_8()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "8-1/#othertong('8-1')", "8-2/#othertong('8-2')", "Trang trước/tong_6to10", "Đóng/no");
end

function tong_9()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "9-1/#othertong('9-1')", "9-2/#othertong('9-2')", "Trang trước/tong_6to10", "Đóng/no");
end

function tong_10()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "10-1/#othertong('10-1')", "10-2/#othertong('10-2')", "Trang trước/tong_6to10", "Đóng/no");
end

function tong_11()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 5, "11-1/#othertong('11-1')", "11-2/#othertong('11-2')", "11-3/#othertong('11-3')", "Trang trước/tong_11to15", "Đóng/no");
end

function tong_12()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "12-1/#othertong('12-1')", "12-2/#othertong('12-2')", "Trang trước/tong_11to15", "Đóng/no");
end

function tong_13()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "13-1/#othertong('13-1')", "13-2/#othertong('13-2')", "Trang trước/tong_11to15", "Đóng/no");
end

function tong_14()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 3, "14-1/#othertong('14-1')", "Trang trước/tong_11to15", "Đóng/no");
end

function tong_15()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 3, "15-1/#othertong('15-1')", "Trang trước/tong_11to15", "Đóng/no");
end

function tong_16()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 3, "16-1/#othertong('16-1')", "Trang trước/tong_16to22", "Đóng/no");
end

function tong_17()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 3, "17-1/#othertong('17-1')", "Trang trước/tong_16to22", "Đóng/no");
end

function tong_18()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 3, "18-1/#othertong('18-1')", "Trang trước/tong_16to22", "Đóng/no");
end

function tong_19()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 3, "19-1/#othertong('19-1')", "Trang trước/tong_16to22", "Đóng/no");
end

function tong_20()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 4, "20-1/#othertong('20-1')", "20-2/#othertong('20-2')", "Trang trước/tong_16to20", "Đóng/no");
end

function tong_22()
	Say("Ngươi muốn xem tin tức thi đấu của khu vực nào?", 3, "22-1/#othertong('22-1')", "Trang trước/tong_16to20", "Đóng/no");
end

function othertong(tongname)
	Say("Ngươi muốn xem tin tức hạng mục thi đấu nào?", 7, "Danh sách môn phái thi đấu/#othertong_SINGLE('"..tongname.."')", "Song đấu/#othertong_DOUBLE('"..tongname.."')", "Ngũ hành đấu/#othertong_FIVE('"..tongname.."')", "Thập phái đấu/#othertong_TEN('"..tongname.."')", "Thập lục đấu/#othertong_SIXTEEN('"..tongname.."')", "Trang trước/whichtong", "Đóng/no");
end

function othertong_SINGLE(tongname)
	Say("Ngươi muốn xem tin tức đơn đấu của môn phái nào?", 12, "Thiếu Lâm/#othertong_sl('"..tongname.."')", "Thiên Vương/#othertong_tw('"..tongname.."')", "Đường Môn/#othertong_tm('"..tongname.."')", "Ngũ Độc/#othertong_wu('"..tongname.."')", "Nga Mi/#othertong_em('"..tongname.."')", "Thúy Yên/#othertong_cy('"..tongname.."')", "Cái Bang/#othertong_gb('"..tongname.."')", "Thiên Nhẫn/#othertong_tr('"..tongname.."')", "Võ Đang/#othertong_wd('"..tongname.."')", "Côn Lôn/#othertong_kl('"..tongname.."')", "Trang trước/#othertong('"..tongname.."')", "Đóng/no");
end

function othertong_sl(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 1_";
	Say("Ngươi muốn xem tin tức Thiếu Lâm đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(1,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(1,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(1,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(1,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(1,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_tw(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 2_";
	Say("Ngươi muốn xem tin tức Thiên Vương đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(2,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(2,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(2,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(2,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(2,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_tm(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 3_";
	Say("Ngươi muốn xem tin tức Đường Môn đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(3,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(3,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(3,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(3,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(3,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_wu(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 4_";
	Say("Ngươi muốn xem tin tức Ngũ Độc đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(4,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(4,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(4,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(4,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(4,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_em(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 5_";
	Say("Ngươi muốn xem tin tức Nga My đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(5,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(5,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(5,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(5,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(5,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_cy(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 6_";
	Say("Ngươi muốn xem tin tức Thúy Yên đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(6,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(6,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(6,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(6,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(6,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_gb(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 7_";
	Say("Ngươi muốn xem tin tức Cái Bang đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(7,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(7,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(7,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(7,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(7,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_tr(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 8_";
	Say("Ngươi muốn xem tin tức Thiên Nhẫn đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(8,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(8,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(8,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(8,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(8,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_wd(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 9_";
	Say("Ngươi muốn xem tin tức Võ Đang đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(9,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(9,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(9,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(9,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(9,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_kl(tongname)
	local othertongteamname = tongname.."Môn phái đơn đấu 10_";
	Say("Ngươi muốn xem tin tức Côn Lôn đơn đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(10,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(10,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(10,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(10,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(10,'"..othertongteamname.."5')", "Trang trước/#othertong_SINGLE('"..tongname.."')", "Đóng/no");
end

function othertong_DOUBLE(tongname)
	local othertongteamname = tongname.."Song đấu";
	Say("Ngươi muốn xem tin tức Song Nhân đấu của chiến đội nào?", 7, "Nhóm thứ 1".."/#tonginfo(11,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(11,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(11,'"..othertongteamname.."3')", "Nhóm thứ 4".."/#tonginfo(11,'"..othertongteamname.."4')", "Nhóm thứ 5".."/#tonginfo(11,'"..othertongteamname.."5')", "Trang trước/#othertong('"..tongname.."')", "Đóng/no");
end

function othertong_FIVE(tongname)
	local othertongteamname = tongname.."Ngũ hành đấu";
	Say("Ngươi muốn xem tin tức Ngũ hành đấu của chiến đội nào?", 5, "Nhóm thứ 1".."/#tonginfo(12,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(12,'"..othertongteamname.."2')", "Nhóm thứ 3".."/#tonginfo(12,'"..othertongteamname.."3')", "Trang trước/#othertong('"..tongname.."')", "Đóng/no");
end

function othertong_TEN(tongname)
	local othertongteamname = tongname.."Thập toàn đấu";
	Say("Ngươi muốn xem tin tức Thập toàn đấu của chiến đội nào?", 4, "Nhóm thứ 1".."/#tonginfo(13,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(13,'"..othertongteamname.."2')", "Trang trước/#othertong('"..tongname.."')", "Đóng/no");
end

function othertong_SIXTEEN(tongname)
	local othertongteamname = tongname.."Thập lục đấu";
	Say("Ngươi muốn xem tin tức Thập lục đấu của chiến đội nào?", 4, "Nhóm thứ 1".."/#tonginfo(14,'"..othertongteamname.."1')", "Nhóm thứ 2".."/#tonginfo(14,'"..othertongteamname.."2')", "Trang trước/#othertong('"..tongname.."')", "Đóng/no");
end

function getowntongname()
	return GetTong();
end

function tonginfo(matchtype, tongname)
	leagueid = matchtype + 10
	print("getinfo-"..leagueid..":"..tongname)
	local lid = LG_GetLeagueObj(leagueid, tongname)
	if(FALSE(lid)) then
		print("Đội nhóm không tồn tại");
		Say("Đội ngươi muốn xem không tồn tại.", 0);
		return 0
	end
	local mark = LG_GetLeagueTask(lid, 3);
	local matchcount = LG_GetLeagueTask(lid, 9);
	local position = LG_GetLeagueTask(lid, 5);
	local wincount = LG_GetLeagueTask(lid, 6);
	local drawcount = LG_GetLeagueTask(lid, 7);
	local losecount = LG_GetLeagueTask(lid, 8);
	
	if ( position == 0 ) then
		local num = LG_GetMemberCount(lid);
		local membername = {};
		local captain = "";
		for i = 0, num -1 do
			local name,job = LG_GetMemberInfo(lid, i);
			if ( job == 1 ) then
				captain = name
			end
			membername[i + 1] = name
		end
		local opp = selfinfo2next( lid, 0 )
		Say("Tên của chiến đội này là [<color=red>"..tongname.."<color>], đội trưởng là <color=red>"..captain.."<color> hiện đang trong giai đoạn dự tuyển thi đấu, điểm tích lũy là <color=red>"..mark.."<color>. Đã qua <color=red>"..matchcount.."<color> trận đấu, thắng <color=red>"..wincount.."<color> trận, hòa <color=red>"..drawcount.."<color> trận, bại <color=red>"..losecount.."<color> trận. Thành viên gồm"..num.."người, danh sách như sau:",getn(opp),opp );
	else
		leaugeid = matchtype + 30;
		local lid = LG_GetLeagueObj(leaugeid, tongname)
		local loldid = LG_GetLeagueObj(matchtype + 10,  tongname)
		if(FALSE(loldid)) then
			print("Đội nhóm không tồn tại");
			Say("Đội ngươi muốn xem không tồn tại.", 0);
			return 0
		end
		if(FALSE(lid)) then
			print("Đội nhóm không tồn tại");
			Say("Đội ngươi muốn xem không tồn tại.", 0);
			return 0
		end
		local num = LG_GetMemberCount(loldid);
		local membername = {};
		local captain = "";
		for i = 0, num -1 do
			local name,job = LG_GetMemberInfo(loldid, i);
			if ( job == 1 ) then
				captain = name
			end
			membername[i + 1] = name;
		end
		local opp = selfinfo2next( loldid, 0 )
		if ( position == 32 ) then
			positioninfo = "32 đội mạnh nhất";
		elseif ( position == 16 ) then
			positioninfo = "16 đội mạnh nhất";
		elseif ( position == 8 ) then
			positioninfo = "8 đội mạnh nhất";
		elseif ( position == 4 ) then
			positioninfo = "4 đội mạnh nhất";
		elseif ( position == 2 ) then
			positioninfo = "Quyết định cuối cùng";
		else
			print("Giai đoạn thi đấu không đúng");
		end
		Say("Tên của chiến đội này là [ "..tongname.." ], đội trưởng là "..captain..", hiện đang ở <color=red>"..positioninfo.."<color>. Thành viên gồm"..num..", danh sách như sau:", getn(opp), opp);
	end
end

function selfmatch()
	local tab = {};
	faction = GetLastFactionNumber()+1
	playername = GetName()
	local lid = LG_GetLeagueObjByRole(faction + 10, playername)
	if (not FALSE(lid)) then
		tab[getn(tab) + 1] = "Danh sách môn phái thi đấu/#selfinfo("..faction..")"
	end
	for i = 11, 15 do 
		local lid = LG_GetLeagueObjByRole(i + 10, playername)
		if (not FALSE(lid)) then
			local l_leaguename = LG_GetLeagueInfo(lid)
			tab[getn(tab) + 1] = "chiến đội ["..l_leaguename.."] đã gia nhập.".."/#selfinfo("..i..")"
		end
	end
	if ( getn( tab ) == 0 ) then
		Say("   Hiện ngươi chưa tham gia trận đấu nào!", 0)
		return
	end
	tab[getn(tab) + 1] = "Không cần/OnCancel"
	--Say("武林大会官员：你要查询自己的哪项比赛呢？", 7, "门派单项赛/#selfinfo(10)", "双人赛/#selfinfo(11)", "五行团队赛/#selfinfo(12)", "十全团队赛/#selfinfo(13)", "16人团队赛/#selfinfo(14)", "上一页/query", "关闭/no");
	Say("   Ngươi muốn xem mục thi đấu nào của mình?", getn(tab),tab);
end

function selfinfo(teamtpye)
	local playername = GetName();
	local lid = LG_GetLeagueObjByRole(teamtpye + 10,playername);
	if(FALSE(lid)) then
		print("Đội nhóm không tồn tại");
		Say("   Ngươi không tham gia mục thi đấu này", 0);
		return 0
	end
	local leaguename = LG_GetLeagueInfo(lid)
	local mark = LG_GetLeagueTask(lid, 3);
	local matchcount = LG_GetLeagueTask(lid, 9);
	local position = LG_GetLeagueTask(lid, 5);
	local wincount = LG_GetLeagueTask(lid, 6);
	local drawcount = LG_GetLeagueTask(lid, 7);
	local losecount = LG_GetLeagueTask(lid, 8);
	if ( position == 0 ) then
		local num = LG_GetMemberCount(lid);
		local membername = {};
		local captain = ""
		for i = 0, num -1 do
			local name,job = LG_GetMemberInfo(lid, i);
			if ( job == 1 ) then
				captain = name
			end
			membername[i + 1] = name;
		end
		local opp = selfinfo2next( lid, 0 )
		
		Say("Tên đội của ngươi là [<color=red>"..leaguename.."<color>], đội trưởng là <color=red>"..captain.."<color> hiện đang trong giai đoạn dự tuyển thi đấu, điểm tích lũy là <color=red>"..mark.."<color>. Đã qua <color=red>"..matchcount.."<color> trận đấu, thắng <color=red>"..wincount.."<color> trận, hòa <color=red>"..drawcount.."<color> trận, bại <color=red>"..losecount.."<color> trận. Thành viên gồm"..num.."người, danh sách như sau:",getn(opp),opp );
	else
		leaugeid = teamtpye + 30;
		local lcirleid = LG_GetLeagueObjByRole(teamtpye + 10,playername);	--循环赛的lid
		local szleaguename = LG_GetLeagueInfo(lcirleid)
		local lid = LG_GetLeagueObj(leaugeid,szleaguename);	--淘汰赛的lid
		if(FALSE(lcirleid)) then
			print("Đội nhóm không tồn tại");
			Say("Đội ngươi muốn xem không tồn tại.", 0);
			return 0
		end
		
		if(FALSE(lid)) then
			print("Đội nhóm không tồn tại");
			Say("Đội ngươi muốn xem không tồn tại.", 0);
			return 0
		end
		local num = LG_GetMemberCount(lcirleid);
		local membername = {}
		local captain = ""
		for i = 0, num -1 do
			local name,job = LG_GetMemberInfo(lcirleid, i);
			if ( job == 1 ) then
				captain = name
			end
			membername[i + 1] = name;
		end
		local opp = selfinfo2next( lcirleid, 0 )
		if ( position == 32 ) then
			positioninfo = "32 đội mạnh nhất";
		elseif ( position == 16 ) then
			positioninfo = "16 đội mạnh nhất";
		elseif ( position == 8 ) then
			positioninfo = "8 đội mạnh nhất";
		elseif ( position == 4 ) then
			positioninfo = "4 đội mạnh nhất";
		elseif ( position == 2 ) then
			positioninfo = "Quyết định cuối cùng";
		else
			print("Giai đoạn thi đấu không đúng");
		end
		Say("Tên đội của ngươi là [ "..leaguename.." ], đội trưởng là "..captain..", hiện đang ở <color=red>"..positioninfo.."<color>. Thành viên gồm"..num..", danh sách như sau:", getn(opp), opp);
	end
end

function no()
end

function FALSE(value)
	if (value == nil or value == 0) then
		return 1
	end
	return nil
end

function selfinfo2next( lid, num )
	local count = LG_GetMemberCount(lid);
	local membername = {};
	local opp = {}
	local captain = ""
	for i = 0, count -1 do
		local name,job = LG_GetMemberInfo(lid, i);
		if ( job == 1 ) then
			captain = name
		end
		membername[i + 1] = name;
	end
	if ( getn(membername) - num > 10 ) then
		for i = num+1, num+10 do
			opp[ getn(opp) + 1 ] = membername[i].."/#selfinfo2next("..lid..","..(num+10)..")"
		end
		opp[getn(opp)+1] = "Trang kế /#selfinfo2next("..lid..","..(num+10)..")"
	else
		for i = num+1, getn( membername ) do
			opp[getn(opp) + 1] = membername[i]
		end
	end
	opp[getn(opp)+1] = "Đóng/no"
	if( num == 0 ) then
		return opp
	end
	Say("Quan viên Võ lâm kiệt xuất:", getn(opp), opp)
end