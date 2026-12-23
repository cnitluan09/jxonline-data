----------------------------------------------------Config Server--------------------------------------------------------------
--0: Tắt , 1: Mở

FanePage = "www.facebook.com/grouppgaminggameoffline"

CapKhiLoginVaoServer = 0
CapDo = 1 --Đăng nhập lần đầu khi tạo nhân vật tự động lên cấp theo chỉ định
--============================================================================================================--
--													Hoạt Động												  --
--============================================================================================================--
NPCCongThanhQuan3Tru = 0
PhongLangDo = 1
NPCVoLamLienDau = 1
LoanChienCuuChauCoc = 0 --Tịa NPC Chưởng Đăng Cung Nữ
HoatDongDauNguu = 0 --Tịa NPC Chưởng Đăng Cung Nữ
CauCa = 1 --Tại Thuyền Phu Các thành
-------NPC Nhiếp Nhí Trần-------------
NPCNhipThiTran = 1
SoNguoiThapNhatThamGiaVuotAi = 1
SoLanVuotAiTrongNgay = 1
SoLuongBossSatThuTrongNgay = 10
-------Bầu Cua----------------
BauCua = 1 -- Trung Tâm Tương Dương
ThoiGianBatDauBauCua = 0600
ThoiGianKetThucBauCua = 1200
ThoiGianBatDauBauCuaText = "Tính năng chỉ được khai mở khung giờ 6h-12h hằng ngày. Vui lòng quay lại sau"
ThoiGianKetThucBauCuaText = 12
------Tống Kim----------------
ThamGiaTongKim = 1
KiemTraIpChongBoostDiemTongKim = 0
KhongCoNguoiDanhLenDiemTongKim = 1
VongSangTopTongKim9h = 1
ThuongTopTongKimTuDong9h = 1
------Thất Thành Đại Chiến ---------
ThatThanhDaiChien = 1
SoTienBaoDanhCanNop = 10000000
SoKhieuChienLenhCanNop = 500
-----Tín Sứ------
HoatDongTinSu = 1
TinSuPhongKy = 1  
TinSuThienBaoKho = 0
TinSuSonThanMieu = 0
Mo3LoaiTinSuNhuVNG = 0 --(Phong Kỳ: Biện Kinh - Dương Châu, Thương Bảo Khố: Thành Đô - Tương Dương, Sơn Thần Miếu: Lâm An - Phượng Tường, Đại Lý random 3 map)
---Boss Hoàng Kim------
SoLuongBossHoangKimGoiRa = 20  --số lượng boss hoàng kim gọi ra mỗi ngày, max là 20
KinhNghiemGietBoss = 8000000
KinhNghiemNguoiChoiDungXungQuanh = 2000000
TyLeRotDoPho = 1 ---100 tương ứng với 100%
TyLeRotTrangBiHoangKim = 30 ---100 tương ứng với 100%
---Boss Tiểu Hoàng Kim------
KinhNghiemGietBossTieu = 2000000;
-----Dã Tẩu ------------
NPCDaTau = 1
PhanThuongTienVan = 0.09 --Chỉnh càng cao càng được nhiều
PhanThuongKinhNghiem = 0.09 --Chỉnh càng cao càng được nhiều
-----------------------
--============================================================================================================--
--												NPC													  --
--============================================================================================================--
------NPC Tiền Trang--------------
NPCTienTrang = 1
PhuongThucDoi = 1 -------- 1: KNB, 2: Tiền Đồng
TyLeNapThe = 100 --VD 50.000VND đđược 500xu hoặc 50.000 được 500 KNB
TyLeDoiKnbSangTienDong = 50 -- 1 KNB = 50 Tiền Đồng (Mở nếu bậc phương thức KNB)
-----------------------
NPCLongNgu = 1
--------Hiệu Thuốc---------
TatNPCHieuThuocAllThanh = 0
ScriptMuaThuoc = 0
--------Tạp Hóa------------
TatNPCTapHoaAllThanh = 0
ScriptMuaTBTapHoa = 0
--------Thợ Rèn-----------
TatNPCThoRenAllThanh = 0
ScriptMuaTBThoRen = 0
--------Bán Ngựa---------
TatNPCBanNguaAllThanh = 0
ScriptBanNgua = 0
--============================================================================================================--
--												Tính Năng													  --
--============================================================================================================--
ThoiGianBaoTriServer = 30 --Tính bằng giây, test lại sau
UongChaoLapBat = 1
AllowUyThacBachCauHoan = 1
ThayDoiNgoaiTrang = 0 -- Thay Đổi Ngoại Trang trung tâm Tương Dương
DoiTenNhanVat = 1 -- Võ Lâm Minh Chủ Lâm An
GiftCode = 1 --Trung Tâm Ba Lăng Huyện
KhoaChucNangGiaoDich = 0
KhoaChucNangBayBan = 0
--============================================================================================================--
--										Hổ trợ Test Game - Open Server										  --
--============================================================================================================--
----------------Thời Gian Open Server ----------------------------
ThoiGianOpenServer = 202006111700 --Năm/Tháng/Ngày/Giờ/Phút
ThoiGianOpenServerText = "Thời gian open server là 17h, xin hãy quay lai sau" --sửa lại câu thoại cho phù hợp
ThoiGianNhanThuongDuaTop = 202007050000 --Nhận trong NPC lễ quan
ThoiGianKetThucNhanThuongDuaTop = 202007110000
----------------Bật Tính Năng Test Game ------------------------------
HoTroTestGame = 1
-------------------Các Tính Năng Hổ Trợ Tân Thủ ------------------------------
NhanHoTroKyNang1xDen6x = 0 
VongSangHoTroTanThu = 0
GioiHanCapNhanHoTroVongSang = 80
TocDoHoiPhucManaVongSangHoTro = 100
TocDoHoiPhucMauVongSangHoTro = 100
----------------Chỉnh Server Theo Dạng Nhận Đồ Free PK -------------------------
ChinhServerPkNhanFullDoVaCap = 0
--Thông tin: 
-- + Nhận 1 bộ trang bị hoàng kim môn phái tùy chọn khóa, chỉ chọn được 1 lần
-- + Nhận các loại điểm (trừ tiền đồng và KNB), thú cưởi, đổi màu, thành lập Bang, trang bị xanh, tím.
-- + NPC chức năng tập trung ở Trung Tâm Tương Dương
-- + Đổi Vũ Khí Xanh Trung Tâm Tương Dương
--NPC
ChuyenDoiTrangBiHoangKim = 1 -- Chuyền Đổi 1 Set Trang Bị Hoàng Kim Môn phái này sáng trang bị Hoàng Kim Môn Phái khác hoặc cùng 1 phái
TienDongChuyenTrangBi = 300
DoiVatPham = 1 -- Đổi nguyên liệu các hoạt động
BanItemHoTro = 1 -- NPC bán các vật phẩm hổ trợ như Thuốc lag Tống Kim,..
DoiVuKhiXanh = 0 -- Đổi Vũ Khí Xanh, còn lỗi, test lại sau
--============================================================================================================--
--													Shop													  --
--============================================================================================================--
---------Kỳ Trân Các----------------
OpenShopKTC = 1
DiemNapTheSuDungKTC = 0 --Bằng với tỷ lệ nạp xu VD 50.000VND được 500 điểm, nếu không đủ số điểm sẽ không sử dụng được Kỳ Trân Các (Nếu không sử dụng tính năng này thì cho bằng 0)
--------Shop Tống Kim---------
ShopTongKim = 1
ScriptShopTongKim = 0
--------Shop Liên Đấu---------
ShopLienDau = 1
ScriptShopLienDau = 0
-----------------------
OpenShopThanBiThuongNhan = 1
--============================================================================================================--
--												  Di Chuyển													  --
--============================================================================================================--
KiemTraCapDoTrainMapVuotCap = 1
DiDenNgonNuiTruongBachThanBiThuongNhan = 0
ChienLongDong = 1
DiViSonDao = 1
--============================================================================================================--
--												  Vật Phẩm													  --
--============================================================================================================--
SuDoThiep = 1
GioiHanTTK = 15
GioiHanVLMT = 15
--============================================================================================================--
--											   	ép Trang Bị													  --
--============================================================================================================--
AllowCheTaoDoTim = 1
DucVatPham = 1
RotDoTimViSonDaoVaMacBac = 1
TyLeRotTrangBiTim = 30 --Chỉnh càng cao càng rớt nhiều
EpTrangBiBachKim = 1
NangCapNgua = 1
--============================================================================================================--
--												Giới hạn IP													  --
--============================================================================================================--
GioiHanLoginIP = 0
SoLuongAccGioiHan = 5
--============================================================================================================--
--												  Kỹ Năng													  --
--============================================================================================================--
HocKyNang120 = 1
VoDanhTangHocSkill150 = 1
-------------------------------------------
----Skill Vạn Độc Thức Tâm Tăng Dồn Dame----
--Mặc Định -105, -300
nVanDocThucTam1Skill = -1000
nVanDocThucTam20Skill = -1500
------------------------------------
----Tốc độ luyện skill các phái----
--Mặc định là 2
--Thiếu Lâm--
nTocDoLuyenSkillThieuLam = 2
--Thiên Vương--
nTocDoLuyenSkillThienVuong = 2
--Đường Môn--
nTocDoLuyenSkillDuongMon = 2
--Ngũ Độc--
nTocDoLuyenSkillNguDoc = 2
--Thúy Yên--
nTocDoLuyenSkillThuyYen = 2
--Nga My--
nTocDoLuyenSkillNgaMy = 2
--Cái Bang--
nTocDoLuyenSkillCaiBang = 2
--Thiên Nhẫn--
nTocDoLuyenSkillThienNhan = 2
--Võ Đang--
nTocDoLuyenSkillVoDang = 2
--Côn Lôn--
nTocDoLuyenSkillConLon = 2
--============================================================================================================--
--													Event 12 tháng											  --
--============================================================================================================--
EventTuDong = 1
------------------------------------------------------------------------
--		Giới hạn sử dụng Event thường và đặc biệt			--
------------------------------------------------------------------------
nGioiHanEventThuong = 1000
nGioiHanEventDacBiet = 2000
------------------------------------------------------------------------
--			Giới hạn event mốc 1 2 3				--
------------------------------------------------------------------------
nGioiHanMoc1 = 1000
nGioiHanMoc2 = 1500
nGioiHanMoc3 = 2000
------------------------------------------------------------------------
--	Tỷ lệ ghép event 1 số tháng (100 là max tương đương 100%)		--
------------------------------------------------------------------------
--------event tháng 2 ghép Pháo-----------------------
TyLePhaoTrungPhaoDai = {50,50}
TyLeGhepPhongPhaoDai = {20}	
TyLeGhepPhongPhaoTrung = {50}
TyLeGhepPhongPhaoTieu = {70}
--------event tháng 4 ghép Lá Cờ Chiến Thắng----------	
TyLeGhepLaCoChienThang = {100}
--------event tháng 6 ghép Bánh Kem-------------------
TyLeBanhKemCatTuong = {100}
TyLeBanhKemNhuY = {100}	
--------event tháng 9 ghép Quà Quốc Khánh-------------
TyLeGhepQuaQuocKhanh = {100}
--------event tháng 11 ghép Bí Kiếp Gia Truyền--------	
TyLeGhepBiKiepGiaTruyen = {100}		
