Include("\\script\\lib\\composeex.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkimmaxopkhoa.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
-----------------------------------------------
TL1 = {"Mộng Long Chính Hồng Tăng Mão","Mộng Long Kim Ti Chính Hồng Cà Sa","Mộng Long Huyền Ti Phát đái","Mộng Long Phật Pháp Huyền Bội","Mộng Long Đạt Ma Tăng hài"}
TL2 = {"Phục Ma Tử Kim Côn","Phục Ma Huyền Hoàng Cà Sa","Phục Ma Ô Kim Nhuyễn Điều","Phục Ma Phật Tâm Nhuyễn Khấu","Phục Ma Phổ Độ Tăng hài"}
TL3 = {"Tứ Không Giáng Ma Giới đao","Tứ Không Tử Kim Cà Sa","Tứ Không Hộ pháp Yêu đái","Tứ Không Nhuyễn Bì Hộ Uyển","Tứ Không Giới Luật Pháp giới"}

TV1 = {"Hám Thiên Kim Hoàn Đại Nhãn Thần Chùy","Hám Thiên Vũ Thần Tương Kim Giáp","Hám Thiên Uy Vũ Thúc yêu đái","Hám Thiên Hổ đầu Khẩn Thúc Uyển","Hám Thiên Thừa Long Chiến Ngoa"}
TV2 = {"Kế Nghiệp Bôn Lôi Toàn Long thương","Kế Nghiệp Huyền Vũ Hoàng Kim Khải","Kế Nghiệp Bạch Hổ Vô Song khấu","Kế Nghiệp HỏaVân Kỳ Lân Thủ ","Kế Nghiệp Chu Tước Lăng Vân Ngoa"}
TV3 = {"Ngự Long Lượng Ngân Bảo đao","Ngự Long Chiến Thần Phi Quải giáp","Ngự Long Thiên Môn Thúc Yêu hoàn","Ngự Long Tấn Phong Hộ yển","Ngự Long Tuyệt Mệnh Chỉ hoàn"}

NM1 = {"Vô Gian ỷ Thiên Kiếm","Vô Gian Thanh Phong Truy Y","Vô Gian Phất Vân Ti đái","Vô Gian Cầm Vận Hộ Uyển","Vô Gian Bạch Ngọc Bàn Chỉ "}
NM2 = {"Vô Ma Ma Ni quán","Vô Ma Tử Khâm Cà Sa","Vô Ma Băng Tinh Chỉ Hoàn","Vô Ma Tẩy Tượng Ngọc Khấu ","Vô Ma Hồng Truy Nhuyễn Tháp hài"}
NM3 = {"Vô Trần Ngọc Nữ Tố Tâm quán","Vô Trần Thanh Tâm Hướng Thiện Châu","Vô Trần Từ Bi Ngọc Ban Chỉ ","Vô Trần Phật Tâm Từ Hữu Yêu Phối","Vô Trần Phật Quang Chỉ Hoàn"}

TY1 = {"Tê Hoàng Phụng Nghi đao","Tê Hoàng Tuệ Tâm Khinh Sa Y","Tê Hoàng Phong Tuyết Bạch Vân Thúc Đái","Tê Hoàng Băng Tung Cẩm uyển","Tê Hoàng Thúy Ngọc Chỉ Hoàn"}
TY2 = {"Bích Hải Uyên Ương Liên Hoàn đao","Bích Hải Hoàn Châu Vũ Liên","Bích Hải Hồng Linh Kim Ti đái","Bích Hải Hồng Lăng Ba","Bích Hải Khiên Tế Chỉ hoàn"}

ND1 = {"U Lung Kim Xà Phát đái","U Lung Xích Yết Mật trang","U Lung Thanh Ngô Triền yêu","U Lung Ngân Thềm Hộ Uyển","U Lung Mặc Thù Nhuyễn Lý "}
ND2 = {"Minh ảo Tà Sát Độc Nhận","Minh ảo U Độc ám Y","Minh ảo Độc Yết Chỉ Hoàn","Minh ảo Hủ Cốt Hộ uyển","Minh ảo Song Hoàn Xà Hài"}
ND3 = {"Chú Phược Phá giáp đầu hoàn","Chú Phược Diệt Lôi Cảnh Phù ","Chú Phược U ảo Chỉ Hoàn","Chú Phược Xuyên Tâm Độc Uyển","Chú Phược Băng Hỏa Thực Cốt Ngoa"}

DM1 = {"Băng Hàn Đơn Chỉ Phi Đao","Băng Hàn Huyền Y Thúc Giáp","Băng Hàn Tâm Tiễn Yêu Khấu","Băng Hàn Huyền Thiên Băng Hỏa Bội","Băng Hàn Nguyệt ảnh Ngoa"}
DM2 = {"Thiên Quang Hoa Vũ Mạn Thiên","Thiên Quang Định Tâm Ngưng Thần Phù ","Thiên Quang Sâm La Thúc Đái","Thiên Quang Song Bạo Hàn Thiết Trạc","Thiên Quang Thúc Thiên Phược Địa Hoàn"}
DM3 = {"Sâm Hoang Phi Tinh Đoạt Hồn","Sâm Hoang KimTiền Liên Hoàn Giáp","Sâm Hoang Hồn Giảo Yêu Thúc","Sâm Hoang Huyền Thiết Tương Ngọc Bội","Sâm Hoang Tinh Vẫn Phi Lý "}
DM4 = {"Địa Phách Ngũ hành Liên Hoàn Quán","Địa Phách Hắc Diệm Xung Thiên Liên","Địa Phách Tích Lịch Lôi Hỏa Giới","Địa Phách Khấu Tâm trạc","Địa Phách Địa Hành Thiên Lý Ngoa"}

CB1 = {"Đồng Cừu Phi Long Đầu hoàn","Đồng Cừu Giáng Long Cái Y","Đồng Cừu Tiềm Long Yêu Đái","Đồng Cừu Kháng Long Hộ Uyển","Đồng Cừu Kiến Long Ban Chỉ "}
CB2 = {"Địch Khái Lục Ngọc Trượng","Địch Khái Cửu Đại Cái Y","Địch Khái Triền Mãng yêu đái","Địch Khái Cẩu Tích Bì Hộ uyển","Địch Khái Thảo Gian Thạch giới"}

TN1 = {"Ma Sát Quỷ Cốc U Minh Thương","Ma Sát Tàn Dương ảnh Huyết Giáp","Ma Sát Xích Ký Tỏa Yêu Khấu","Ma Sát Cử Hỏa Liêu Thiên uyển","Ma Sát Vân Long Thổ Châu giới"}
TN2 = {"Ma Hoàng Kim Giáp Khôi","Ma Hoàng án Xuất Hổ Hạng Khuyên","Ma Hoàng Khê Cốc Thúc yêu đái","Ma Hoàng Huyết Y Thú Trạc","Ma Hoàng Đăng Đạp Ngoa"}
TN3 = {"Ma Thị Liệt Diệm Quán Miện","Ma Thị Lệ Ma Phệ Tâm Liên","Ma Thị Nghiệp Hỏa U Minh Giới","Ma Thị Huyết Ngọc Thất Sát Bội","Ma Thị sơn  Hải Phi Hồng Lý "}

VD1 = {"Lăng Nhạc Thái Cực Kiếm","Lăng Nhạc Vô Ngã đạo bào","Lăng Nhạc Nộ Lôi Giới","Lăng Nhạc Vô Cực Huyền Ngọc Bội","Lăng Nhạc Thiên Địa Huyền Hoàng giới"}
VD2 = {"Cập Phong Chân Vũ Kiếm","Cập Phong Tam Thanh Phù ","Cập Phong Huyền Ti Tam Đoạn cẩm","Cập Phong Thúy Ngọc Huyền Hoàng Bội","Cập Phong Thanh Tùng Pháp giới"}

CL1 = {"Sương Tinh Thiên Niên Hàn Thiết","Sương Tinh Ngạo Sương đạo bào","Sương Tinh Thanh Phong Lũ đái","Sương Tinh Thiên Tinh Băng Tinh thủ ","Sương Tinh Phong Bạo chỉ hoàn"}
CL2 = {"Lôi Khung Hàn Tung Băng Bạch quan","Lôi Khung Thiên Địa Hộ phù ","Lôi Khung Phong Lôi Thanh Cẩm đái","Lôi Khung Linh Ngọc Uẩn Lôi","Lôi Khung Cửu Thiên Dẫn Lôi giới"}
CL3 = {"Vụ ảo Bắc Minh Đạo quán","Vụ ảo Ki Bán phù chú ","Vụ ảo Thúc Tâm chỉ hoàn","Vụ ảo Thanh ảnh Huyền Ngọc Bội","Vụ ảo Tung Phong Tuyết ảnh ngoa"}
---------------------------------
function main() 
dofile("script/global/pgaming/npc/freepk/chuyendoitrangbihkmp.lua")
	local tbOpt = {
		{"Đổi Set Hoàng Kim Môn Phái Tùy Chọn",DoiTrangBiHKMP},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi Muốn Đổi Set Trang Bị Hoàng Kim Mốn Phái không?<color>", tbOpt)
end

function main()
dofile("script/global/pgaming/npc/freepk/chuyendoitrangbihkmp.lua")
	local tbOpt = {
		{"Thiếu Lâm Quyền",TLQuyen},
		{"Thiếu Lâm Bổng",TLCon},
		{"Thiếu Lâm Đao",TLDao},
		{"Thiên Vương Chùy",TVChuy},
		{"Thiên Vương Thương",TVThuong},
		{"Thiên Vương Đao",TVDao},
		{"Nga My Kiếm",NMKiem},
		{"Nga My Chưởng",NMChuong},
		{"Nga My Buff",NMBuff},
		{"Trang Sau",main2},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Đặt vào Set Môn phái ngươi muốn đổi sang phái khác<color>", tbOpt)
end

function main2()
	local tbOpt = {
		{"Thúy Yên Đao",TYDao},
		{"Thúy Yên Song Đao",TYSongDao},
		{"Ngủ Độc Chưởng",NDChuong},
		{"Ngủ Độc Đao",NDDao},
		{"Ngủ Độc Bùa",NDBua},
		{"Đường Môn Phi Đao",DMPhiDao},
		{"Đường Môn Tụ Tiễn",DMTuTien},
		{"Đường Môn Phi Tiêu",DMPhiTieu},
		{"Đường Môn Bẫy",DMBay},
		{"Trang Sau",main3},
		{"Trang Trước",main},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Đặt vào Set Môn phái ngươi muốn đổi sang phái khác<color>", tbOpt)
end

function main3()
	local tbOpt = {
		{"Cái Bang Rồng",CBRong},
		{"Cái Bang Bổng",CBBong},
		{"Thiên Nhẫn Kích",TNKich},
		{"Thiên Nhẫn Đao",TNDao},
		{"Thiên Nhẫn Bùa",TNBua},
		{"Võ Đang Quyền",VDQuyen},
		{"Võ Đang Kiếm",VDKiem},
		{"Côn Lôn Đao",CLDao},
		{"Côn Lôn Kiếm",CLKiem},
		{"Côn Lôn Bùa",CLBua},
		{"Trang Trước",main2},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Đặt vào Set Môn phái ngươi muốn đổi sang phái khác<color>", tbOpt)
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TLQuyen()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TLQuyen_1", "onCancel",1 );
end

function TLQuyen_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TL1) do
				if szName == %TL1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TLCon()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TLCon_1", "onCancel",1 );
end

function TLCon_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TL2) do
				if szName == %TL2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TLDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TLDao_1", "onCancel",1 );
end

function TLDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TL3) do
				if szName == %TL3[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TVChuy()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TVChuy_1", "onCancel",1 );
end

function TVChuy_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TV1) do
				if szName == %TV1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TVThuong()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TVThuong_1", "onCancel",1 );
end

function TVThuong_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TV2) do
				if szName == %TV2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TVDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TVDao_1", "onCancel",1 );
end

function TVDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TV3) do
				if szName == %TV3[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function NMKiem()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "NMKiem_1", "onCancel",1 );
