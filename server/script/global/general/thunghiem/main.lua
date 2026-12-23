
Include("\\script\\misc\\eventsys\\type\\npc.lua");
Include("\\script\\dailogsys\\dailogsay.lua")

Include("\\script\\global\\general\\thunghiem\\doiten.lua")
Include("\\script\\global\\general\\thunghiem\\kynangmonphai.lua")
Include("\\script\\global\\general\\thunghiem\\trangsuc.lua")
Include("\\script\\global\\general\\thunghiem\\nguhanhan.lua")
Include("\\script\\global\\general\\thunghiem\\phiphong.lua")
Include("\\script\\global\\general\\thunghiem\\point.lua")
Include("\\script\\global\\general\\thunghiem\\taytuynhanh.lua")
Include("\\script\\global\\general\\thunghiem\\thucuoi.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkim.lua")
Include("\\script\\global\\general\\thunghiem\\trangbihoangkim_caocap.lua")
Include("\\script\\global\\general\\thunghiem\\trangbitim.lua")
Include("\\script\\global\\general\\thunghiem\\trangbixanh.lua")
Include("\\script\\global\\general\\thunghiem\\vatphamhotro.lua")
Include("\\script\\global\\general\\thunghiem\\dieukientaobanghoi.lua")

function ThuNghiem()
	local tbSay = {"<dec>Hỗ trợ người chơi tham gia máy chủ thử nghiệm"};
		tinsert(tbSay, "Nhận các loại điểm/CacLoaiDiem")
		tinsert(tbSay, "Thú cưỡi/ThuCuoi")
		tinsert(tbSay, "Vật phẩm hỗ trợ/VatPhamHoTro")
		tinsert(tbSay, "Trang bị hoàng kim/DanhSachTrangBi")
		tinsert(tbSay, "Học kỹ năng môn phái/HocKyNangMonPhai")
		tinsert(tbSay, "Điều kiện tạo bang hội/DieuKienTaoBangHoi")
		tinsert(tbSay, "Tẩy tủy nhanh/TayTuyNhanh")
		tinsert(tbSay, "Đổi tên nhân vật/DoiTenNhanVat")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function DanhSachTrangBi()
	local tbSay = {"<dec>Hỗ trợ người chơi tham gia máy chủ thử nghiệm"};
		-- tinsert(tbSay, "Trang bị xanh/TrangBiXanh")
		-- tinsert(tbSay, "Trang bị tím/TrangBiTim")
		tinsert(tbSay, "Trang bị hoàng kim/TrangBiHoangKim")
		tinsert(tbSay, "Trang bị hoàng kim cao cấp/TrangBiHoangKimCaoCap")
		tinsert(tbSay, "Trang sức/TrangSuc")
		tinsert(tbSay, "Phi Phong/PhiPhong")
		tinsert(tbSay, "Ngũ Hành ấn/NguHanhAn")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end


pEventType:Reg("Hỗ Trợ Tân Thủ", "Thử nghiệm máy chủ", ThuNghiem);