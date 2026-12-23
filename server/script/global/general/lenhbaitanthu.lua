IncludeLib("SETTING");
Include("\\script\\gm_tool\\dispose_item.lua");
Include("\\script\\activitysys\\npcdailog.lua");
Include("\\script\\lib\\remoteexc.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\global\\general\\hotrotanthu\\vongsangtanthu.lua")
Include("\\script\\global\\general\\hotrotanthu\\giaiketnhanvat.lua")
Include("\\script\\global\\general\\hotrotanthu\\nhanskillhotro.lua")
Include("\\script\\global\\general\\thunghiem\\trangbixanh.lua")
Include("\\script\\global\\general\\thunghiem\\doiten.lua")
Include("\\script\\global\\general\\thunghiem\\kynangmonphai.lua")
Include("\\script\\global\\general\\thunghiem\\trangsuc.lua")
Include("\\script\\global\\general\\thunghiem\\nguhanhan.lua")
Include("\\script\\global\\general\\thunghiem\\phiphong.lua")
Include("\\script\\global\\general\\thunghiem\\point.lua")
Include("\\script\\global\\general\\thunghiem\\taytuynhanh.lua")
Include("\\script\\global\\general\\thunghiem\\thucuoi.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkim.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkimmaxop.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkim_caocap.lua")
Include("\\script\\global\\general\\thunghiem\\trangbitim.lua")
Include("\\script\\global\\general\\thunghiem\\vatphamhotro.lua")
Include("\\script\\global\\general\\thunghiem\\dieukientaobanghoi.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkimmaxopkhoa.lua")
Include("\\script\\global\\pgaming\\testserver.lua")
Include("\\script\\global\\titlefuncs.lua")
Include("\\script\\global\\systemconfig.lua");
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\global\\pgaming\\configserver\\configall.lua")

-----------------------------------------------------------------------tbFaction------------------------------------------------------------------------
local tbFaction =
{
	[1] =
	{
		szShowName = "Thiếu Lâm",
		szFaction = "shaolin",
		nShortFaction = "sl",
		tbSkill = {318, 319, 321, 709},
		tbRank={72},
	},
	[2] =
	{
		szShowName = "Thiên Vương Bang",
		szFaction = "tianwang",
		nShortFaction = "tw",
		tbSkill = {322, 325, 323, 708},
		tbRank={69},
	},
	[3] =
	{
		szShowName = "Đường Môn",
		szFaction = "tangmen",
		nShortFaction = "tm",
		tbSkill = {339, 302, 342, 710},
		tbRank={76},
	},
	[4] =
	{
		szShowName = "Ngũ Độc Giáo",
		szFaction = "wudu",
		nShortFaction = "wu",
		tbSkill = {353, 355, 711},
		tbRank={80},
	},
	[5] =
	{
		szShowName = "Nga Mi",
		szFaction = "emei",
		nShortFaction = "em",
		tbSkill = {380, 328, 712},
		tbRank={64},
	},
	[6] =
	{
		szShowName = "Thúy Yên",
		szFaction = "cuiyan",
		nShortFaction = "cy",
		tbSkill = {336, 337, 713},
		tbRank={67},
	},
	[7] =
	{
		szShowName = "Cái Bang",
		szFaction = "gaibang",
		nShortFaction = "gb",
		tbSkill = {357, 359, 714},
		tbRank={78},
	},
	[8] =
	{
		szShowName = "Thiên Nhẫn Giáo",
		szFaction = "tianren",
		nShortFaction = "tr",
		tbSkill = {361, 362, 715},
		tbRank={81},
	},
	[9] =
	{
		szShowName = "Võ Đang",
		szFaction = "wudang",
		nShortFaction = "wd",
		tbSkill = {365, 368, 716},
		tbRank={73},
	},
	[10] =
	{
		szShowName = "Côn Lôn",
		szFaction = "kunlun",
		nShortFaction = "kl",
		tbSkill = {372, 375, 717},
		tbRank={75},
	},
}
local tbFactionSeries =
{
[1] = {1, 2},
[2] = {3, 4},
[3] = {5, 6},
[4] = {7, 8},
[5] = {9, 10},
}
------------------------------------------------------------------------------------------------