end

function NMKiem_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%NM1) do
				if szName == %NM1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function NMChuong()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "NMChuong_1", "onCancel",1 );
end

function NMChuong_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%NM2) do
				if szName == %NM2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function NMBuff()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "NMBuff_1", "onCancel",1 );
end

function NMBuff_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%NM3) do
				if szName == %NM3[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TYDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TYDao_1", "onCancel",1 );
end

function TYDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TY1) do
				if szName == %TY1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TYSongDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TYSongDao_1", "onCancel",1 );
end

function TYSongDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TY2) do
				if szName == %TY2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function NDChuong()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "NDChuong_1", "onCancel",1 );
end

function NDChuong_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%ND1) do
				if szName == %ND1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function NDDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "NDDao_1", "onCancel",1 );
end

function NDDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%ND2) do
				if szName == %ND2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function NDBua()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "NDBua_1", "onCancel",1 );
end

function NDBua_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%ND3) do
				if szName == %ND3[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DMPhiDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "DMPhiDao_1", "onCancel",1 );
end

function DMPhiDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%DM1) do
				if szName == %DM1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DMTuTien()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "DMTuTien_1", "onCancel",1 );
end

function DMTuTien_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%DM2) do
				if szName == %DM2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DMPhiTieu()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "DMPhiTieu_1", "onCancel",1 );
