Include("\\script\\dailogsys\\dailogsay.lua")
--Include("\\script\\00ff\\funclibex.lua")
tbItem = {
	{"Đồng Hạng Liên",0,4,0,1},
	{"Ngân Hạng Liên",0,4,0,2},
	{"Kim Hạng Liên",0,4,0,3},
	{"Bạch Kim Hạng Liên",0,4,0,4},
	{"Ngọc Châu Hạng Liên",0,4,0,5},
	{"Lục Tùng Thạch Hạng Liên",0,4,0,6},
	{"Thủy Tinh Hạng Liên ",0,4,0,7},
	{"Khổng Tước Thạch Hạng Liên",0,4,0,8},
	{"Trân Châu Hạng Liên",0,4,0,9},
	{"Toàn Thạch Hạng Liên",0,4,0,10},
	{"Lục Tùng Thạch Hộ Thân phù ",0,4,1,1},
	{"San Hô Hộ Thân phù ",0,4,1,2},
	{"Miêu Nhãn Hộ Thân phù ",0,4,1,3},
	{"Hổ Tình Hộ Thân phù ",0,4,1,4},
	{"Thủy Tinh Hộ Thân phù ",0,4,1,5},
	{"Hổ Phách Hộ Thân phù ",0,4,1,6},
	{"Bạch Phỉ Thúy Hộ Thân phù ",0,4,1,7},
	{"Hồng Phỉ Thúy Hộ Thân phù ",0,4,1,8},
	{"Tử Phỉ Thúy Hộ Thân phù ",0,4,1,9},
	{"Lục Phỉ Thúy Hộ Thân phù ",0,4,1,10},
	
	{"Hoàng Ngọc Giới Chỉ",0,3,0,1},
	{"Cảm Lãm Thạch Giới Chỉ",0,3,0,2},
	{"Phù Dung Thạch Giới Chỉ",0,3,0,3},
	{"Phỉ Thúy Giới Chỉ",0,3,0,4},
	{"Thúy Lựu Thạch Giới Chỉ",0,3,0,5},
	{"Tổ Mẫu Lục Giới Chỉ",0,3,0,6},
	{"Hải Lam Bảo Thạch Giới Chỉ",0,3,0,7},
	{"Hồng Bảo Thạch Giới Chỉ",0,3,0,8},
	{"Lam Bảo Thạch Giới Chỉ",0,3,0,9},
	{"Toàn Thạch Giới Chỉ",0,3,0,10},


	{"Huân Y Hương Nang",0,9,0,1},
	{"Mạt Lị Hương Nang",0,9,0,2},
	{"Nhũ Hương Hương Nang",0,9,0,3},
	{"Lan Hoa Hương Nang",0,9,0,4},
	{"Hợp Hoan Hương Nang",0,9,0,5},
	{"Tử Tô Hương Nang",0,9,0,6},
	{"Trầm Đàn Hương Nang",0,9,0,7},
	{"Tiên Xạ Hương Nang",0,9,0,8},
	{"Già Nam Hương Nang",0,9,0,9},
	{"Long Tiên Hương Nang",0,9,0,10},
	{"Du Diên Ngọc Bội ",0,9,1,1},
	{"Kinh Bạch Ngọc Bội ",0,9,1,2},
	{"Đào Hoa Ngọc Bội ",0,9,1,3},
	{"Mai Hoa  Ngọc Bội ",0,9,1,4},
	{"Ngũ Sắc Ngọc Bội ",0,9,1,5},
	{"Thanh Ngọc Ngọc Bội ",0,9,1,6},
	{"Bích Ngọc Ngọc Bội ",0,9,1,7},
	{"Mặc Ngọc Ngọc Bội ",0,9,1,8},
	{"Hoàng Ngọc Ngọc Bội ",0,9,1,9},
	{"Dương Chi Bạch Ngọc",0,9,1,10},

}
tbOpItem = {
	{"Sinh lực",1,99,85,200},
	{"Nội lực",1,99,89,200},
	{"Thể lực",1,99,93,200},
	--{"Phục hồi sinh lực",1,99,88,6},
	--{"Phục hồi thể lực",1,99,96,9},
	--{"Kháng tất cả",1,99,114,20},
	{"Kháng độc (Kim)",0,0,101,25},
	{"Kháng băng (Thổ)",0,4,105,25},
	{"Kháng hỏa (Thủy)",0,2,102,25},
	{"Kháng lôi (Mộc)",0,1,103,30},
	{"Thời gian choáng (Thủy)",0,2,110,40},
	{"Thời gian làm chậm (Hỏa)",0,3,106,40},
	{"Thời gian trúng độc (Thổ)",0,4,108,40},
	{"Thân pháp (Hỏa)",0,3,98,20},
	{"Sức mạnh (Kim)",0,0,97,20},
	{"Sinh khí (Thủy)",0,2,99,20},
}
tbBuyMagic = {
	--{"OptionName",a,b,c,d,e},
	--OptionName : Tên option, tên nào c?ng được chỉ để hiển th~ thôi
	--a : 0 - Option ẩn 1-Option hiện
	--b : Ngũ hành, 0-Kim 1-Mộc 2-Thủy 3-Hỏa 4-Thổ 99-Không Ngũ hành
	--c : ID Option trong magicóttriblevel hoặc magicóttriblevel_index
	--d : Là MAGATTRLVL_END trong magicóttriblevel_index
	--f : 5-Option chỉ có giầy 2-Chỉ có áo 99-Loại gì c?ng có
	{"Tốc độ di chuyển (Giầy)",1,99,111,70,{5}}, --Chỉ giầy mới có
	{"Phản đòn vật lu (áo)",1,99,117,80,{2}}, --áo
	{"Thời gian phục hồi (áo)",1,99,113,90,{2}}, --chỉ áo
	{"Sinh lực",1,99,85,150,{2,5,6,7,8}},
	{"Nội lực",1,99,89,160,{2,5,6,7,8}},
	{"Phục hồi sinh lực",1,99,88,180,{2,5,6,7,8}},
	{"Chuyển haa sát thương thành nội lực (Kim)",0,0,134,270,{2,5,6,7,8}},
	{"Phòng thủ vật lu (Hỏa)",0,3,104,280,{2,5,6,7,8}},
	{"Kháng độc (Kim)",0,0,101,290,{2,5,6,7,8}},
	{"Kháng băng (Thổ)",0,4,105,300,{2,5,6,7,8}},
	{"Kháng hỏa (Thủy)",0,2,102,310,{2,5,6,7,8}},
	{"Kháng lôi (Mộc)",0,1,103,320,{2,5,6,7,8}},
	{"Thời gian choáng (Thủy)",0,2,110,340,{2,5,6,7,8}},
	{"Thời gian làm chậm (Hỏa)",0,3,106,360,{2,5,6,7,8}},
	{"Thân pháp (Hỏa)",0,3,98,370,{2,5,6,7,8}},
	{"Thời gian trúng độc (Thổ)",0,4,108,380,{2,5,6,7,8}},
}