TITLEDIALOG = "Tên nhân vật: <color=green>%s<color>\n".."Tên tài khoản: <color=green>%s<color>\n".."Thời gian: <color=green>Ngày <color=yellow>%s<color> Tháng <color=yellow>%s<color> Năm <color=yellow>20%s<color>, <color=yellow>%s<color> giờ <color=yellow>%s<color> phút<color>\n".."Tọa độ: <color=green>%d, %d/%d<color>" 
function main(nItemIndex)
	dofile("script/global/general/lenhbaitanthu.lua")
		local strFaction = GetFaction()
		local nW,nX,nY = GetWorldPos();
		local year = tonumber(date( "%y"))
		local mm = tonumber(date( "%m"))
		local day = tonumber(date( "%d"))
		local hour = tonumber(GetLocalDate("%H"))
		local mmin = tonumber(GetLocalDate("%M"))
		local tbSay = {format(TITLEDIALOG, GetName(), GetAccount(),day,mm,year,hour,mmin ,nW,nX,nY)};
			if HoTroTestGame == 1 then
			tinsert(tbSay, "Test Server/testserver");
			tinsert(tbSay, "Xóa toàn bộ item trong hành trang/xoatoanboitem");
			tinsert(tbSay, "Hổ trợ làm nhiệm vụ hoàng kim nhanh/helpgoldquest");
			end
			if VongSangHoTroTanThu ==1 and GetSkillState(314) < 0 and GetLevel() < GioiHanCapNhanHoTroVongSang then
			tinsert(tbSay, "Vòng sáng hỗ trợ tân thủ/VongSangTanThu");
			end
			if NhanHoTroKyNang1xDen6x ==1 and GetTask(5744) == 0 then
			tinsert(tbSay, "Nhận hổ trợ skill 1x-6x/HoTroSkill2");
			end
			if ChinhServerPkNhanFullDoVaCap == 1 then
			tinsert(tbSay, "Xóa toàn bộ item trong hành trang/xoatoanboitem");
			tinsert(tbSay, "Nhận hổ trợ/nhanhotropk");
			end
			tinsert(tbSay, "Thay đổi danh hiệu/change_title");
			tinsert(tbSay, "Giải kẹt nhân vật/KetAcc");
			--tinsert(tbSay, "Fix/ChangeKNBToCoin_FixBug");			
			tinsert(tbSay,"Hủy vật phẩm/DisposeItem")
			tinsert(tbSay, "Kết thúc đối thoại./no")
			
		CreateTaskSay(tbSay)
	return 1;
end
----------------------------------------------------------------------------------------------------
--						Hổ trợ server PK						--
----------------------------------------------------------------------------------------------------
function nhanhotropk()
		local szTitle = "Ngươi muốn nhận gì nào?"
		local tbOpt = {}
		if check_faction() ~= 1 then
		else
		tinsert(tbOpt, {"Vào phái và học full skill", choose_faction})
		end
		if GetTask(5734) == 0 then
		tinsert(tbOpt, {"Nhận trang bị hoàng kim Max Op", TRANGBIHOANGKIMMAXKHOA})
		end
		tinsert(tbOpt, {"Thú Cưởi", ThuCuoi2})
		tinsert(tbOpt, {"Trang Bị Tím", TrangBiTim2})
		tinsert(tbOpt, {"Trang Bị Xanh", TrangBiXanh})
		tinsert(tbOpt, {"Nhận các loại điểm", CacLoaiDiem2})
		tinsert(tbOpt, {"Điền Kiện Tạo Bang Hội", DieuKienTaoBangHoi})
		tinsert(tbOpt, {"Đổi màu", trangthai22})
		tinsert(tbOpt, {"Để ta suy nghĩ lại", no})		
		CreateNewSayEx(szTitle, tbOpt)
end