end

function DMPhiTieu_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%DM3) do
				if szName == %DM3[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function DMBay()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "DMBay_1", "onCancel",1 );
end

function DMBay_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%DM4) do
				if szName == %DM4[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function CBRong()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "CBRong_1", "onCancel",1 );
end

function CBRong_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%CB1) do
				if szName == %CB1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function CBBong()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "CBBong_1", "onCancel",1 );
end

function CBBong_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%CB2) do
				if szName == %CB2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TNKich()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TNKich_1", "onCancel",1 );
end

function TNKich_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TN1) do
				if szName == %TN1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TNDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TNDao_1", "onCancel",1 );
end

function TNDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TN2) do
				if szName == %TN2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TNBua()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "TNBua_1", "onCancel",1 );
end

function TNBua_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%TN3) do
				if szName == %TN3[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function VDQuyen()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "VDQuyen_1", "onCancel",1 );
end

function VDQuyen_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%VD1) do
				if szName == %VD1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function VDKiem()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "VDKiem_1", "onCancel",1 );
end

function VDKiem_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%VD2) do
				if szName == %VD2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function CLDao()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "CLDao_1", "onCancel",1 );
end

function CLDao_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%CL1) do
				if szName == %CL1[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function CLKiem()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "CLKiem_1", "onCancel",1 );