function TrangBiXanhOf1DongTuyChon()
dofile("script/global/pgaming/trangbixanh/tuychontrangbixanh.lua")
	local tb = {
	"<dec>Các hạ cần nhận gì?",
	}
	tinsert(tb,"Dây chuyền./#Item(4)") 
	tinsert(tb,"Ngọc bội./#Item(9)")
	tinsert(tb,"Nhẫn./#Item(3)")
	--Số 4 hay 9 hay 3 ở đây là ParticularType của Dây chuyền ngọc bội hay nhẫn xem bảng tbItem sẽ hiểu.
	tinsert(tb,"Quay lại.")
	tinsert(tb,"Thoát./Quit")
	CreateTaskSay(tb)
end

function Item(nType)
	if nType ~= 3 then --ko phai nhan
		local tb = {
		"<dec>Hãy lựa chọn giới tính trang bị",
		}
		tinsert(tb,"Nam./#Item1("..nType..",1)")
		tinsert(tb,"Nữ./#Item1("..nType..",0)")
		tinsert(tb,"Quay lại.")
		tinsert(tb,"Thoát./Quit")
		CreateTaskSay(tb)
	else
		local tb = {
		"<dec>Chọn lấy loại nhẫn",
		}
		tinsert(tb,"Để ta chọn nhẫn./#Item1("..nType..",0)")
		tinsert(tb,"Quay lại.")
		tinsert(tb,"Thoát./Quit")
		CreateTaskSay(tb)
	end
end
function Item1(nType,nSex) --2 tham số: Loại item(Dây hay nhẫn hay ngọc) - Giới tính
--Bước này hiện lên các loại to cấp 1 đOn 10 để lựa chọn
	local tb = {
	"<dec>Hãy lựa chọn loại ngươi cần.",
	}
	for i=1,getn(tbItem) do
		if tbItem[i][3] == nType then
			if nType ~= 3 then --Không phải là nhẫn
				if tbItem[i][4] == nSex then
					tinsert(tb,tbItem[i][1].."/#Item2("..nType..","..nSex..","..tbItem[i][5]..")")
				end
			else --Nhẫn
				tinsert(tb,tbItem[i][1].."/#Item2("..nType..",0,"..tbItem[i][5]..")")
			end
		end
	end
	tinsert(tb,"Quay lại.")
	tinsert(tb,"Thoát./Quit")
	CreateTaskSay(tb)
end
function Item2(nType,nSex,nLevel) --truy?n được 3 tham số là DC(Ngọc bội hay nhẫn) - Giới tính - Level
--ở bước này cho chọn Hệ
	local tb = {
	"<dec>Hãy lựa chọn Ngũ hành cho trang bị",
	}
	tinsert(tb,"Kim./#Item3("..nType..","..nSex..","..nLevel..",0)")
	tinsert(tb,"Mộc./#Item3("..nType..","..nSex..","..nLevel..",1)")
	tinsert(tb,"Thủy./#Item3("..nType..","..nSex..","..nLevel..",2)")
	tinsert(tb,"Hỏa./#Item3("..nType..","..nSex..","..nLevel..",3)")
	tinsert(tb,"Thổ./#Item3("..nType..","..nSex..","..nLevel..",4)")
	tinsert(tb,"Quay lại.")
	tinsert(tb,"Thoát./Quit")
	CreateTaskSay(tb)
