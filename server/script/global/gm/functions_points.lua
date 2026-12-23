--IncludeLib("ITEM");
--IncludeLib("TIMER");
--IncludeLib("FILESYS");
--IncludeLib("SETTING");
--IncludeLib("TASKSYS")
--IncludeLib("PARTNER");
--IncludeLib("BATTLE");
--IncludeLib("RELAYLADDER");
--IncludeLib("TONG");
--IncludeLib("LEAGUE");
--Include( "\\script\\task\\system\\task_string.lua" );
--Include("\\script\\task\\newtask\\newtask_head.lua")
--Include("\\script\\lib\\awardtemplet.lua")
--Include("\\script\\lib\\log.lua");
--Include("\\script\\dailogsys\\dailogsay.lua")
--Include("\\script\\dailogsys\\g_dialog.lua")
--Include("\\script\\activitysys\\functionlib.lua")
--Include("\\script\\global\\translife.lua")
--Include("\\script\\global\\fantasygoldequip\\fantasygoldequip_npc.lua");
--Include("\\script\\global\\gm\\ex_lib_head.lua");
--Include("\\script\\global\\gm\\lib_data_table.lua");
--Include("\\script\\global\\gm\\lib_data_table_filelua.lua");

--Include("\\script\\global\\èỉấõểÃàỉ\\Ãẻắ³\\npc\\Âãẩậ_Åẹẫđ.lua"); -- tẩy tủy, cộng điểm nhanh
 Include("\\script\\global\\fuyuan.lua")
tbFunction = {
		{"Nâng cấp độ","level",0,200,"Nhập Cấp Độ:"},
		{"Danh vọng và phúc duyên","danhvong",0,100000,"Nhập Số Lượng:"},
		{"Tiền vạn","tienvan",0,1000,"Nhập Số Lượng:"},
		{"Tiền đồng","tiendong",0,2000,"Nhập Số Lượng:"},
		{"KNB","knb",0,60,"Nhập Số Lượng:"},
		{"Điểm Chân Nguyên và Hộ Mạch Đơn","channguyen",0,100000,"Nhập Số Lượng:"},
		{"Điểm Tiềm Năng","pointtiemnang",0,30000,"Nhập Số Lượng:"},
		{"Điểm Kỹ Năng","pointkynang",0,1000,"Nhập Số Lượng:"},
		{"Tài lãnh đạo","tailanhdao",0,1000000000,"Nhập Số Lượng:"},
		{"Điểm cống hiến","conghien",0,1000000,"Nhập Số Lượng:"},
 }
---------- Lấy các loại điểm----------------
function laydiem()
	dofile("script/global/gm/function_points.lua")
	local szTitle = "Xin chào ! Đại hiệp muốn nhận loại điểm nào1?"
	local tbOpt= {}
	for i = 1 , getn(tbFunction) do
		tinsert(tbOpt, {tbFunction[i][1],askNunber, {tbFunction[i][2], tbFunction[i][3], tbFunction[i][4], tbFunction[i][5]}})
	end
	tinsert(tbOpt, {"Lát nữa quay lại"});
	CreateNewSayEx(szTitle, tbOpt)
end
-------------------------------------------------------------------------
function askNunber(nIndex, nIndex1, nIndex2, nIndex3)
	AskClientForNumber(nIndex, nIndex1, nIndex2, nIndex3) 
end
------------Cấp-------------------
function askNunber1()
	AskClientForNumber("change_phai", 0, 10, "Nhập Số Lượng111:") 
end

function level(nIndex)
	local nCurLevel = GetLevel()
	local nAddLevel = nIndex - nCurLevel
	ST_LevelUp(nAddLevel)
	Msg2Player("Bạn nhận được cấp độ <color=yellow>"..nIndex.."<color>.") 
end

function danhvong(nIndex)
	AddRepute(nIndex)
	FuYuan_Start()
	FuYuan_Add(nIndex)
	Msg2Player("Bạn nhận được "..nIndex.." điểm Danh Vọng và Phúc Duyên.")
end

function tienvan(nIndex)
	local money= nIndex*10000
	Earn(money)
	Msg2Player(format("Bạn nhận được <color=yellow>%d vạn<color>.", nIndex))
end

----------------Điểm Kỹ Năng----------------------------------------
function pointkynang(nIndex)
	AddMagicPoint(nIndex)		---Nhận điểm kỹ năng
	Msg2Player("Bạn nhận được <color=yellow>"..nIndex.."<color> điểm Kỹ Năng.")
end
------------------Điểm Tiềm Năng--------------------------------------
function pointtiemnang(nIndex)
	AddProp(nIndex)		---Nhận điểm tiềm năng
	Msg2Player("Bạn nhận được <color=yellow>"..nIndex.."<color> điểm Tiềm Năng.")
end

---Tien Dong---
function tiendong(nIndex)
	for i = 1, nIndex do
		--AddStackItem(1,4,417,1,1,0,0,0)
		AddItem(4,417,1,1,0,0,0)
	end
	Msg2Player("Bạn nhận được <color=yellow>"..nIndex.." <color>tiền đồng.")
end
------------Tài Lãnh Đạo----------------------------
function tailanhdao(nIndex)
	for i = 1, 250 do
		AddLeadExp(nIndex)
	end
	Msg2Player("Bạn nhận được  <color=yellow>"..nIndex.." <color> điểm exp tài lãnh đạo");
end
------------Điểm Cống Hiến----------------------------
function conghien(nIndex)
	AddContribution(nIndex);
	Msg2Player("Bạn nhận được  <color=yellow>"..nIndex.." <color> điểm cống hiến")
end
----KNB------
function knb(nIndex)
	for i=1, nIndex do
		AddEventItem(343)
	end
Msg2Player("Bạn nhận được <color=yellow>"..nIndex.." <color>KNB.")
end
------------Chân Nguyên----------------------------
function channguyen(nIndex)
	SetTask(4000, GetTask(4000) + nIndex)	
	for i = 1,nIndex do
		AddItem(6, 1, 3203, 0, 0, 0)
	end
	Msg2Player("Nhận được <color=yellow>"..nIndex.." Chân Nguyên và "..nIndex.." Hộ Mạch Đơn")
end