end

function CLKiem_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%CL2) do
				if szName == %CL2[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function CLBua()
	GiveItemUI( "Đổi Set HKMP Khác", "Bạn cần chuẩn bị 1 Set Trang Bị HKMP và "..TienDongChuyenTrangBi.." tiền đồng, thì có thể đổi được 1 Set Hoàng Kim Môn phái tùy chọn khác.", "CLBua_1", "onCancel",1 );
end

function CLBua_1( nCount )
	countvk = 0
	if nCount ~= 5 then						
		Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
		return 0
	else
		for i = 1, nCount do
			local nItemIndex = GetGiveItemUnit(i)
			szName = GetItemName(nItemIndex)
			for i=1, getn(%CL3) do
				if szName == %CL3[i] then
					countvk = countvk + 1
				end
			end
		end
		if countvk ~= 5 then
				Say("Xin kiểm tra kỹ, trang bị bạn đưa ta không phù hợp yêu cầu!",0)
				return 0
		end
		if CalcFreeItemCellCount() < 10 then
			Say("Hãy chắc chắn rằng bạn có đủ chỗ trống trong hành trang.",0)
			return 0
		end
		if (CalcEquiproomItemCount(4, 417, 1, 1)>=TienDongChuyenTrangBi) then
			for i = 1, nCount do		
				nItemIndex = GetGiveItemUnit( i )
				k = RemoveItemByIndex( nItemIndex )
				if ( k ~= 1 ) then
					Say("Chuyện gì vậy, sao ngươi có thể gạt ta?",0)
					return 0
				end		
			end
			ConsumeEquiproomItem(TienDongChuyenTrangBi, 4, 417, 1, 1)
			TRANGBIHOANGKIMMAXKHOA()
			Msg2Player("Chúc Mừng "..GetName().." Đổi trang bị Thành Công")
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự người có đủ "..TienDongChuyenTrangBi.." Tiền Đồng không?", 0);
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function OnTimer(nNpcIndex,nTimeOut)
    local tab_Chat = {
        "     <pic=41><bclr=fire><enter>Cảm thấy chán trang bị môn phái trên người hãy đến với ta<bclr>",
            "     <pic=36><bclr=blue><enter>Chúc các nhân sỹ gặp nhiều may mắn và phát tài...! <bclr>",
            "     <pic=115><pic=115><pic=115><bclr=blue><enter>Muốn thay đổi trang bị thì hãy tìm ta!!!<color><bclr>",
    }
    local ran = random(1,getn(tab_Chat))
    NpcChat(nNpcIndex,tab_Chat[ran])
    local ranTimer = random(10,20)
    SetNpcTimer(nNpcIndex,ranTimer*18)
    SetNpcScript(nNpcIndex,"\\script\\global\\pgaming\\npc\\freepk\\chuyendoitrangbihkmp.lua") 
end

function Add_Npc_ChuyenDoiTrangBiHKMP()
    local tb_npc_hotro = {
        {1579,3222},
    }
    local nMapIndex = SubWorldID2Idx(78)
    for i=1,getn(tb_npc_hotro) do
            local npcID    = (198)
            local npcName = "Chuyền Đổi Trang Bị HKMP"
            local npcdialog = AddNpc(npcID,0,nMapIndex,(tb_npc_hotro[i][1])*32,(tb_npc_hotro[i][2])*32,0,npcName,1)
            SetNpcTimer(npcdialog,5*18)
            SetNpcScript(npcdialog,"\\script\\global\\pgaming\\npc\\freepk\\chuyendoitrangbihkmp.lua")     
    end
end