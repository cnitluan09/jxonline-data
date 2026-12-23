Include("\\script\\activitysys\\npcdailog.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\global\\autoexec_head.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\lib\\log.lua")

local tbEnterNpc = 
{
		szName = "Quan nhắc nhở Hoàng Thành Tư",
		nNpcId = 1747,
		nLevel = 95,
		nMapId = 176,
		szPosPath = "\\settings\\maps\\chrismas\\enternpc.txt",
		szScriptPath = "\\script\\missions\\zhaojingling\\enternpc.lua",
}

function main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Để huấn luyện những đai nội cao thủ mới , để nâng cao chí sỹ giang hồ, Hoàng Thành Tư ta đây chiêu mộ Hòa Kiệt khắp nơi. Nếu như ngươi có ý định báo hiếu cho triều đình, hãy tham gia báo danh hoạt động. Học thành văn võ nghệ, giúp cho Đế Vương Gia. Các hạ võ nghệ đầy mình, bảo kiếm mông trần."
	tbDailog:AddOptEntry("Hoàng Thành Tư huấn luyện cung", xunlianying)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName, tbDailog, nNpcIndex)
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)
	tbDailog:Show()
end

function xunlianying()
	local tbOpt = {}
	tinsert(tbOpt, {"Huấn luyện Mộc Nhân", zhaojingling})
	tinsert(tbOpt, {"Kết thúc đối thoại", oncancel})
	CreateNewSayEx("<npc>Huấn Luyện Cung này là dùng các loại hoạt động để huấn luyện các loại năng lực của ngươi, và sẽ trở thành một trong những đại nội cao thủ, và nhận được ban thưởng của triều đình.", tbOpt)	
end

function zhaojingling()
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\missions\\zhaojingling\\enterdialog.lua", "dialogmain")
	tbLog:PlayerActionLog("TinhNangKey","BaoDanhTruyTimMocNhan")
end

function addenternpc()
	if (TabFile_Load(%tbEnterNpc.szPosPath, %tbEnterNpc.szPosPath) == 0) then
		print("Load TabFile Error!"..%tbEnterNpc.szPosPath)
		return 0
	end
	%tbEnterNpc.nPosX = TabFile_GetCell(%tbEnterNpc.szPosPath, 2, "POSX")
	%tbEnterNpc.nPosY = TabFile_GetCell(%tbEnterNpc.szPosPath, 2, "POSY")
	
	basemission_CallNpc(%tbEnterNpc)
end

function initialize()
	addenternpc()
	DynamicExecute("\\script\\missions\\zhaojingling\\prepare\\preparegame.lua", "PrepareGame:Start")
end

AutoFunctions:Add(initialize)

