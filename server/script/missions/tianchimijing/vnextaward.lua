--Phần thưởng bổ sung khi giao nguyên liệu Đao, Thương, Kiếm bị thất lạc - Created By DinhHQ - 20120409
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
tbVnExtAward = {
	tbBitTSK = {
		nTaskID = 3080,
		nStartBit = 8,
		nBitCount = 1,
		nMaxValue = 1},
}
function tbVnExtAward:VnBonusAward()	
	if PlayerFunLib:CheckTaskDaily(3086, 2, "Hôm nay ngươi đã nhận 2 lần phần thưởng này, không thể nhận thêm.", "<") then
		local tbVnBonusAward = {
			{szName = "Điểm Kinh Nghiệm", nExp=10000000},			
			{szName="Tu chân yếu quyết (Thiên trì mật cảnh)",tbProp={6,1,30164,1,0,0},nCount=1,nExpiredTime=10080},
			{szName="Thiên Trì Bí Bảo",tbProp={6,1,30193,1,0,0},nCount=3},
		}
		PlayerFunLib:AddTaskDaily(3086, 1)
		tbAwardTemplet:Give(tbVnBonusAward, 1, {"ThienTriMatCanh", "NhanThuongTaiAnSi"})
	end
end

function tbVnExtAward:SetAwardFlag(nVal)
	tbVNG_BitTask_Lib:setBitTask(self.tbBitTSK, nVal)
end

function tbVnExtAward:ToFloor3GetAward()
	if PlayerFunLib:CheckTaskDaily(3086, 2, "Hôm nay ngươi đã nhận 2 lần phần thưởng này, không thể nhận thêm.", "<") ~= 1 then
		return
	end
	if tbVNG_BitTask_Lib:CheckBitTaskValue(self.tbBitTSK, 1, "Ngươi không đủ điều kiện nhận thưởng.", "==") ~= 1 then
		return
	end
	if CalcFreeItemCellCount() < 2 then
		Talk(1, "", "Để bảo đảm tài sản, xin hãy chừa ít nhất 2 ô trống trong hành trang rồi mới nhận thưởng.")
		return
	end
	self:VnBonusAward()
	self:SetAwardFlag(0)
end