Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\dailogsys\\dailogsay.lua")

TAB_PHIPHONG = {
	[1] = {
		{szName="Phi phong Lăng Vân", tbProp={0,3465}, nQuality=1, nBindState=-2},
	},
	[2] = {
		{szName="Phi phong Tuyệt Thế", tbProp={0,3466}, nQuality=1, nBindState=-2},
	},
	[3] = {
		{szName="Phi phong cấp Phá Quân ( dịch chuyển tức thời )", tbProp={0,3467}, nQuality=1, nBindState=-2},
	},
	[4] = {
		{szName="Phi phong Ngao tuyết (Dịch chuyển tức thời)", tbProp={0,3468}, nQuality=1, nBindState=-2},
		{szName="Phi phong Ngạo Tuyết (Xác suất hóa giải sát thương)", tbProp={0,3469}, nQuality=1, nBindState=-2},
	},
	[5] = {
		{szName="Phi phong Kinh Lôi (Dịch chuyển tức thời)", tbProp={0,3470}, nQuality=1, nBindState=-2},
		{szName="Phi phong Kinh Lôi (Xác suất hóa giải sát thương)", tbProp={0,3471}, nQuality=1, nBindState=-2},
		{szName="Phi phong Kinh Lôi ( Trọng kích )", tbProp={0,3472}, nQuality=1, nBindState=-2},
	},
	[6] = {
		{szName="Phi phong Ngự Phong (Dịch chuyển tức thời )", tbProp={0,3473}, nQuality=1, nBindState=-2},
		{szName="Phi phong Ngự Phong (Xác suất hóa giải sát thương)", tbProp={0,3474}, nQuality=1, nBindState=-2},
		{szName="Phi phong Ngự Phong (Trọng kích)", tbProp={0,3475}, nQuality=1, nBindState=-2},
	},
	[7] = {
		{szName="Phi Phong Phệ Quang ( dịch chuyển tức thời)", tbProp={0,3476}, nQuality=1, nBindState=-2},
		{szName="Phi Phong Phệ Quang (hóa giải sát thương)", tbProp={0,3477}, nQuality=1, nBindState=-2},
		{szName="Phi Phong Phệ Quang ( trọng kích)", tbProp={0,3478}, nQuality=1, nBindState=-2},
	},
	[8] = {
		{szName="Phi Phong Khấp Thần (dịch chuyển tức thời)", tbProp={0,3479}, nQuality=1, nBindState=-2},
		{szName="Phi Phong Khấp Thần (Hóa Giải Sát Thương)", tbProp={0,3480}, nQuality=1, nBindState=-2},
		{szName="Phi Phong Khấp Thần (Trọng Kích)", tbProp={0,3481}, nQuality=1, nBindState=-2},
	},
	[9] = {
		{szName="Phi phong Kình Thiên ( Dịch chuyển tức thời)", tbProp={0,3482}, nQuality=1, nBindState=-2},
		{szName="Phi phong Kình Thiên (Xác suất hóa giải sát thương)", tbProp={0,3483}, nQuality=1, nBindState=-2},
		{szName="Phi phong Kình Thiên ( Trọng kích)", tbProp={0,3484}, nQuality=1, nBindState=-2},
	},
	[10] = {
		{szName="Phi phong Vô Cực ( Dịch chuyển tức thời)", tbProp={0,3485}, nQuality=1, nBindState=-2},
		{szName="Phi phong Vô Cực (Xác suất hóa giải sát thương)", tbProp={0,3486}, nQuality=1, nBindState=-2},
		{szName="Phi phong Vô Cực ( Trọng kích)", tbProp={0,3487}, nQuality=1, nBindState=-2},
	},
}

function main(nItemIndex)
	dofile("script/global/general/hotrotanthu/item/tuiphiphong.lua")
	local nG,nD,nP,nL,nS,nM = GetItemProp(nItemIndex)
	print(nG,nD,nP,nL,nS,nM)
	if not (TAB_PHIPHONG[nL]) then
		Talk(1, "", "Đẳng cấp phi phong này không được hỗ trợ!")
	return 1 end;
	
	local szTitle = "Mời bạn lựa chọn phi phong:";
	local tbOpt = {}
	for i = 1, getn(TAB_PHIPHONG[nL]) do
		tinsert(tbOpt, {format("%s", TAB_PHIPHONG[nL][i].szName), PhiPhongConfirm, {nItemIndex, TAB_PHIPHONG[nL][i]}})
	end
		tinsert(tbOpt, {"Đóng."})
	CreateNewSayEx(szTitle, tbOpt)
return 1 end

function PhiPhongConfirm(nItemIndex, tbItem)
	tbAwardTemplet:GiveAwardByList(tbItem, "Túi phi phong")
	RemoveItemByIndex(nItemIndex);
end