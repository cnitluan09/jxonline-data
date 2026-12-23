Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")
--Giới hạn điểm kinh nghiệm mỗi ngày là 50triệu khi sử dụng các loại bảo rương -vu tru le bao
-- [stripped post-SHXT] Include("\\script\\vng_event\\change_request_baoruong\\exp_award.lua")



function main()
	local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
	tbAwardTemplet:Give(VuTruLeBao, 1, {"SEVENCITY", "UseGuardAward"})
	return 0
end

function test()
	local rate = 0
	for i = 1, getn(VuTruLeBao) do
		rate = rate + VuTruLeBao[i].nRate
	end
	if (floor(rate) ~= 100) then
		error(format("invalid rate: %d", rate))
	end
end

