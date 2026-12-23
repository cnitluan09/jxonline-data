Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\extpoint.lua")
Include("\\script\\activitysys\\config\\1005\\tongsupport.lua")
Include("\\script\\activitysys\\config\\1005\\check_func.lua")
tbPVLBActive = {}

function tbPVLBActive:AddDialog(tbOpt)
	if tbPVLB_Check:CheckTime() ~= 1 then
		return
	end
	tinsert(tbOpt, "Ta muốn nhận Phong Vân Lệnh Bài/#tbPVLBActive:main()")
	tinsert(tbOpt, "Phần thưởng bang hội tiếp nhận tân thủ/#tbTongSupport:main()")
end

function tbPVLBActive:main()
	if self:ActiveCondition() ~= 1 then
		return
	end
	if tbExtPointLib:SetBitValue(nEXT_POINT_ID, nEXT_POINT_BIT_USER_ACTIVE_IN_GAME, 1) ~= 1 then
		Talk(1, "", "Dữ liệu không cập nhật, xin vui lòng liên hệ ban quản trị để được giải quyết.")
		return
	end
	if tbExtPointLib:GetBitValue(nEXT_POINT_ID, nEXT_POINT_BIT_USER_ACTIVE_IN_GAME) ~= 1 then
		Talk(1, "", "Dữ liệu không cập nhật, xin vui lòng liên hệ ban quản trị để được giải quyết.")
		return
	end
	local tbItem = {szName="Phong Vân Lệnh Bài",tbProp={6,1,30141,1,0,0},nCount=1,nExpiredTime=86400,nBindState=-2};	
	local tbTranslog = {strFolder = "201109_EventPhongVanLenhBai/", nPromID = 11, nResult = 1}
	tbAwardTemplet:Give(tbItem, 1, {"PhongVanLenhBai", "NhanVatPhamPhongVanLenhBai", tbTranslog})
end

function tbPVLBActive:ActiveCondition()
	local nBitVal1 = tbExtPointLib:GetBitValue(nEXT_POINT_ID, nEXT_POINT_BIT_NEW_ACCOUNT) --nạp code tài khoản mới
	local nBitVal2 = tbExtPointLib:GetBitValue(nEXT_POINT_ID, nEXT_POINT_BIT_OLD_ACCOUNT)--nạp code tài khoản cũ
	if nBitVal1 == 0 and nBitVal2 == 0 then
		Talk(1, "", "Các hạ chưa nạp code không thể nhận thưởng, xin hãy kiểm tra lại!")
		return nil
	end
	local nBitVal3 = tbExtPointLib:GetBitValue(nEXT_POINT_ID, nEXT_POINT_BIT_USER_ACTIVE_IN_GAME)--đã nhận thưởng
	if nBitVal3 ~= 0 then
		Talk(1, "", "Xin thứ lỗi, các hạ đã nhận phần thưởng này rồi.")
		return nil
	end
	if GetRoleCreateDate() >= 20110928 then		
		return 1
	end
	local nTranLife = ST_GetTransLifeCount()
	if nTranLife == 0 then
		return 1
	end
	if nTranLife == 1 then
		return 1
	end
	if nTranLife == 2 and GetLevel() < 180 then
		return 1
	end
	Talk(1, "", "Xin thứ lỗi, các hạ không đủ điều kiện tham gia chương trình, hãy ghé thăm trang chủ của trò chơi để biết thêm thông tin.")
end