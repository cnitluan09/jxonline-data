Include("\\script\\lib\\composeex.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkimmaxopkhoa.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
-----------------------------------------------
---------------------------------
function main() 
dofile("script/global/pgaming/npc/freepk/doivatpham.lua")
	local tbOpt = {
		{"Đổi tiền đồng",DoiTienDong},
		{"Đổi Thủy Tinh",DoiThuyTinh},
		{"Đổi Phúc Duyên",DoiPhucDuyen},
		{"Đổi Tinh Hồng Bảo Thạch",DoiTinhHongBaoThach},
		{"Đổi Trang Bị Viêm Đế",DoiTrangBiViemDe},
		{"Đổi Trang Bị Động Sát",DoiTrangBiDongSat},
		{"Đổi Võ Lâm Mật Tịch",DoiVoLamMatTich},
		{"Đổi Tẩy Tủy Kinh",DoiTayTuyKinh},
		{"Đổi Bôn Tiêu",DoiBonTieu},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi Muốn Đổi Set Trang Bị Hoàng Kim Mốn Phái không?<color>", tbOpt)
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiTayTuyKinh()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 50 Võ lâm lệnh = 1 Võ Lâm Mật Tịch<enter>",11,
	"Ta đồng ý đổi/doittk",
	"Ta sẽ quay lại sau!/no"
	);
end

function doittk()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/100
	AskClientForNumber("doittk2",0,nVoLamLenh, "50/1: ")
end

function doittk2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddItem(6,1,22,1,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(100,6,1,4903,-1)
	end
end;
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiVoLamMatTich()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 50 Võ lâm lệnh = 1 Võ Lâm Mật Tịch<enter>",11,
	"Ta đồng ý đổi/doivlmt",
	"Ta sẽ quay lại sau!/no"
	);
end

function doivlmt()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/100
	AskClientForNumber("doivlmt2",0,nVoLamLenh, "50/1: ")
end

function doivlmt2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddItem(6,1,26,1,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(100,6,1,4903,-1)
	end
end;
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiTienDong()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 100 Võ lâm lệnh = 150xu<enter>     <bclr=fire>Đổi ít nhất 100 Võ Lâm lệnh trở lên<color><bclr>",11,
	"Ta đồng ý đổi/doixu",
	"Ta sẽ quay lại sau!/no"
	);
end

function doixu()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/100
	AskClientForNumber("doixu2",0,nVoLamLenh, "100/150: ")
end

function doixu2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddStackItem(150,4,417,1,1,0,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(100,6,1,4903,-1)
	end
end;
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiThuyTinh()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 5 Võ lâm lệnh = 1 Thủy Tinh<enter>",11,
	"Đổi Lục Thủy Tinh/luctt",
	"Đổi Lam Thủy Tinh/lamtt",
	"Đổi Tử Thủy Tinh/tutt",
	"Ta sẽ quay lại sau!/no"
	);
end

function luctt()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/5
	AskClientForNumber("luctt2",0,nVoLamLenh, "5/1")
end

function luctt2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddItem(4,240,1,1,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(5,6,1,4903,-1)
	end
end;

function lamtt()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/5
	AskClientForNumber("lamtt2",0,nVoLamLenh, "5/1")
end

function lamtt2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddItem(4,238,1,1,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(5,6,1,4903,-1)
	end
end;

function tutt()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/5
	AskClientForNumber("tutt2",0,nVoLamLenh, "5/1")
end

function tutt2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddItem(4,239,1,1,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(5,6,1,4903,-1)
	end
end;
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiPhucDuyen()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 5 Võ lâm lệnh = 1 Phúc Duyên Lộ Đại<enter>",11,
	"Đổi Phúc Duyên Lộ Đại/PDLD",
	"Ta sẽ quay lại sau!/no"
	);
end

function PDLD()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/5
	AskClientForNumber("PDLD2",0,nVoLamLenh, "5/1")
end

function PDLD2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddItem(6,1,124,1,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(5,6,1,4903,-1)
	end
end;
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiTinhHongBaoThach()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 5 Võ lâm lệnh = 1 Tinh Hồng Bảo Thạch<enter>",11,
	"Đổi Tinh Hồng Bảo Thạch/THBT",
	"Ta sẽ quay lại sau!/no"
	);
end

function THBT()
	local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1)/5
	AskClientForNumber("THBT2",0,nVoLamLenh, "5/1")
end

function THBT2(n_key)
local nRuong = CalcFreeItemCellCount() 
if n_key > nRuong then
		Talk(1,"","Không đủ rương chứa đồ")
		return 1
	end 
for i=1,n_key do
		ItemIndex = AddItem(4,353,1,1,0,0)
		SetItemBindState(ItemIndex, -2)
		ConsumeEquiproomItem(5,6,1,4903,-1)
	end
end;
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
YDBZ_item_suipian_ID = {6,1,4903}		
YDBZ_tbgolditem = {
	[1]={
			"Bộ trang bị Toại Nhân [Kim]",	
			{"Toại Nhân Xích Huyết Nguyên Vũ Giáp",50,442,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Giảm bớt thời gian động tác sát thương}}45-55<enter>{{Giảm thời gian choáng}}30-50<enter>{{Trị phòng hỏa lớn nhất}}25-30<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},
			{"Toại Nhân Bách Luyện Khôi",50,443,0,0,"<enter>{{Sinh lực lớn nhất}}180-240<enter>{{Hỏa phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},
			{"Toại Nhân Trục Thiên Ngoa",50,445,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Tăng tốc độ di chuyển}}40-50<enter>{{Nội lực lớn nhất}}180-240<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Tăng lôi sát hệ nội công}}80-120"},	
			{"Toái Nhân Kim Lũ Nhuyễn Vi Hộ Uyển",50,446,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Tăng hỏa sát hệ nội công}}80-120"},	
	},
	[2]={
			"Bộ trang bị Phục Hy [Mộc]",	
			{"Phục Hi Hoan ảnh Kịch",50,455,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Tăng tốc độ di chuyển}}40-50<enter>{{Nội lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},	
			{"Phục Hi Vô Lượng Tịch Tà Thủ",50,456,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Tăng sát thương chí mạng}}3-5"},	
			{"Phục Hi Toái Tâm",50,457,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Độc phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Tăng độc sát hệ nội công}}50-60"},	
	},
	[3]={
			"Bộ trang bị Nữ Oa [Thủy]",	
			{"Nữ Oa Hồng Nhan Phát Đái",50,463,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},	
			{"Nữ Oa Lục Nghệ Nghê Thường Thúc Đái",50,464,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Lôi phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Sát thương chuyển thành nội công}}6-10"},	
			{"Nữ Oa Hàn Tương",50,467,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Tăng băng sát hệ nội công}}200-300"},	
	},
	[4]={
			"Bộ trang bị Chúc Dung [Hỏa]",
			{"Chúc Dung Liệt Diệm Nộ Phong Trang",50,472,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Giảm thời gian động tác bị thương}}45-55<enter>{{Giảm thời gian trúng độc}}30-50<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Sát thương chuyển thành nội công}}6-10"},	
			{"Chúc Dung Kinh Chích Bất Diệt Trảo",50,476,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Tăng băng sát hệ nội công}}80-120"},	
			{"Chúc Dung Phá Nhật",50,477,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Hỏa phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Tăng hỏa sát hệ nội công}}200-300"},	
	},
	[5]={
			"Bộ trang bị Thần Nông [Thổ]",	
			{"Thần Nông Tiêu Dương Địa Hoàng Y",50,482,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Giảm thời gian động tác bị thương}}45-55<enter>{{Giảm thời gian choáng}}30-50<enter>{{Phổ phòng lớn nhất}}25-30<enter>{{Phần trăm sát thương vật lý hệ ngoại công}}30-50"},	
			{"Thần Nông Nộ Lôi Đầu Hoàn",50,483,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Lôi phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian đóng băng}}30-50<enter>{{Sát thương chuyển thành nội công}}6-10"},	
			{"Thần Nông Ngự Phong Lữ",50,485,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Tăng tốc độ di chuyển}}40-50<enter>{{Nội lực lớn nhất}}180-240<enter>{{Băng phòng lớn nhất}}25-30<enter>{{Tăng hỏa sát hệ nội công}}80-120"},	
			{"Thần Nông Trảm Nhạc",50,487,0,0,"{{Sinh lực lớn nhất}}180-240<enter>{{Độc phòng lớn nhất}}25-30<enter>{{Nội lực lớn nhất}}180-240<enter>{{Giảm thời gian choáng}}30-50<enter>{{Tăng lôi sát hệ nội công}}200-300"},	
	},
}
function DoiTrangBiViemDe()
	local nlen = getn(YDBZ_tbgolditem)
	local tbfun =  {}
	tbfun[1] = "Xin mời chọn hoàng kim viêm đế!!"
	tbfun[2] = "Ta chỉ ghé ngang thôi./NoChoice"
	for i = nlen,1,-1 do 
		tinsert(tbfun,2,YDBZ_tbgolditem[i][1] .. format("/#YDBZ_golditem_chose(%s)",i) )
	end
	CreateTaskSay(tbfun)
