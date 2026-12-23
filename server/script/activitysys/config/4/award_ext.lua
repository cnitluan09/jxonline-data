_Message = function (nItemIdx)
	local strItemName = GetItemName(nItemIdx)
	local strMessage = format("<color=green>Chúc mừng <color=yellow>%s<color=green> đã nhận được vật phẩm <color=yellow>%s<color=green>", GetName(), strItemName)
	AddGlobalNews(strMessage)
	--local handle = OB_Create();
	--ObjBuffer:PushObject(handle, strMessage)
	--RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	--OB_Release(handle)
end	
Award_A = 
{
	{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=0.1, CallBack = _Message},
	{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=0.2},
	{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=0.2},
	{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=0.2},
	{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=0.2},
	{szName="Kim Hoa Chi Bảo",tbProp={6,1,3002,1,0,0},nCount=1,nRate=0.4},
	{szName="Phỉ Thúy Chi Bảo",tbProp={6,1,3003,1,0,0},nCount=1,nRate=0.2},
	{szName="Phong Vân Chi Bảo",tbProp={6,1,3004,1,0,0},nCount=1,nRate=0.1, CallBack = _Message},
	{szName = "Kim Ô Phát Quán - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate = 0.004, CallBack = _Message},
	{szName = "Kim Ô Kim Khải - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={6,0,0,0,0,0}, nRate = 0.004, CallBack = _Message},
	{szName = "Kim Ô Hài - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={8,0,0,0,0,0}, nRate = 0.004, CallBack = _Message},
	{szName = "Kim Ô Yêu Đái - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={5,0,0,0,0,0}, nRate =0.004, CallBack = _Message},
	{szName = "Kim Ô Hộ Uyển - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={4,0,0,0,0,0}, nRate = 0.004, CallBack = _Message},
	{szName = "Kim Ô Hạng Liên - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={1,0,0,0,0,0}, nRate = 0.004, CallBack = _Message},
	{szName = "Kim Ô Ngọc Bội - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={9,0,0,0,0,0}, nRate = 0.004, CallBack = _Message},
	{szName = "Kim Ô Thượng Giới Chỉ - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={3,0,0,0,0,0}, nRate = 0.002, CallBack = _Message},
	{szName = "Kim Ô Hạ Giới Chỉ - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={10,0,0,0,0,0}, nRate = 0.002, CallBack = _Message},
	{szName = "Kim Ô Khí Giới - Tự chọn hệ phái", tbProp={6,1,30180,1,0,0},nCount=1,tbParam={7,0,0,0,0,0}, nRate = 0.001, CallBack = _Message},
	{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3211},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=43200,},
	{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3221},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=43200,},
	{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3210},nCount=1,nRate=0.2,nQuality = 1,nExpiredTime=43200,},
	{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3220},nCount=1,nRate=0.2,nQuality = 1,nExpiredTime=43200,},
	{szName="Chìa Khóa Như ý",tbProp={6,1,2744,1,0,0},nCount=1,nRate=2,nExpiredTime=20160},
	{szName="Sát Thủ Giản lễ hộp",tbProp={6,1,2339,1,0,0},nCount=1,nRate=1},
	{szName="Mặt nạ - Anh hùng chiến trường",tbProp={0,11,482,1,0,0},nCount=1,nRate=0.2,nExpiredTime=10080,nUsageTime=60},
	{szName="Hồi thiên tái tạo lễ bao",tbProp={6,1,2527,1,0,0},nCount=1,nRate=2,nExpiredTime=43200},
	{szName="Mặt nạ Nguyên soái",tbProp={0,11,447,1,0,0},nCount=1,nRate=1,nExpiredTime=10080,nUsageTime=60},
	{szName="Mặt nạ Quỷ ảnh",tbProp={0,11,455,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
	{szName="Chìa khóa vàng",tbProp={6,1,30191,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
	{szName="Thiên Linh Đơn",tbProp={6,1,3022,1,0,0},nCount=1,nRate=1,nExpiredTime=10080},
	{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200, CallBack = _Message},
	{szName="Ngũ Hành Kỳ Thạch",tbProp={6,1,2125,1,0,0},nCount=1,nRate=20},
	{szName="Kích Công Trợ Lực Hoàn",tbProp={6,1,2952,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Âm Dương Hoạt Huyết Đơn",tbProp={6,1,2953,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Phi tốc hoàn lễ bao",tbProp={6,1,2520,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
	{szName="Đại lực hoàn lễ bao",tbProp={6,1,2517,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
	{szName="Phú Quý Cẩm Hạp",tbProp={6,1,2402,1,0,0},nCount=1,nRate=4,nExpiredTime=10080},
	{szName="Lệnh Bài Thủy Tặc",tbProp={6,1,2745,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Thiên Bảo Khố Lệnh",tbProp={6,1,2813,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Kim Ô Trùng Luyện Ngọc",tbProp={6,1,3005,1,0,0},nCount=1,nRate=0.2},
	{szName="Tống Kim Chiêu Binh Lễ Bao",tbProp={6,1,30084,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName = "Điểm Kinh Nghiệm", nExp=5000000,nRate=46.417},
	{szName = "Điểm Kinh Nghiệm", nExp=10000000,nRate=6},
	{szName = "Điểm Kinh Nghiệm", nExp=15000000,nRate=2.5},
	{szName = "Điểm Kinh Nghiệm", nExp=20000000,nRate=0.5},
	{szName = "Điểm Kinh Nghiệm", nExp=50000000,nRate=0.05},
}

