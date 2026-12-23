Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\answer.lua")
Include("\\script\\missions\\tianchimijing\\floor1\\gamefloor1.lua")
Include("\\script\\lib\\composeex.lua")
--Bonus award - Modified By DinhHQ - 20120405
Include("\\script\\missions\\tianchimijing\\vnextaward.lua")
function main()
	if GetFightState() == 1 then
		DealWithFightPlayer()
	else
		DealWithUnFightPlayer()
	end	
end

function DealWithFightPlayer()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<#><npc> Con đường này đứt đoạn, duy nhất chỉ có Khinh Công mới đi qua được, muốn nhận được năng lực sử dụng Khinh Công, thì hãy đi tìm Đao, Thương, Kiếm bị thất lạc của ta mang đến đây, những loại binh khí này có ở trong Rương Binh Khí trên mặt đất."
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	tinsert(tbDailog, {"Ta đã tìm được rồi", ThrowPlayer})
	tinsert(tbDailog, {"Để ta suy nghĩ đã"})
	CreateNewSayEx(tbDailog.szTitleMsg, tbDailog)
end

function ThrowPlayer()
	local tbOpt = {}
	local szTitle = ""
	local tbFormula =
	{
		szFailMsg = "Ân Thế Cao Nhân: Ngươi đem đến những thứ mà ta không cần đến, ngươi muốn lừa gạt ta ư ?",
		nFreeItemCellLimit = 0,
		szComposeTitle = "",
		tbMaterial = 
		{
			{szName = "Đao ", tbProp = {6, 1, 2592}, nCount = 1},
			{szName = "thương ", tbProp = {6, 1, 2593}, nCount = 1},
			{szName = "Kiếm ", tbProp = {6, 1, 2594}, nCount = 1},
		},
		tbProduct = 
		{
			szName = nil,
			pFun = function (self, nItemCount, szLogTitle)
			end	
		},
		pLimitFun = function (self, nItemCount)
			return 1
		end
	}
	local pCompose = tbActivityCompose:new()
	pCompose:_init(tbFormula, "Đao Thương Kiếm của Thiên Trì Mật cảnh đổi lấy Khinh Công.")
	local nRetCode = pCompose:Compose(1)
	if nRetCode == 1 then
		--Bonus award - Modified By DinhHQ - 20120405
		tbVnExtAward:SetAwardFlag(1)
		SetAForbitSkill(210, 0)
		szTitle = "<#><npc> ha ha , tốt tốt , quả nhiên là đao binh của ta, rõ rồi ,Khinh Công là sử dụng như vầy! ( ngươi có thể sử dụng Khinh Công rồi )"
		tinsert(tbOpt, {"Đa tạ đại hiệp"})
		CreateNewSayEx(szTitle, tbOpt)
	else
	end
end

function DealWithUnFightPlayer()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<#><npc>Tiểu hiệp, ta đã đợi ngươi lâu lắm rồi, ngươi có cần ta đem ngươi vào trong kia không? vòa đó rồi thì không ra được đâu nhé!"
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	tinsert(tbDailog, {"Xin hãy đưa ta vào", TransPlayer})
	tinsert(tbDailog, {"Để ta suy nghĩ đã"})
	CreateNewSayEx(tbDailog.szTitleMsg, tbDailog)
end


function TransPlayer()
	--Bonus award - Modified By DinhHQ - 20120405
	tbVnExtAward:SetAwardFlag(1)
	GameFloor1:MoveToTrap("Điểm truyền tống của Ân Thế Cao Nhân")
end