end

function YDBZ_golditem_chose(nchose)
	local nlen = getn(YDBZ_tbgolditem[nchose])
	local tbfun =  {}
	tbfun[1] = format("Xin các hạ hãy chọn 50 Võ Lâm Lệnh = 1 món Hoàng Kim Viêm Đế<color=yellow>%s<color>.",YDBZ_tbgolditem[nchose][1])
	tbfun[2] = "Ta chỉ ghé ngang thôi./NoChoice"
	for i = nlen-1,1,-1 do 
		tinsert(tbfun,2,YDBZ_tbgolditem[nchose][i+1][1] .. format("/#YDBZ_golditem_get(%s,%s)",nchose,i+1) )
	end
	CreateTaskSay(tbfun)	
end

function YDBZ_golditem_get(nchose,ni)
	local nlen = getn(YDBZ_tbgolditem[nchose])
	local tbfun =  {}
	tbfun[1] = format("<dec><npc>Các hạ muốn <color=yellow>%s<color> cần phải có <color=yellow>%s<color> Võ Lâm Lệnh mới có thể đổi được. Các hạ muốn đổi không?<enter>Với Thuộc Tính:%s",YDBZ_tbgolditem[nchose][ni][1],YDBZ_tbgolditem[nchose][ni][2],YDBZ_tbgolditem[nchose][ni][6])
	tbfun[2] = format("Đúng, ta cần đổi/#YDBZ_golditem_getyes(%s,%s)",nchose,ni)
	tbfun[3] = "Ta chỉ ghé ngang thôi./NoChoice"
	CreateTaskSay(tbfun)		
