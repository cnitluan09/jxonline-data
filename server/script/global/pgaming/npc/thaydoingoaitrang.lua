Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\changefeature\\equip_tryon.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\extpoint.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
tbFeatureNpc = {}

function tbFeatureNpc:SelectType()
	local szTitle = "Xin hãy chọn vị trí"
	
	
	local tbOpt = {}
	
	for key , value in tbEquipTryOn.tbTemplate do
		tinsert(tbOpt, {key, value.DailogMenu, {value, 1}})
	end
	
	tinsert(tbOpt, {"Trở lại", self.Dialog, {self}})
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	
	CreateNewSayEx(szTitle, tbOpt)
end
	
function tbFeatureNpc:Dialog()
	local nMoney = CalcEquiproomItemCount(4,417,1,-1);
	if (nMoney <= 0) then
		Talk(1, "", "Trên người các hạ không có Tiền Đồng, chắc các hạ đang trêu chọc ta phải không?")
	return 1
	end
	local szTitle = "Ngài có muốn thay đổi ngoại trang không?"
	local tbOpt = 
	{
		{"Xem và thay đổi ngoại hình trang bị", self.SelectType, {self}},
		--{"Thay đổi ngoại hình trang bị ưng ý nhất cho trang bị", self.InjectToItem, {self}},
		{"Trở về ngoại hình ban đầu", self.RestoreItem, {self}},
		{"Xóa hiệu ứng hiện tại", RestoreOwnFeature},
		--{"Làm thế nào để thay đổi ngoại hình trang bị",  self.Explain, {self}},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function tbFeatureNpc:Dialog2()
	local nMoney = CalcEquiproomItemCount(4,417,1,-1);
	if (nMoney <= 0) then
		Talk(1, "", "Trên người các hạ không có Tiền Đồng, chắc các hạ đang trêu chọc ta phải không?")
	return 1
	end
	local szTitle = "Ngài có muốn thay đổi ngoại trang không?"
	local tbOpt = 
	{
		{"Xem và thay đổi ngoại hình trang bị", self.SelectType, {self}},
		--{"Thay đổi ngoại hình trang bị ưng ý nhất cho trang bị", self.InjectToItem, {self}},
		{"Trở về ngoại hình ban đầu", self.RestoreItem, {self}},
		{"Xóa hiệu ứng hiện tại", RestoreOwnFeature},
		--{"Làm thế nào để thay đổi ngoại hình trang bị",  self.Explain, {self}},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)

end

function tbFeatureNpc:Explain()
	local szTitle = "Bổn tiệm có thể tạo ra 'ngoại hình trang bị' theo như ý muốn, thu thập đủ nguyên liệu cần thiết như tinh luyện thạch và trang bị cần thay đổi đem đến cho lão phu thì ta sẽ giúp ngươi thay đổi ngoại hình trang bị như ý muốn. Nên nhớ ta chỉ giúp ngươi thay đổi ngoại hình trang bị mà không thay đổi độ mạnh yếu của trang bị đâu nhé."
	local tbOpt = 
	{
		{"Trở lại", self.Dialog, {self}},
		{"Kết thúc đối thoại"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function tbFeatureNpc:InjectToItem()
	local szTitle = "Xin hãy chọn vị trí"
	
	
	local tbOpt = {}
	
	for key , value in tbEquipTryOn.tbTemplate do
		tinsert(tbOpt, {key, value.AskFeatureNo, {value}})
	end
	
	tinsert(tbOpt, {"Trở lại", self.Dialog, {self}})
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	
	CreateNewSayEx(szTitle, tbOpt)
end

function tbFeatureNpc:RestoreItem()
	local szTitle = "Xin hãy chọn vị trí của trang bị hiện tại"
	
	
	local tbOpt = {}
	
	for key , value in tbEquipTryOn.tbTemplate do
		tinsert(tbOpt, {key, value.GiveEquip2, {value}})
	end
	
	tinsert(tbOpt, {"Trở lại", self.Dialog, {self}})
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	
	CreateNewSayEx(szTitle, tbOpt)
end

function main()
	dofile("script/global/pgaming/item/lunglinhhap.lua")
if GetSex() == 1 then
	 tbFeatureNpc:Dialog2()
	 else
	 tbFeatureNpc:Dialog()	 
end
return 1
end
------------------------------
function xemtruocngoaitrangnu()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"Nón", nonnu},	
		{"áo", aonu},
		--{"Vũ Khí", vukhi},	
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function nonnu()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"1. Thích Ni Mão", thichnico},
		{"2. Thiên Thanh Mão", thienthanhmao},
		{"3. Xích ảnh phát Quán", xichphatquan},
		{"4. BìTrụ", botro},
		{"5. Thú Cốt Trâm", thucottram},
		{"Trang Kế", trangkenonnu2},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thichnico()
local szTitle =  NONNU_001.."Loại mũ các ni cô thường đội.."
		local tbOpt =
	{
		{"Trở về",nonnu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thienthanhmao()
local szTitle =  NONNU_002.."Loại mũ màu xanh của Phật gia, thanh thoát cao quý."
		local tbOpt =
	{
		{"Trở về",nonnu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function xichphatquan()
local szTitle =  NONNU_003.."Loại mũ cao cấp của Phật gia, dùng trong những lúc nghiêm trang."
		local tbOpt =
	{
		{"Trở về",nonnu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function botro()
local szTitle =  NONNU_004.."Loại mũ bảo hộ được tinh chế từ những loại da thú, ca khả năng tấn công và phòng ngự rất tốt."
		local tbOpt =
	{
		{"Trở về",nonnu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thucottram()
local szTitle =  NONNU_005.."Loại Trâm làm bằng xương thú."
		local tbOpt =
	{
		{"Trở về",nonnu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkenonnu2()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"6. Huyền Tê Diện Tráo", huyentedienmao},
		{"7. Thô Thiết Đầu Hoàn", thietthietdauhoan},
		{"8. Kê Vĩ Thoa", kevuthoa},
		{"9. Long Huyết Đầu hoàn", longhuyetdauhoan},
		{"10. Viên Mão", vienmao},
		{"Trang Truớc", nonnu},
		{"Trang Kế", trangkenonnu3},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function huyentedienmao()
local szTitle =  NONNU_006.."Loại mũ phòng hộ thượng đẳng bằng da tê giác, cực kỳ quý hiOm."
		local tbOpt =
	{
		{"Trở về",trangkenonnu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thietthietdauhoan()
local szTitle =  NONNU_007.."Loại mũ bảo hộ tinh chế từ thép, khả năng phòng ngự rất cao."
		local tbOpt =
	{
		{"Trở về",trangkenonnu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function kevuthoa()
local szTitle =  NONNU_008.."Loại thoa được làm to đuôi chim, rất nữ tính."
		local tbOpt =
	{
		{"Trở về",trangkenonnu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function longhuyetdauhoan()
local szTitle =  NONNU_009.."Loại mũ bảo hộ tinh chế từ vàng cực kỳ quu hiếm."
		local tbOpt =
	{
		{"Trở về",trangkenonnu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function vienmao()
local szTitle =  NONNU_010.."Một loại mũ thông thường."
		local tbOpt =
	{
		{"Trở về",trangkenonnu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkenonnu3()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"11. Song Phụng Triều Thiên Quán", phongtrieuthienquan},
		{"12. Long Lân Khôi", longlankhoi},
		{"13. Bố Mão", bomao},
		{"14. Lưu Ly Thoa", luulythoa},
		{"15. Thanh Tinh Thoa", thanhtinhthoa},
		{"Trang Truớc", trangkenonnu2},
		{"Trang Kế", trangkenonnu4},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end


function phongtrieuthienquan()
local szTitle =  NONNU_011.."Loại mũ bảo hộ tinh chế từ vàng, trùm kUn cả đầu."
		local tbOpt =
	{
		{"Trở về",trangkenonnu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function longlankhoi()
local szTitle =  NONNU_012.."Khôi phát ra hào quang như rồng lân uốn lượn, Vừa nhìn đã biết ngay là một phẩm vật cực kỳ quu hiếm."
		local tbOpt =
	{
		{"Trở về",trangkenonnu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function bomao()
local szTitle =  NONNU_013.."Loại mũ thông thường."
		local tbOpt =
	{
		{"Trở về",trangkenonnu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function luulythoa()
local szTitle =  NONNU_014.."Thoa làm to ngọc Lưu Ly, cực kỳ quu hiếm."
		local tbOpt =
	{
		{"Trở về",trangkenonnu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thanhtinhthoa()
local szTitle =  NONNU_015.."Thoa ca khảm thủy tinh xanh, ánh sáng huyền ảo, cực kỳ quu hiếm"
		local tbOpt =
	{
		{"Trở về",trangkenonnu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkenonnu4()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"16. Hoàng Bố Phát Đái", hoangbophatdai},
		{"17. Thanh Lưu Ly Phát Xoa", thanhluulyphatxoa},
		{"18. Kim Phụng Triển Sí", kimphongtriensy},
		{"Trang Truớc", trangkenonnu3},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function hoangbophatdai()
local szTitle =  NONNU_016.."Một loại đai thắt thông thường."
		local tbOpt =
	{
		{"Trở về",trangkenonnu4},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thanhluulyphatxoa()
local szTitle =  NONNU_017.."Loại trâm cài bằng Lưu Ly pha lẫn nhiều loại bảo thạch."
		local tbOpt =
	{
		{"Trở về",trangkenonnu4},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function kimphongtriensy()
local szTitle =  NONNU_018.."Loại khôi giáp ca hình dáng như đầu chim phụng, chỉ dành cho tướng lĩnh."
		local tbOpt =
	{
		{"Trở về",trangkenonnu4},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function aonu()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"1. Sa Ni phục", saniphuc},
		{"2. Nguyện Bạch cà sa", nguyenbachcasanu},
		{"3. Thất Bảo cà sa", thatbaocasanu},
		{"4. Linh Xà y", linhxay},
		{"5. Hổ Bì y", hobiy},
		{"Trang Kế", trangkeaonu2},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function saniphuc()
local szTitle =  AONU_001.."Tăng y dành cho các tiểu Sa Di voa nhập môn"
		local tbOpt =
	{
		{"Trở về",aonu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function nguyenbachcasanu()
local szTitle =  AONU_002.."Còn gọi là Thất Điểu y, y phục của các tăng nhân chức vị cao"
		local tbOpt =
	{
		{"Trở về",aonu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thatbaocasanu()
local szTitle =  AONU_003.."Là Phật môn chi bảo, do Phật Tổ tặng cho Đường Tam Tạng khi đi thỉnh kinh"
		local tbOpt =
	{
		{"Trở về",aonu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function linhxay()
local szTitle =  AONU_004.."Giống như khoát trên người một tấm da rắn, cử động cực kỳ linh hoạt"
		local tbOpt =
	{
		{"Trở về",aonu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function hobiy()
local szTitle =  AONU_005.."May bằng da hổ, mặc vào khí lực tăng lên, cực kỳ hiếm thấy."
		local tbOpt =
	{
		{"Trở về",aonu},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkeaonu2()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"6. Cửu Vĩ Bạch Hồ trang", bachhotrang},
		{"7. Cẩm Sam", camsam},
		{"8. Thanh La sam", thanhlasam},
		{"9. Trầm Hương sam", tramhuongsam},
		{"10. Khảm Thiết nữ giáp", kiemthietnugiap},
		{"Trang Trước", aonu},
		{"Trang Kế", trangkeaonu3},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function bachhotrang()
local szTitle =  AONU_006.."Được may to đuôi của 9 con Hồ Ly tinh, mặc vào năng lực vô song"
		local tbOpt =
	{
		{"Trở về",trangkeaonu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function camsam()
local szTitle =  AONU_007.."Y phục được chế từ những loại vải thông thường."
		local tbOpt =
	{
		{"Trở về",trangkeaonu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thanhlasam()
local szTitle =  AONU_008.."Bên ngoài là áo nhưng bên trong là giáp, khả năng phòng ngự rất tốt"
		local tbOpt =
	{
		{"Trở về",trangkeaonu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function tramhuongsam()
local szTitle =  AONU_009.."Trong áo luôn phảng phất mùi trầm hương, như tiên nữ giáng trần."
		local tbOpt =
	{
		{"Trở về",trangkeaonu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function kiemthietnugiap()
local szTitle =  AONU_010.."áo giáp thông thường của nữ giới."
		local tbOpt =
	{
		{"Trở về",trangkeaonu2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkeaonu3()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"11. Xích Nhạn giáp", xichnhangiap},
		{"12. Tích Lịch Kim Phụng giáp", tichlichkimphonggiap},
		{"13. Phá Ma y", phapmay},
		{"14. Bạch Điệp quần", dichdichquan},
		{"15. Nguyệt Hoa quần", nguyethoaquan},
		{"16. Lưu Tiên Quần", luutienquan},
		{"Trang Trước", trangkeaonu2},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function xichnhangiap()
local szTitle =  AONU_011.."áo giáp được kết bằng lông Nhạn đỏ, nữ tính thường hay dùng."
		local tbOpt =
	{
		{"Trở về",trangkeaonu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function tichlichkimphonggiap()
local szTitle =  AONU_012.."Hộ giáp của Mục Quế Anh, theo truy?n thuyOt là do Thánh Mẫu ban tặng."
		local tbOpt =
	{
		{"Trở về",trangkeaonu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function phapmay()
local szTitle =  AONU_013.."Là loại áo được làm to vỏ cây Ma thụ."
		local tbOpt =
	{
		{"Trở về",trangkeaonu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function dichdichquan()
local szTitle =  AONU_014.."Là loại thường phục của nữ giới."
		local tbOpt =
	{
		{"Trở về",trangkeaonu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function nguyethoaquan()
local szTitle =  AONU_015.."Loại quần phát ra ánh sáng kỳ ảo như ánh sáng trăng."
		local tbOpt =
	{
		{"Trở về",trangkeaonu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function luutienquan()
local szTitle =  AONU_016.."Truyền thuyết nói rằng đây là do Triệu Phi YOn thời Hán tự tay làm ra, mặc vào như đang du tiên."
		local tbOpt =
	{
		{"Trở về",trangkeaonu3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

----------------------------


function xemtruocngoaitrangnam()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"Nón", nonnam},	
		{"áo", aonam},
		--{"Vũ Khí", vukhi},	
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function vukhi()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"1. Kiếm", kiem1},
		{"2. Trùy", truy1},
		{"3. Đao", dao1},
		{"4. Thương", thuong1},
		{"5. Bỗng", kiem2},
		{"6. Vũ Khí Đường Môn", duongmon2},
		{"Trang Kế", trangkevukhi},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function kiem1()
local szTitle =  VUKHI_001.."Đai của các tiểu Sa Di thường đeo."
		local tbOpt =
	{
		{"Trở về",vukhi},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function truy1()
local szTitle =  VUKHI_002.."Đai của các tiểu Sa Di thường đeo."
		local tbOpt =
	{
		{"Trở về",vukhi},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function dao1()
local szTitle =  VUKHI_003.."Đai của các tiểu Sa Di thường đeo."
		local tbOpt =
	{
		{"Trở về",vukhi},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thuong1()
local szTitle =  VUKHI_004.."Đai của các tiểu Sa Di thường đeo."
		local tbOpt =
	{
		{"Trở về",vukhi},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function kiem2()
local szTitle =  VUKHI_005.."Đai của các tiểu Sa Di thường đeo."
		local tbOpt =
	{
		{"Trở về",vukhi},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function duongmon2()
local szTitle =  VUKHI_006.."Đai của các tiểu Sa Di thường đeo."
		local tbOpt =
	{
		{"Trở về",vukhi},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

----------------------------------------------------
function nonnam()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"1. Sa Di Giới Cô", sadigioico},
		{"2. Phù Dung Mão", phudungmao},
		{"3. Tỳ Lô mão", tulaomao},
		{"4. Trúc Lạp", triclap},
		{"5. Nhân Bì Diện Tráo", nhanbidientrao},
		{"Trang Kế", trangkenon},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function sadigioico()
local szTitle =  NONNAM_001.."Đai của các tiểu Sa Di thường đeo."
		local tbOpt =
	{
		{"Trở về",nonnam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function phudungmao()
local szTitle =  NONNAM_002.."Các Tăng Lữ trung đẳng thường đeo, làm bằng thứ lụa thượng đẳng."
		local tbOpt =
	{
		{"Trở về",nonnam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function tulaomao()
local szTitle =  NONNAM_003.."Các Tăng Lữ thượng đẳng thường đeo, trên ca ấn Phật, Đường Tăng thường đeo na"
		local tbOpt =
	{
		{"Trở về",nonnam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function triclap()
local szTitle =  NONNAM_004.."Loại mũ thường thấy ở vùng Giang Nam."
		local tbOpt =
	{
		{"Trở về",nonnam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function nhanbidientrao()
local szTitle =  NONNAM_005.."Nghe nai sau khi giết người thì lột da làm áo, oán khí cuồn cuộn."
		local tbOpt =
	{
		{"Trở về",nonnam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkenon()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"6. Tu La Phát kết", tulaphatket},
		{"7. Phi Yến Quán", phiyenquan},
		{"8. Anh Lạc Quán", anhlucquan},
		{"9. Thông Thiên Phát Quán", thongthienphatquan},
		{"10. Thiết Khôi", thietkhoi},
		{"Trang Trước", nonnam},
		{"Trang Kế", trangkenon2},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function tulaphatket()
local szTitle =  NONNAM_006.."Là một di vật trên thế gian, sát khí tỏa ra ngùn ngụt."
		local tbOpt =
	{
		{"Trở về",trangkenon},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function phiyenquan()
local szTitle =  NONNAM_007.."Loại mũ rất đẹp, danh sĩ ưa dùng."
		local tbOpt =
	{
		{"Trở về",trangkenon},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function anhlucquan()
local szTitle =  NONNAM_008.."Loại mũ rất đẹp, được khảm bằng cỏ Anh Lạc, các văn nhân Nho sĩ thường thích đội"
		local tbOpt =
	{
		{"Trở về",trangkenon},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thongthienphatquan()
local szTitle =  NONNAM_009.."Là loại mũ cao quý, chỉ ca Hoàng Thượng mới được đội"
		local tbOpt =
	{
		{"Trở về",trangkenon},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thietkhoi()
local szTitle =  NONNAM_010.."Loại khôi làm bằng tinh thép thượng đẳng."
		local tbOpt =
	{
		{"Trở về",trangkenon},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkenon2()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"11. Ngân Khôi", ngankhoi},
		{"12. Yểm Nhật khôi", yemnhatkhoi},
		{"13. Phá Bố Cân", phabocan},
		{"14. Song Tầng Lưu Ly Hoàn", songtangluulyhoan},
		{"15. Trích Tinh hoàn", trichtinhhoan},
		{"Trang Trước", trangkenon},
		{"Trang Kế", trangkenon3},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function ngankhoi()
local szTitle =  NONNAM_011.."Loại khôi bằng bạc nguyên chất."
		local tbOpt =
	{
		{"Trở về",trangkenon2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function yemnhatkhoi()
local szTitle =  NONNAM_012.."Loại khôi giáp bằng vàng, khả năng phòng ngự rất cao."
		local tbOpt =
	{
		{"Trở về",trangkenon2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function phabocan()
local szTitle =  NONNAM_013.."Loại khăn những người an mày thường quấn trên đầu, rất rách nát."
		local tbOpt =
	{
		{"Trở về",trangkenon2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function songtangluulyhoan()
local szTitle =  NONNAM_014.."Loại vòng đeo ca khảm nhiều ngọc Lưu Ly, ca hai lớp."
		local tbOpt =
	{
		{"Trở về",trangkenon2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trichtinhhoan()
local szTitle =  NONNAM_015.."Loại vòng đeo ca khảm nhiều ngọc Lưu Ly, bảo vật của Cái Bang."
		local tbOpt =
	{
		{"Trở về",trangkenon2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function trangkenon3()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"16. Bố Cân", bocan},
		{"17. Chu Khởi Quán", chukhoiquan},
		{"18. Ô Tàm Mão", otammao},
		{"Trang Trước", trangkenon2},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function bocan()
local szTitle =  NONNAM_016.."Loại khăn thường đội của những người bình dân."
		local tbOpt =
	{
		{"Trở về",trangkenon3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function chukhoiquan()
local szTitle =  NONNAM_017.."Loại m? dệt bằng tơ thượng phẩm, kiểu dáng rất đẹp."
		local tbOpt =
	{
		{"Trở về",trangkenon3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function otammao()
local szTitle =  NONNAM_018.."Loại mũ dệt bằng tơ Ô Tầm thượng phẩm, phong cách quu phái."
		local tbOpt =
	{
		{"Trở về",trangkenon3},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

--------------------------------------------------------------------


function aonam()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"1. Sa Di Phục", sadiphuc},
		{"2. Nguyện Bạch Cà Sa", nguyenbachcasa},
		{"3. Thất Bảo Cà Sa", thatbaocasa},
		{"4. Cổn y", cony},
		{"5. Ngư Nhẫn y", nhany},
		{"Trang Kế", trangke},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end
	

function sadiphuc()
local szTitle =  AONAM_001.."Tăng y dành cho các tiểu Sa Di vào nhập môn"
		local tbOpt =
	{
		{"Trở về",aonam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function nguyenbachcasa()
local szTitle =  AONAM_002.."Còn gọi là Thất Điểu y, y phục của các tăng nhân chức vị cao"
		local tbOpt =
	{
		{"Trở về",aonam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thatbaocasa()
local szTitle =  AONAM_003.."Là Phật môn chi bảo, do Phật Tổ tặng cho Đường Tam Tạng khi đi thỉnh kinh"
		local tbOpt =
	{
		{"Trở về",aonam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function cony()
local szTitle =  AONAM_004.."áo dành cho các sát thủ cấp thấp nhất ẩn giấu thân phận"
		local tbOpt =
	{
		{"Trở về",aonam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function nhany()
local szTitle =  AONAM_005.."Trang bị cho các sát thủ cấp cao."
		local tbOpt =
	{
		{"Trở về",aonam},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end


function trangke()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"6. Thiên Nhẫn Mật Trang", thiennhanmattrang},
		{"7. Thô Bố trường bào", thobotruongbao},
		{"8. Ngân Tơ Bào", ngantambao},
		{"9. Giáng Sa Bào", giangsabao},
		{"10. Tỏa Tử giáp", toatugiap},
		{"Trang Trước", xemtruocngoaitrang},
		{"Trang Kế", trangke2},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thiennhanmattrang()
local szTitle =  AONAM_006.."Tập trung sát khí vô biên, gặp thần giết thần, gặp Phật giết Phật."
		local tbOpt =
	{
		{"Trở về",trangke},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function thobotruongbao()
local szTitle =  AONAM_007.."Do các loại vải thô dệt thành"
		local tbOpt =
	{
		{"Trở về",trangke},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function ngantambao()
local szTitle =  AONAM_008.."Dùng Tàm tơ phối hợp với Ngân tơ chế thành, có khả năng phòng ngự cực tốt."
		local tbOpt =
	{
		{"Trở về",trangke},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function giangsabao()
local szTitle =  AONAM_009.."Dùng Giáng Sa chế thành, dùng cho các bậc đế vương, cao quý khó tả."
		local tbOpt =
	{
		{"Trở về",trangke},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function toatugiap()
local szTitle =  AONAM_010.."Trang bị cho nhân sĩ tốt trong quân đội, sức phòng ngự kém."
		local tbOpt =
	{
		{"Trở về",trangke},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end


function trangke2()
local szTitle =  "Thay đổi ngoại trang giúp các nhân sĩ trở nên xinh đẹp hơn, các bạn có muốn thử không nào ? "
		local tbOpt =
	{
		{"11. Sơn Văn Tự giáp", sonvantugiap},
		{"12. Đường Nghê giáp", duongnghegiap},
		{"13. Lan Bố y", lanbony},
		{"14. áo vải thô", aovaitho},
		{"15. Huyền Hoàng đoản giáp", huyenhoangdoangiap},
		{"16. Tuyền Long bào", tuyenlongbao},
		{"Trang Trước", trangke},
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function sonvantugiap()
local szTitle =  AONAM_011.."Là một mảnh áo giáp. giữa lồi, hai bên lõm, công dụng chống tên."
		local tbOpt =
	{
		{"Trở về",trangke2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function duongnghegiap()
local szTitle =  AONAM_012.."truyền thiết đây là hộ thân bảo giáp của Lã Ôn Hầu, là hộ pháp cực phẩm"
		local tbOpt =
	{
		{"Trở về",trangke2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function lanbony()
local szTitle =  AONAM_013.."là thứ vải bằng võ cây, chỉ mặc những lúc bình thường"
		local tbOpt =
	{
		{"Trở về",trangke2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function aovaitho()
local szTitle =  AONAM_014.."áo vải thô sơ, không ca tên gọi"
		local tbOpt =
	{
		{"Trở về",trangke2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function huyenhoangdoangiap()
local szTitle =  AONAM_015.."Bên ngoài là áo, bên trong thực chất là một áo giáp, sức phòng ngự cự hạn."
		local tbOpt =
	{
		{"Trở về",trangke2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end

function tuyenlongbao()
local szTitle =  AONAM_016.."Phải hao sức của 100 người thợ rèn làm trong mười năm"
		local tbOpt =
	{
		{"Trở về",trangke2},		
		{"Thoát"},
	}
		CreateNewSayEx(szTitle, tbOpt)	
	return 1				
end
-------------------------
-------------------------------------- TU DONG NOI CHUYEN --------------------------------
function OnTimer(nNpcIndex,nTimeOut)
    local tab_Chat = {
        "<bclr=blue><enter>Làm đẹp hãy tìm ta <pic=82>!!!<color><bclr>",
            "     <pic=36><bclr=blue><enter>Chúc các nhân sỹ gặp nhiều may mắn và phát tài...! <bclr>",      
    }
    local ran = random(1,getn(tab_Chat))
    NpcChat(nNpcIndex,tab_Chat[ran])
    local ranTimer = random(10,20)
    SetNpcTimer(nNpcIndex,ranTimer*18)
    SetNpcScript(nNpcIndex,"\\script\\global\\pgaming\\npc\\thaydoingoaitrang.lua") 
end

function Add_Npc_ThayDoiNgoaiTrang()
    local tb_npc_hotro = {
        {1588,3220},
    }
    local nMapIndex = SubWorldID2Idx(78)
    for i=1,getn(tb_npc_hotro) do
            local npcID    = (1596)
            local npcName = "Thay Đổi Ngoại Trang"
            local npcdialog = AddNpc(npcID,0,nMapIndex,(tb_npc_hotro[i][1])*32,(tb_npc_hotro[i][2])*32,0,npcName,1)
            SetNpcTimer(npcdialog,5*18)
            SetNpcScript(npcdialog,"\\script\\global\\pgaming\\npc\\thaydoingoaitrang.lua")     
    end
end
