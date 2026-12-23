Include("\\script\\activitysys\\config\\1005\\check_func.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
-- [stripped post-SHXT] Include("\\script\\vng_feature\\checkinmap.lua")
Include("\\script\\tong\\tong_header.lua");
Include("\\script\\lib\\log.lua")
IncludeLib("TONG")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\activitysys\\config\\1005\\personal_award.lua")
Include("\\script\\activitysys\\config\\1005\\personal_quest.lua")
Include("\\script\\activitysys\\config\\1005\\exchange_gold_equip.lua")
Include("\\script\\activitysys\\config\\1005\\dailyaward.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\VngTransLog.lua")
Include("\\script\\activitysys\\config\\1005\\exchange_wrong_equip.lua")
tbPVLB_Main = {}

function tbPVLB_Main:MainDialog()
	local tbOpt = {}
	if tbVNG_BitTask_Lib:getBitTask(tbBITTSK_DONATE_ITEM_LIMIT) == 0 then
		tinsert(tbOpt, {"Nộp Tân Thủ Kim Bài", tbPVLB_Main.DonateItem, {tbPVLB_Main}})
	end
	tinsert(tbOpt, {"Kiểm tra phần thưởng", tbPVLB_Award.MainDialog, {tbPVLB_Award}})
	tinsert(tbOpt, {"Phần thưởng hàng ngày", PhongVanLenhBai2011.ShowDialogDaily, {PhongVanLenhBai2011}})
	tinsert(tbOpt, {"Nhiệm vụ tân thủ", tbPVLB_Quest.Main, {tbPVLB_Quest}})
	tinsert(tbOpt, {"Đổi trang bị", tbPVLB_ExchgEquip.MainDialog, {tbPVLB_ExchgEquip}})
	if tbVNG_BitTask_Lib:getBitTask(tbBITTASK_EXCHANGE_WRONG_EQUIP) == 0 then
		tinsert(tbOpt, {"Đổi lại trang bị nhận sai", tbExchangeWrongEquip.GetGoldEquipListInRoom, {tbExchangeWrongEquip}})
	end
	tinsert(tbOpt, {"Hủy bỏ "})
	CreateNewSayEx("Phong Vân Lệnh Bài:", tbOpt)
end

function confirm_donate_ttkb(nCount)
	local nW, _, _ = GetWorldPos()
	if nW ~= 162 or GetFightState() ~= 0 then
		Talk(1, "", "Thao tác này chỉ thực hiện được trong thành Đại Lý.")
		return
	end
	if tbVNG_BitTask_Lib:CheckBitTaskValue(tbBITTSK_DONATE_ITEM_LIMIT, 1, "Mỗi nhân vật chỉ được nộp vật phẩm này 1 lần.", "~=") ~= 1 then
		return
	end
	if nCount > 1 or nCount <= 0 then
		Talk(1, "", "Vật phẩm bỏ vào không đúng, xin hãy kiểm tra lại")
		return
	end
	local nIdx=GetGiveItemUnit(1)
	local nG,nD,nP,_,_=GetItemProp(nIdx)
	if nG ~= 6 or nD ~= 1 or nP ~= 30144 then
		Talk(1, "", "Vật phẩm bỏ vào không đúng, xin hãy kiểm tra lại")
		return
	end
	if IsMyItem(nIdx) ~= 1 or RemoveItemByIndex(nIdx) ~= 1 then
		return
	end
	local szTongName, nTongID = GetTongName();	
	local nItemCount = TONG_GetTaskValue(nTongID, nTS_TONG_TASK_ITEM_COUNT)
	if nItemCount >= 0 then
		tbVNG_BitTask_Lib:setBitTask(tbBITTSK_DONATE_ITEM_LIMIT, 1)
		TONG_ApplySetTaskValue(nTongID, nTS_TONG_TASK_ITEM_COUNT, nItemCount + 1)
		Msg2Player(format("Nộp thành công 1 <color=yellow>Tân Thủ Kim Bài<color> vào bang hội. Số lượng hiện tại: <color=green>%d<color>", nItemCount + 1))
		tbLog:PlayerActionLog("PhongVanLenhBai", "NopTanThuKimBai")
		tbVngTransLog:Write("201109_EventPhongVanLenhBai/", 11, "NopTanThuKimBai", "Tân Thủ Kim Bài trong bang: "..nItemCount + 1, 1)
	end	
end

function tbPVLB_Main:DonateItem()
	local nW, _, _ = GetWorldPos()
	if nW ~= 162 or GetFightState() ~= 0 then
		Talk(1, "", "Thao tác này chỉ thực hiện được trong thành Đại Lý.")
		return
	end
	if tbPVLB_Check:IsNewPlayer() ~= 1 then
		return
	end
	local szTongName, nTongID = GetTongName();	
	if szTongName == nil or szTongName == "" then
		Talk(1, "", "Các hạ chưa gia nhập bang hội không thể giao nộp Tân Thủ Kim Bài")
		return
	end
	if tbVNG_BitTask_Lib:CheckBitTaskValue(tbBITTSK_DONATE_ITEM_LIMIT, 1, "Mỗi nhân vật chỉ được nộp vật phẩm này 1 lần.", "~=") == 1 then
		GiveItemUI("Nộp Tân Thủ Kim Bài", "Yêu Cầu: Tân Thủ Kim Bài", "confirm_donate_ttkb", "onCancel", 1)
	end
end