end

function YDBZ_golditem_getyes(nchose,ni)
	local nitemc = YDBZ_tbgolditem[nchose][ni][2]
	local g = YDBZ_item_suipian_ID[1]
	local d = YDBZ_item_suipian_ID[2]
	local p = YDBZ_item_suipian_ID[3]
	local ncount = CalcEquiproomItemCount(g,d,p,-1)
	if ncount < nitemc then
		Say("Các hạ không đủ Võ Lâm Lệnh để đổi trang bị hoàng kim viêm đế này.",0)
		return
	end
	ConsumeEquiproomItem(nitemc, g, d, p, -1)
	local ng = YDBZ_tbgolditem[nchose][ni][3]
	ItemIndex = AddGoldItem(0, ng)
	ITEM_SetExpiredTime(ItemIndex, 4320);
	SetItemBindState(ItemIndex, -2)
	SyncItem(ItemIndex); 
	Msg2Player(format("Các hạ thu được 1 hoàng kim viêm đế - <color=yellow>%s<color>",YDBZ_tbgolditem[nchose][ni][1]))
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiTrangBiDongSat()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 50 Võ lâm lệnh = 1 Trang Bị Động Sát<enter>",11,
	"Động Sát Bạch Ngọc Càn Khôn Bội/ngocboids",
	"Động Sát Bạch Kim Điêu Long Giới/nhan1ds",
	"Động Sát Bạch Kim Tú Phụng Giới/nhan2ds",
	"Động Sát Phỷ Thúy Ngọc Hạng Liên/daychuyends",
	"Ta sẽ quay lại sau!/no"
	);
end

function ngocboids()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>      Tỷ lệ đổi 50 Võ lâm lệnh = 1 Trang Bị Động Sát",11,
	"Ta đồng ý/ngocboids2",
	"Ta sẽ quay lại sau!/no"
	);
end

function ngocboids2()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	if nVoLamLenh > 50 then
		ItemIndex = AddGoldItem(0, 495)
		ITEM_SetExpiredTime(ItemIndex, 4320);
		SetItemBindState(ItemIndex, -2)
		SyncItem(ItemIndex); 
		ConsumeEquiproomItem(50,6,1,4903,-1)
	else
		Talk(1,"","Bạn vẫn chưa đủ Võ Lâm Lệnh, hãy cố gắng thu thập thêm")
		return 1
	end
end

function nhan1ds()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>      Tỷ lệ đổi 50 Võ lâm lệnh = 1 Trang Bị Động Sát",11,
	"Ta đồng ý/nhan1ds2",
	"Ta sẽ quay lại sau!/no"
	);