end
function Item3(nType,nSex,nLevel,nSeries) --truy?n được 4 tham số Loại (Ngọc bội, dây chuyền, nhẫn) - Giới tính - Level - Ngũ Hành
--Bước này cho chọn thuộc tính
	local tb = {
	"<dec>Hãy lựa chọn loại ngươi cần.",
	}
	tinsert(tb,"Hãy cho ta chọn thuộc tính [Hiện] của trang bị/#Item4("..nType..","..nSex..","..nLevel..","..nSeries..",1)") --hiện là 1
	tinsert(tb,"Hãy cho ta chọn thuộc tính [Ân] của trang bị/#Item4("..nType..","..nSex..","..nLevel..","..nSeries..",0)") --ẩn là 0
	tinsert(tb,"Quay lại.")
	tinsert(tb,"Thoát./Quit")
	CreateTaskSay(tb)
end

function Item4(nType,nSex,nLevel,nSeries,OptionType) --5 tham số Loại(Ngọc bội, dây chuyền, nhẫn) - Giới tính - Level - Ngũ hành - V~ trU (Dòng ẩn hay hiện)
	--OptionType = 1 : Hiện
	--OptionType = 0 : ẩn
	local tb = {
	"<dec>Hãy lựa chọn thuộc tính cho trang bị. Sau đa nhập vào giá trị đầu và cuối của giá trị thuộc tính",
	}
	if OptionType == 1 then --tức là dòng hiện
		for i=1,getn(tbOpItem) do
			if tbOpItem[i][2] == OptionType then --Option hiện
				tinsert(tb,tbOpItem[i][1].."/#Item5("..nType..","..nSex..","..nLevel..","..nSeries..","..tbOpItem[i][4]..","..tbOpItem[i][5]..","..OptionType..")")
				--tbOpItem[i][4] : ID của Option
				--tbOpItem[i][1]: Tên của Option
				--tbOpItem[i][5]; giá trị max của option
			end
		end
	else --Lúc này OptionType = 0 (Dòng ẩn)
		for i=1,getn(tbOpItem) do
			if tbOpItem[i][2] == OptionType then --Option ẩn
				if tbOpItem[i][3] == nSeries then
					tinsert(tb,tbOpItem[i][1].."/#Item5("..nType..","..nSex..","..nLevel..","..nSeries..","..tbOpItem[i][4]..","..tbOpItem[i][5]..","..OptionType..")")
				end
			end
		end
	end
	tinsert(tb,"Quay lại.")
	tinsert(tb,"Thoát./Quit")
	CreateTaskSay(tb)
end
function Item5(nType,nSex,nLevel,nSeries,IDOp,MaxOpValue,OptionT)
	GioiTinh = nSex
	LoaiTrangBi = nType
	Level = nLevel
	Series = nSeries
	ThuocTinh = IDOp
	MaxOp = MaxOpValue
	ViTriThuocTinh = OptionT --Dòng ẩn hay dòng hiện
	local tb = {
	"<dec>Hãy nhập vào giá trị đầu và giá trị cuối của thuộc tính mà ngươi muốn có trên trang bị của ngươi. Trang bị nhận được sẽ có thuộc tính cần thiết nằm trong khoảng giữa giá trị đầu và giá trị cuối",
	}
	tinsert(tb,"Nhập giá trị đầu và cuối./DayChuyen6_GTD")
	tinsert(tb,"Quay lại.")
	tinsert(tb,"Thoát./Quit")
	CreateTaskSay(tb)
end
function DayChuyen6_GTD()
	AskClientForNumber("DayChuyen6_GTC", 1, MaxOp, "giá trị đầu");
end
function DayChuyen6_GTC(ValueGTD)
	GTD = ValueGTD
	AskClientForNumber("DayChuyen7", 1, MaxOp, "giá trị cuối");
end
function DayChuyen7(ValueGTC)
	GTC = ValueGTC
	local IDOption, p1
	if ViTriThuocTinh == 1 then --Dòng hiện
		while	IDOption~=ThuocTinh or p1> GTC or p1<GTD do
			local Item = AddItem(0,LoaiTrangBi,GioiTinh,Level,Series,100,10)
			IDOption, p1 = GetItemMagicattrib(Item,1) --Lấy thông tin của thuộc tính dòng 1. ID thuộc tính và giá trị thuộc tính
			--p1 : GUa trị của Option magictype1. VU dụ Option là máu thì p1 là bao nhiêu máu
			if IDOption ~= ThuocTinh or p1> GTC or p1<GTD then
				RemoveItemByIndex(Item)
			end
		end
	else
		while	IDOption~=ThuocTinh or p1> GTC or p1<GTD do
			local Item = AddItem(0,LoaiTrangBi,GioiTinh,Level,Series,100,10)
			IDOption, p1 = GetItemMagicattrib(Item,2) --Lấy thông tin dòng 2
			if IDOption ~= ThuocTinh or p1> GTC or p1<GTD then
				RemoveItemByIndex(Item)
			end
		end
	end
end