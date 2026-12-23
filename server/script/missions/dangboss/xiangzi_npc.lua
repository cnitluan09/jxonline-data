Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")
Include("\\script\\lib\\awardtemplet.lua")
function main()
	local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
	local nNpcIndex = GetLastDiagNpc()	
	if GetNpcParam(nNpcIndex, 4) ~= 1 then
		SetNpcParam(nNpcIndex, 4, 1)
		tbAwardTemplet:GiveAwardByList(%PhanThuongRuongDauNguu, "điểm bảo rương")
		DelNpc(nNpcIndex)
	else
		return
	end
end