end

function nhan1ds2()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	if nVoLamLenh > 50 then
		ItemIndex = AddGoldItem(0, 494)
		ITEM_SetExpiredTime(ItemIndex, 4320);
		SetItemBindState(ItemIndex, -2)
		SyncItem(ItemIndex); 
		ConsumeEquiproomItem(50,6,1,4903,-1)
	else
		Talk(1,"","Bạn vẫn chưa đủ Võ Lâm Lệnh, hãy cố gắng thu thập thêm")
		return 1
	end
end

function nhan2ds()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>      Tỷ lệ đổi 50 Võ lâm lệnh = 1 Trang Bị Động Sát",11,
	"Ta đồng ý/nhan2ds2",
	"Ta sẽ quay lại sau!/no"
	);
end

function nhan2ds2()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	if nVoLamLenh > 50 then
		ItemIndex = AddGoldItem(0, 496)
		ITEM_SetExpiredTime(ItemIndex, 4320);
		SetItemBindState(ItemIndex, -2)
		SyncItem(ItemIndex); 
		ConsumeEquiproomItem(50,6,1,4903,-1)
	else
		Talk(1,"","Bạn vẫn chưa đủ Võ Lâm Lệnh, hãy cố gắng thu thập thêm")
		return 1
	end
end

function daychuyends()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>      Tỷ lệ đổi 50 Võ lâm lệnh = 1 Trang Bị Động Sát",11,
	"Ta đồng ý/daychuyends2",
	"Ta sẽ quay lại sau!/no"
	);
end

function daychuyends2()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	if nVoLamLenh > 50 then
		ItemIndex = AddGoldItem(0, 497)
		ITEM_SetExpiredTime(ItemIndex, 4320);
		SetItemBindState(ItemIndex, -2)
		SyncItem(ItemIndex); 
		ConsumeEquiproomItem(50,6,1,4903,-1)
	else
		Talk(1,"","Bạn vẫn chưa đủ Võ Lâm Lệnh, hãy cố gắng thu thập thêm")
		return 1
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DoiBonTieu()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	Describe("Số lượng Võ lâm lệnh hiện có: <color=yellow>: "..nVoLamLenh.."<color><enter>     Tỷ lệ đổi 50 Võ lâm lệnh = 1 Bôn Tiêu<enter>",11,
	"Ta đồng ý/tadongybt",
	"Ta sẽ quay lại sau!/no"
	);
end

function tadongybt()
local nVoLamLenh = CalcEquiproomItemCount(6,1,4903,-1);
	if nVoLamLenh > 50 then
		ItemIndex = AddItem(0,10,6,10,0,0,0)
		ITEM_SetExpiredTime(ItemIndex, 4320);
		SetItemBindState(ItemIndex, -2)
		SyncItem(ItemIndex); 
		ConsumeEquiproomItem(50,6,1,4903,-1)
	else
		Talk(1,"","Bạn vẫn chưa đủ Võ Lâm Lệnh, hãy cố gắng thu thập thêm")
		return 1
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function OnTimer(nNpcIndex,nTimeOut)
    local tab_Chat = {
			"     <pic=115><pic=115><pic=115><bclr=blue><enter>Muốn đổi gì mau tìm ta nè <pic=00>!!!<color><bclr>",
            "     <pic=36><bclr=blue><enter>Chúc các nhân sỹ gặp nhiều may mắn và phát tài...! <bclr>",            
    }
    local ran = random(1,getn(tab_Chat))
    NpcChat(nNpcIndex,tab_Chat[ran])
    local ranTimer = random(10,20)
    SetNpcTimer(nNpcIndex,ranTimer*18)
    SetNpcScript(nNpcIndex,"\\script\\global\\pgaming\\npc\\freepk\\doivatpham.lua") 
end

function Add_Npc_DoiVatPham()
    local tb_npc_hotro = {
        {1588,3230},
    }
    local nMapIndex = SubWorldID2Idx(78)
    for i=1,getn(tb_npc_hotro) do
            local npcID    = (250)
            local npcName = "Đổi Vật Phẩm"
            local npcdialog = AddNpc(npcID,0,nMapIndex,(tb_npc_hotro[i][1])*32,(tb_npc_hotro[i][2])*32,0,npcName,1)
            SetNpcTimer(npcdialog,5*18)
            SetNpcScript(npcdialog,"\\script\\global\\pgaming\\npc\\freepk\\doivatpham.lua")     
    end
end