---------Trang Thai--------------
function trangthai22()
local szTitle = "Xin chào <color=red>"..GetName().."<color>"
local tbOpt =
	{
		{"Chính Phái",chinhphai},
		{"Trung Lập",trunglap},
		{"Tà Phái",taphai},
		{"Sát Thủ",satthu},
		{"Trở Lại",main},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function chinhphai()
SetCurCamp(1)
SetCamp(1)
end
function trunglap()
SetCurCamp(3)
SetCamp(3) 
end
function taphai()
SetCurCamp(2)
SetCamp(2) 
end
function satthu()
SetCurCamp(4)
SetCamp(4) 
end

------------------------Vào phái full skill-----------------------------
function check_faction()
	local szCurFaction = GetFaction()
	if szCurFaction ~= nil and szCurFaction ~= "" then
		return
	end
	return 1
end

function choose_faction()
	if check_faction() ~= 1 then
		Talk(1, "", "Ngươi đã gia nhập môn phái.")
		return
	end
	local nSeries = GetSeries() + 1
	local szTitle = "Xin chào <color=red>"..GetName().."<color>. Một khi gia nhập môn phái không thể thay đổi, hãy suy nghĩ kỹ"
	local tbOpt = {}
	for i=1, getn(%tbFactionSeries[nSeries]) do
		local nIndex = %tbFactionSeries[nSeries][i]
		tinsert(tbOpt, {%tbFaction[nIndex].szShowName, set_faction, {nIndex}})
	end
	tinsert(tbOpt, {"Trở Về", dialog_main})
	tinsert(tbOpt, {"Thoát"})
	CreateNewSayEx(szTitle, tbOpt)
end

function set_faction(nIndex)
	local szTitle = format("<color=red>"..GetName().."<color> Có chắc chắn muốn gia nhập phái <color=yellow>%s<color> không?", %tbFaction[nIndex].szShowName)
	local tbOpt =
	{
		{"Xác nhận!", do_set_faction, {nIndex}},
		{"Trở Về.", choose_faction},
		{"Kêt thúc đối thoại."},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function do_set_faction(nIndex)
	if check_faction() ~= 1 then
		Talk(1, "", "Ngươi đã gia nhập môn phái.")
		return
	end
	local nResult = SetFaction(%tbFaction[nIndex].szFaction)
	if nResult == 0 then
		return
	end
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\gmscript.lua", "AddSkills", %tbFaction[nIndex].nShortFaction, 0)
	for i=1, getn(%tbFaction[nIndex].tbSkill) do--Add Skill 90-120-150-180
		AddMagic(%tbFaction[nIndex].tbSkill[i], 20)
	end
	for i=1, getn(%tbFaction[nIndex].tbRank) do--Add Xưng Hiệu
		SetRank(%tbFaction[nIndex].tbRank[i])
	end
	SetCurCamp(4)----Màu chữ đỏ
	SetCamp(4) 
	Talk(1, "KickOutSelf", format("Ngươi đã gia nhập thành công phái <color=yellow>%s", %tbFaction[nIndex].szShowName))
end
----------------------------------------------------------------------------------------------------

-------------------------------------------------------------------


function xoatoanboitem()
	Say("Bạn có muốn xóa toàn bộ không?", 2, "Đúng vậy!/xoatoanbo", "Ta nhầm./no")
end

function xoatoanbo()
--Msg2Player("Xóa thành công!")
local tbEquip  = GetRoomItems(0)
for _,v in tbEquip do
RemoveItemByIndex(v)
end
ItemIndex = AddItem(6,1,4851,0,0,0)
ItemIndex2 = AddItem(6,1,1266,0,0,0)
ItemIndex3 = AddItem(6,1,438,0,0,0)
SetItemBindState(ItemIndex, -2)
SetItemBindState(ItemIndex2, -2)
SetItemBindState(ItemIndex3, -2)
end


function KetAcc()
	Say("Bạn có chắc chắn rằng bạn đang bị kẹt acc không?", 2, "Đúng vậy!/GiaiKetNhanVat", "Ta nhầm./no")
end

function ChangeKNBToCoin_FixBug()
	local nCount = CountFreeRoomByWH(2,3);
	print(nCount)
end;

---------------------------------nhiem vu hoang kim nhanh-------------------------------------------------------
tb_HelpGoldQuest = {
--=========================================================Hoàng Kim Chính Tuyến START
	[1] = { --Chinh tuyen
		[1] = { --Chinh phai OK
			[1] = { --Cap 20
				[1] = {"Đến Đại Lý gặp Lý Mạc Sầu",0,1,162,1470,3170},
				[2] = {"Ra bến tàu đánh bại Mạc Sầu",1,1,162,1636,2984},
				[3] = {"Về thành gặp Mạc Sầu",0,1,162,1470,3170},
			},
			[2] = { --Cap 30
				[1] = {"Tìm Công Tử Tiếu",0,1,11,3223,5118},
				[2] = {"Đánh bại Giới Lưu Phong",1,1,141,1544,3323},
				[3] = {"Về gặp Mạc Sầu",0,1,162,1470,3170},
			},
			[3] = { --Cap 40
				[1] = {"Tìm gặp Hạ Vô Thư",0,1,80,1705,3119},
				[2] = {"Đánh bại Tả Đao Hiệp",1,1,173,1557,3049},
				[3] = {"Quay về gặp Mạc Sầu",0,1,162,1470,3170},
			},
			[4] = { --Cap 50
				[1] = {"Tìm gặp Mạnh Phàm",0,1,176,1626,2990},
				[2] = {"Tiêu diệt Oán Độc",1,1,24,2109,3322},
				[3] = {"Quay về gặp Mạnh Phàm",0,1,176,1626,2990},
			},
			[5] = { --Cap 60
				[1] = {"Tiêu diệt Thần bí nam nhân",1,1,79,1681,3142},
				[2] = {"Quay về gặp Mạc Sầu",0,1,162,1470,3170},
			},
		},
		[2] = { --Trung lap OK
			[1] = { --Cap 20 OK
				[1] = {"Tìm gặp Phó Nam Băng",0,1,37,1699,3161},
				[2] = {"Đánh Ninh Tướng Quân",1,1,179,2033,2755},
				[3] = {"Tìm gặp Phó Nam Băng",0,1,37,1699,3161},
			},
			[2] = { --Cap 30 OK
				[1] = {"Tìm gặp Phó Nam Băng",0,1,37,1699,3161},
				[2] = {"Đánh Lư Thiên Tượng",1,1,136,1602,3197},
				[3] = {"Tìm gặp Phó Nam Băng",0,1,37,1699,3161},
			},
			[3] = { --Cap 40 OK
				[1] = {"Gặp Lệ Thu Thuỷ",0,1,154,343,1346},
				[2] = {"Đánh Từ Tự Lực",1,1,5,1476,3433},
				[3] = {"Gặp Lệ Thu Thuỷ",0,1,154,343,1346},
			},
			[4] = { --Cap 50 OK
				[1] = {"Tìm gặp Phó Nam Băng",0,1,37,1699,3161},
				[2] = {"Tìm Độc Điếu Tẩu",0,1,59,1642,3188},
				[3] = {"Tiêu diệt Độc Điếu Tẩu",1,1,66,1596,3307},
				[4] = {"Quay lại gặp Phó Nam Băng",0,1,37,1699,3161},
			},
			[5] = { --Cap 60 -OK
				[1] = {"Tìm gặp Phó Nam Băng",0,1,37,1699,3161},
				[2] = {"Gặp đại sư Không Tịch",0,1,103,1776,2843},
				[3] = {"Đánh bại Không Tịch",1,1,103,1744,2662},
				[4] = {"Về gặp Phó Nam Băng",0,1,37,1699,3161},
			},
		},
		[3] = { --Ta phai OK
			[1] = { --Cap 20 OK
				[1] = {"Gặp Vân Nhi",0,1,100,1729,3173},
				[2] = {"Gặp Thái Công Công",0,1,176,1625,3203},
				[3] = {"Đánh bại Tiểu Kỳ Nhi",1,1,90,1798,3284},
				[4] = {"Gặp Thái Công Công",0,1,176,1625,3203},
				[5] = {"Gặp Vân Nhi",0,1,100,1729,3173},
			},
			[2] = { --Cap 30 OK
				[1] = {"Gặp Tiêu Sư",0,1,80,1597,3117},
				[2] = {"Đánh bại Hạ Hầu Phục",1,1,21,2720,3956},
				[3] = {"Gặp Vân Nhi",0,1,100,1729,3173},
				[4] = {"Gặp Phó Lôi Thư",0,1,174,199*8,203*16},
				[5] = {"Gặp Mặc Thù Hương Chủ",0,1,186,1600,3196},
				[6] = {"Gặp Phó Lôi Thư",0,1,174,199*8,203*16},
			},
			[3] = { --Cap 40 OK
				[1] = {"Gặp Đào Thạch Môn",0,1,86,1606,3190},
				[2] = {"Đánh Tiểu Vô Thường",1,1,92,1948,3233},
				[3] = {"Gặp Đào Thạch Môn",0,1,86,1606,3190},
				[4] = {"Gặp Phó Lôi Thư",0,1,174,199*8,203*16},
				[5] = {"Gặp Như Ngọc",0,1,37,1681,3139},
			},
			[4] = { --Cap 50 OK
				[1] = {"Gặp Trần Tam Bảo",0,1,37,1756,2995},
				[2] = {"Tiêu diệt Đạo Tặc Lục Phi",1,1,195,599,3068},
				[3] = {"Gặp Trần Tam Bảo",0,1,37,1756,2995},
				[4] = {"Đánh tướng Kim Đồ Lan ở Tầng 3 Thiết Tháp",1,1,40,1699,3044},
				[5] = {"Gặp Đoàn Mộc Duệ",0,1,49,1801,3183},
				[6] = {"Gặp Đoàn Mộc Thanh",0,1,121,2013,4490},
			},
			[5] = { --Cap 60 -OK
				[1] = {"Gặp Đoàn Mộc Thanh",0,1,121,2013,4490},
				[2] = {"Tiêu anh hùng kháng Kim, Liêu Định",1,1,94,1565,3141},
				[3] = {"Gặp Đoàn Mộc Thanh",0,1,121,2013,4490},
			},
		},
	},
--=========================================================Hoàng Kim Chính Tuyến END
--=========================================================Hoàng Kim Phụ Tuyền START
	[2] = { --Phụ tuyến
		[1] = { --------------------------------------------Phụ tuyến Chinh phai OK
			[1] = { --Cap 20-29 OK
				[1] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[2] = {"Gặp Si Tăng",0,1,332,167*8,176*16},
				[3] = {"Đánh Tàng Bảo Khách lấy 5 đồ phổ",1,1,332,156*8,188*16},
				[4] = {"Gặp Si Tăng",0,1,332,167*8,176*16},
				[5] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[6] = {"Gặp Tiễn Đầu",0,1,333,1246,3267},
				[7] = {"Gặp Sầm Hùng",0,1,1,192*8,201*16},
				[8] = {"Đánh bại Phan Như Long",1,1,1,220*8,190*16},
				[9] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
			},
			[2] = { --Cap 30-39 OK
				[1] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[2] = {"Gặp Hạ Lan Chi",0,1,11,3085,5191},
				[3] = {"Gặp Ngô Lão Thái",0,1,20,3465,6195},
				[4] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[5] = {"Đánh 50 Sói Xanh",1,1,90,1639,3511},
				[6] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[7] = {"Gặp Cung A Ngưu",0,1,78,1551,3191},
				[8] = {"Đánh ác Lang",1,1,90,1789,3140},
				[9] = {"Gặp Cung A Ngưu",0,1,78,1551,3191},
				[10] = {"Gặp Ngô Lão Thái",0,1,20,3465,6195},
				[11] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
			},
			[3] = { --Cap 40-49 OK
				[1] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[2] = {"Gặp Công Bình Tử đánh lôi đài lần 1",0,1,11,3165,5194},
				[3] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[4] = {"Gặp Hỗn Hỗn",0,1,80,1846,3046},
				[5] = {"Gặp Công Bình Tử đánh lôi đài lần 2",0,1,11,3165,5194},
				[6] = {"Gặp Hỗn Hỗn",0,1,80,1846,3046},
				[7] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
				[8] = {"Đánh Du Sương Tân",1,1,11,3371,4889},
				[9] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
			},
			[4] = { --Cap 50-59 OK
				[1] = {"Gặp Hỗn Hỗn",0,1,80,1846,3046},
				[2] = {"Hoàn thành tống kim về gặp Hỗn Hỗn",1,1,24,2109,3322},
				[3] = {"Đánh Tề Tức Phong",1,1,176,1680,2575},
				[4] = {"Gặp Ngạo Vân Tông",0,1,1,1587,3303},
			},
		},
		[2] = { --------------------------------------------Phụ tuyến Trung lập OK
			[1] = { --Cap 20 OK
				[1] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
				[2] = {"Đánh 50 nhím Tần Lăng",1,1,7,2277,2824},
				[3] = {"Gặp Giang Nhất Tiếu",0,1,80,204*8,192*16},
				[4] = {"Gặp Lạc Thanh Thu",0,1,80,1694,3129},
				[5] = {"Gặp bảo kê sòng bạc",0,1,80,1744,3151},
				[6] = {"Đánh Lộ Trường Thiên",1,1,80,1999,2882},
				[7] = {"Gặp bảo kê sòng bạc",0,1,80,1744,3151},
				[8] = {"Gặp Lạc Thanh Thu",0,1,80,1694,3129},
				[9] = {"Đánh nhân vật võ lâm lấy bảo kiếm",1,1,80,1396,3397},
				[10] = {"Gặp Lạc Thanh Thu",0,1,80,1694,3129},
			},
			[2] = { --Cap 30 OK
				[1] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
				[2] = {"Gặp chủ tiêu cục Song Ưng",0,1,1,1543,3191},
				[3] = {"Gặp A Ngưu",0,1,1,1567,3253},
				[4] = {"Gặp Hạ Lão Bản (Chủ tiêu cục)",0,1,11,3011,5057},
				[5] = {"Đánh 50 khỉ xám",1,1,92,1977,3116},
				[6] = {"Gặp Hạ Lão Bản (Chủ tiêu cục)",0,1,11,3011,5057},
				[7] = {"Đánh Bích Ngọc, Như Yên, Tăng Mộng",1,1,131,1872,3392},
				[8] = {"Gặp Hạ Lão Bản (Chủ tiêu cục)",0,1,11,3011,5057},
				[9] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
			},
			[3] = { --Cap 40 OK
				[1] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
				[2] = {"Gặp Công Bình Tử đánh lôi đài lần 1",0,1,11,3165,5194},
				[3] = {"Thắng lôi đài về gặp Liễu Nam Vân",0,1,176,1368,3050},
				[4] = {"Gặp Công Bình Tử đánh lôi đài lần 2",0,1,11,3165,5194},
				[5] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
				[6] = {"Đánh Du Sương Tân",1,1,11,3371,4889},
				[7] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
			},
			[4] = { --Cap 50 OK
				[1] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
				[2] = {"Hoàn thành tống kim về gặp Liễu Nam Vân",0,1,176,1368,3050},
				[3] = {"Đánh bại Long Truy Vũ",1,1,162,1723,2987},
				[4] = {"Gặp Liễu Nam Vân",0,1,176,1368,3050},
			},
		},
		[3] = { --------------------------------------------Phụ tuyến tà phái OK
			[1] = { --Cap 20 OK
				[1] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[2] = {"Đánh 50 Hắc Diệp Hầu",1,1,25,3952,5284},
				[3] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[4] = {"Gặp Châu Trường Cửu",0,1,11,3139,5086},
				[5] = {"Gặp Thẩm Phong",0,1,80,1684,3078},
				[6] = {"Đánh Thẩm Phong",1,1,80,1788,3383},
				[7] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
			},
			[2] = { --Cap 30 OK
				[1] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[2] = {"Đánh 50 con sói vàng",1,1,193,1560,3188},
				[3] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[4] = {"Gặp Lưu Uẩn Cô",0,1,78,1611,3185},
				[5] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[6] = {"Gặp Tuý Hán (Tửu Quỷ)",0,1,176,1691,3033},
				[7] = {"Đánh Thi Nghi Sinh",1,1,176,1701,3388},
				[8] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
			},
			[3] = { --Cap 40 OK
				[1] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[2] = {"Gặp Lưu Uẩn Cô",0,1,78,1611,3185},
				[3] = {"Gặp Công Bình Tử đánh lôi đài lần 1",0,1,11,3165,5194},
				[4] = {"Gặp Lưu Uẩn Cô",0,1,78,1611,3185},
				[5] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[6] = {"Gặp Công Bình Tử đánh lôi đài lần 2",0,1,11,3165,5194},
				[7] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[8] = {"Đánh Nguyễn Minh Viễn",1,1,78,1788,3189},
				[9] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
			},
			[4] = { --Cap 50 OK
				[1] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[2] = {"Hoàn thành tống kim về gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
				[3] = {"Đánh Sử Thịnh Doãn",1,1,78,1372,3500},
				[4] = {"Gặp Thác Bạt Hoài Xuyên",0,1,37,1677,3040},
			},
		},
	},
}
--=========================================================Hoàng Kim Phụ Tuyền END

function helpgoldquest()
	if GetLevel() < 20 then
		Msg2Player("<color=yellow>Hãy đạt đến cấp 20 hãy sử dụng chức năng này")
		return
	end
	local tb = {
	"Chính tuyến/#gquest(1)",
	"Phụ tuyến/#gquest(2)",
	"Quay lại./main",
	"Thoát./Quit",
	}
	Say("",getn(tb),tb)
end
function gquest(ID)
	local MissType = ID --Loại nv chính hay phụ tuyên. Chính là 1 phụ là 2
	local tb = {
	"Chính phái - Bí mật Tầm Long Hội/#gquest_step1("..MissType..",1)",
	"Trung lập - Câu chuyện Lâm Uyên Nhai/#gquest_step1("..MissType..",2)",
	"Tà phái - Long khí chi hoạ/#gquest_step1("..MissType..",3)",
	"Quay lại/character",
	"Kết thúc đối thoại/Quit"
	}
	Say("",getn(tb),tb)
end
function gquest_step1(ID1,ID2)
	local MissType = ID1 --Loại NV chính hay phụ
	local PheType = ID2 --Nhiệm vụ chính - trung - tà
	if MissType == 1 then --chính tuyến
		local tab_Content = {
		"Chính tuyến cấp 20/#gquest_step2("..MissType..","..PheType..",1)",
		"Chính tuyến cấp 30/#gquest_step2("..MissType..","..PheType..",2)",
		"Chính tuyến cấp 40/#gquest_step2("..MissType..","..PheType..",3)",
		"Chính tuyến cấp 50/#gquest_step2("..MissType..","..PheType..",4)",
		"Chính tuyến cấp 60/#gquest_step2("..MissType..","..PheType..",5)",
		"Quay lại/character",
		"Kết thúc đối thoại/Quit"
		}
		Say("Hỗ trợ làm nhiệm vụ hoàng kim Chính Tuyến. ", getn(tab_Content), tab_Content);
	elseif MissType == 2 then --phụ tuyến
		local tab_Content = {
		"Phụ tuyến cấp 20 - 29/#gquest_step2("..MissType..","..PheType..",1)",
		"Phụ tuyến cấp 30 - 39/#gquest_step2("..MissType..","..PheType..",2)",
		"Phụ tuyến cấp 40 - 49/#gquest_step2("..MissType..","..PheType..",3)",
		"Phụ tuyến cấp 50 - 59/#gquest_step2("..MissType..","..PheType..",4)",
		"Quay lại/character",
		"Kết thúc đối thoại/Quit"
		}
		Say("Hỗ trợ làm nhiệm vụ hoàng kim Chính Tuyến. ", getn(tab_Content), tab_Content);
	end
end
function gquest_step2(ID1,ID2,ID3)
	local MissType = ID1 --Loại NV chính hay phụ
	local PheType = ID2 --Nhiệm vụ chính - trung - tà
	local CapDo = ID3
	local strDesc = tb_HelpGoldQuest[MissType][PheType][CapDo][1][1]
	local tbOpt = {}
	local TotalSelect = getn(tb_HelpGoldQuest[MissType][PheType][CapDo]) --Tổng cộng có bao nhiêu lựa chọn.
	for i=1,TotalSelect do
		local FightState = tb_HelpGoldQuest[MissType][PheType][CapDo][i][2]
		local MapId = tb_HelpGoldQuest[MissType][PheType][CapDo][i][4]
		local nX =tb_HelpGoldQuest[MissType][PheType][CapDo][i][5]
		local nY = tb_HelpGoldQuest[MissType][PheType][CapDo][i][6]
		tinsert(tbOpt, {tb_HelpGoldQuest[MissType][PheType][CapDo][i][1],gquest_step3,{FightState,MapId,nX,nY}})
	end
	tinsert(tbOpt, {"Quay lại",gquest_step1})
	tinsert(tbOpt, {"Thoát."})
	CreateNewSayEx(strDesc, tbOpt);
end
function gquest_step3(ID1,ID2,ID3,ID4)
	local FightState = ID1
	local MapId = ID2
	local nX = ID3
	local nY = ID4
	NewWorld(MapId,nX,nY)
	SetFightState(FightState)
end
----------------------------------------------------------------------------------------------------------