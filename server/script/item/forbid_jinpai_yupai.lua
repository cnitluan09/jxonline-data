Include("\\script\\battles\\battlehead.lua");

tbForbidMap =
{
	--seven city
	926,
	927,
	928,
	929,
	930,
	931,
	932,
	
	336,	--Phong Lăng độ
	341,	--Mạc Bắc Thảo Nguyên
	337,	--Bến thuyền 1
	338,	--Bến thuyền 2
	339,	--Bến thuyền 3
	319,	--Lâm Du Quan
	333,	--Hoa Sơn phái
	37,	--Biện Kinh
	44,	--Chiến trường Tống Kim
}

function ForbidMap()
	nSubWorldID = SubWorldIdx2ID();
	W,X,Y = GetWorldPos();

	local nMapId = W;
	
	for i = 1, getn(tbBATTLEMAP) do --map Tong Kim
		if ( nMapId == tbBATTLEMAP[i] ) then
			Msg2Player("Lúc này bạn không thể sử dụng vật phẩm này");
			return 1;
		end
	end	
	
	for i = 1, getn(tbForbidMap) do 
		if (nSubWorldID == tbForbidMap[i]) then
			Msg2Player("Xin lỗi! Bạn hiện ở khu vực đặc biệt, không thể sử dụng vật phẩm!");
			return 1
		end
	end
	
	if (nSubWorldID >= 375 and nSubWorldID <= 386) then --map Tong Kim
		Msg2Player("Xin lỗi! Bạn hiện ở khu vực đặc biệt, không thể sử dụng vật phẩm!");
		return 1
	end
	
	if (nSubWorldID >= 416 and nSubWorldID <= 511) then --Phong Lang Do
		Msg2Player("Xin lỗi! Bạn hiện ở khu vực đặc biệt, không thể sử dụng vật phẩm!");
		return 1
	end
	
	return 0
	
end