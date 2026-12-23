--家传秘籍
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\event\\jiaoshi_jieri\\200810\\lib\\lib.lua")
Include("\\script\\event\\jiaoshi_jieri\\200810\\taskctrl.lua")
Include("\\script\\lib\\pay.lua")
local tbAwardList = 
{
	[1] = {nExp = 1000000},
	[2] =
	{
		{szName="An Bang Băng Tinh Thạch Hạng Liên", nQuality=1, nRate=0.002, tbProp={0, 164}},
		{szName="An Bang Kê Huyết Thạch Giới Chỉ ", nQuality=1, nRate=0.005, tbProp={0, 167}},
		{szName="An Bang Cúc Hoa Thạch Chỉ hoàn", nQuality=1, nRate=0.005, tbProp={0, 165}},
		{szName="An Bang Điền Hoàng Thạch Ngọc Bội", nQuality=1, nRate=0.01, tbProp={0, 166}},
		{szName="Định Quốc Ô Sa Phát Quán", nQuality=1, nRate=0.005, tbProp={0, 160}},
		{szName="Định Quốc Thanh Sa Trường Sam", nQuality=1, nRate=0.008, tbProp={0, 159}},
		{szName="Định Quốc Ngân Tàm Yêu đái", nQuality=1, nRate=0.2, tbProp={0, 163}},
		{szName="Định Quốc Xích Quyên Nhuyễn Ngoa", nQuality=1, nRate=0.05, tbProp={0, 161}},
		{szName="Định Quốc Tử Đằng Hộ uyển", nQuality=1, nRate=0.2, tbProp={0, 162}},
		{szName="Nhu Tình Cân Quốc Nghê Thường", nQuality=1, nRate=0.002, tbProp={0, 190}},
		{szName="Nhu Tình  Tuệ Tâm Ngọc Bội", nQuality=1, nRate=0.01, tbProp={0, 193}},
		{szName="Nhu Tình  Phụng Nghi Giới Chỉ ", nQuality=1, nRate=0.2, tbProp={0, 192}},
		{szName="Nhu Tình Thục Nữ Hạng Liên", nQuality=1, nRate=0.15, tbProp={0, 191}},
		{szName="Hiệp Cốt Tình ý Kết", nQuality=1, nRate=0.01, tbProp={0, 189}},
		{szName="Hiệp Cốt Thiết Huyết Sam", nQuality=1, nRate=0.1, tbProp={0, 186}},
		{szName="Hiệp Cốt Đan Tâm Giới", nQuality=1, nRate=0.1, tbProp={0, 188}},
		{szName="Hiệp Cốt Đa Tình Hoàn", nQuality=1, nRate=0.5, tbProp={0, 187}},
		{szName="Huyền tinh khoáng thạch cấp 2", nRate=5, tbProp={6, 1, 147, 2, 0, 0}},
		{szName="Huyền tinh khoáng thạch cấp 3", nRate=3, tbProp={6, 1, 147, 3, 0, 0}},
		{szName="Huyền tinh khoáng thạch cấp 4", nRate=2, tbProp={6, 1, 147, 4, 0, 0}},
		{szName="Võ Lâm Mật Tịch", nRate=0.1, tbProp={6, 1, 26, 1, 0, 0}},
		{szName="Tẩy Tủy Kinh", nRate=0.1, tbProp={6, 1, 22, 1, 0, 0}},
	}
}

function main(nItemIndex)
	jiaoshi0810_ResetTask()
	local nDate = tonumber(GetLocalDate("%Y%m%d"))
	if nDate >= GetItemParam(nItemIndex, 1) then
		Talk(1,"","Vật phẩm này đã hết hạn");
		return 0
	end
	if GetLevel() < 50 or IsCharged() == 0 then
		Talk(1, "", "Chỉ có người chơi cấp 50 trở lên và đã qua nạp thẻ mới có thể sử dụng công cụ này.")
		return 1
	end
	local nCurExp = GetTask(jiaoshi0810_TSK_ExpLimit)
	if nCurExp >= jiaoshi0810_MaxExpLimit then
		Talk(1, "", format("Mỗi nhân vật sử dụng vật phẩm này nhiều nhất chỉ thu được %s kinh nghiệm.", jiaoshi0810_TransferDigit2CnNum(jiaoshi0810_MaxExpLimit)))
		return 1;
	end
	tbAwardTemplet:GiveAwardByList(%tbAwardList, "use "..GetItemName(nItemIndex))
	SetTask(jiaoshi0810_TSK_ExpLimit, nCurExp + %tbAwardList[1].nExp)
end