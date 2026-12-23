IncludeLib("SETTING")
Include ("\\script\\lib\\player.lua")
Include ("\\script\\shitu\\shitu.lua")

Include("\\script\\task\\newtask\\map_index.lua")
Include("\\script\\lib\\common.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
tb_teaminfo_master = {"pid","level","name"}
tb_teamtask_master = {TKID_DICHUAN_APPRENTICE_COUNT}

function CheckAndAddMaster(masters, player)
	local degree = GetPlayerDegree(player.pid)
	if(degree == CONST_DEGREE_MASTER or degree == CONST_DEGREE_PREMASTER) then
		local num = GetApprenticeNum(player.name)
		if(not num) then
			return
		end
		if (num < ComputeMasterLoad(player.task[TKID_DICHUAN_APPRENTICE_COUNT])) then
			masters[getn(masters) + 1] = player.name
		end
	end
end

--查找可以成为师父的人
function FindMaster()
	print("Call FindMaster")
	local masters = {}
	/*
	local _,others = getTeamInfo(PlayerIndex,{"pid","level","name"},{TKID_DICHUAN_APPRENTICE_COUNT})
	if(not others) then
		return nil
	end
	for i=1,getn(others) do
		local degree = GetPlayerDegree(others[i].pid)
		if(degree == CONST_DEGREE_MASTER or degree == CONST_DEGREE_PREMASTER) then
			local num =GetApprenticeNum(others[i].name)
			if(not num) then
				return nil
			end
			if(num < ComputeMasterLoad(others[i].task[TKID_DICHUAN_APPRENTICE_COUNT])) then
				tinsert(masters,others[i].name)
			end
		end
	end
	*/
	traversalTeam(PlayerIndex, CheckAndAddMaster, masters, tb_teaminfo_master, tb_teamtask_master)
	if (getn(masters) < 1) then
		return nil
	else
		return masters
	end
end

tb_teaminfo_apprentice = {"level","name"}

function CheckAndAddApprentice(apps, player)
	if (player.level < 80) then
		local job = GetLeagueJob(player.name)
		if(not job) then
			apps[getn(apps) + 1] = player.name
		end
	end
end

--查找可以成为徒弟的人
function FindApprentice()
	print("Call FindApprentice")
	/*
	local _,others = getTeamInfo(PlayerIndex,{"level","name"})
	if(not others) then
		return nil
	end
	local apps = {}
	for i=1,getn(others) do
		if(others[i].level < 80) then
			local job = GetLeagueJob(others[i].name)
			if(not job) then
				tinsert(apps,others[i].name)
			end
		end
	end
	*/
	local apps = {}
	traversalTeam(PlayerIndex, CheckAndAddApprentice, apps, tb_teaminfo_apprentice)
	
	if (getn(apps) < 1) then
		return nil
	else
		return apps
	end
end

--得到徒弟列表界面
function ShoutuList(apps)
	local str = "Xem tình hình của người chơi, chọn 1 người thích hợp làm đồ đệ của bạn:"
	local btn = {}
	-- local apps = FindApprentice()
	if(not apps) then
		Msg2Player("Không có đồ đệ thích hợp.")
		return
	end
	for i=1,getn(apps) do
		tinsert(btn,"Xem tin tức  "..safeshow(apps[i]).." tin tức của/#XuanTudi('"..safestr(apps[i]).."')")
	end
	tinsert(btn,"Đóng/Quit")
	Say(str,getn(btn),btn)
	return
end

function CallBack_ShoutuList()
	local apps = FindApprentice()
	ShoutuList(apps)
end

--得到可以做师父的人员列表
function BaishiList(masters)
	print("Call BaishiList()")
	local str = "Tra xem tình hình của người chơi, chọn 1 người thích hợp làm sư phụ của bạn:"
	local btn = {}
	-- local masters = FindMaster()
	if(not masters) then
		print("Master can not found.")
		return
	end
	for i=1,getn(masters) do
		tinsert(btn,"Xem tin tức  "..safeshow(masters[i]).." tin tức của/#XuanShifu('"..safestr(masters[i]).."')")
	end
	tinsert(btn,"Đóng/Quit")
	Say(str,getn(btn),btn)
	return
end

function CallBack_BaishiList()
	local masters = FindMaster()
	BaishiList(masters)
end

tb_playerinfo_tudi = {"level","sex"}
tb_playertask_tudi = {TKID_MASTER_COUNT}
tb_playertemp_tudi = {TTKID_APPRENTICE_FLAG,TTKID_RECRUIT_FLAG}

--了解能够成为徒弟的人选的信息
function XuanTudi(playerName)
	local pid = SearchPlayer(playerName)
	if(FALSE(pid)) then
		Msg2Player(playerName.."Hiện không biết tung tích.")
		return
	end
	-- local app = getPlayerInfo(pid,{"level","sex"},{TKID_MASTER_COUNT},{TTKID_APPRENTICE_FLAG,TTKID_RECRUIT_FLAG})
	local app = getPlayerInfo(pid, tb_playerinfo_tudi, tb_playertask_tudi, tb_playertemp_tudi)
	local str = safeshow(playerName)..":"..sex2Word(app.sex).."<enter>"
	if(app.level <= 25) then
		str = str.."Hiện đẳng cấp ở cấp dưới 26"
	elseif(app.level < 50) then
		str = str.."Hiện đẳng cấp ở cấp dưới 50 "
	elseif(app.level < 65) then
		str = str.."Hiện đẳng cấp ở cấp dưới 65 "
	elseif(app.level < 75) then
		str = str.."Hiện đẳng cấp ở cấp dưới 75 "
	elseif(app.level < 80) then
		str = str.."Hiện đẳng cấp ở cấp dưới 80"
	else
		str = str.."Hiện đẳng cấp ở cấp 80 trở lên, "
	end
	if(app.task[TKID_MASTER_COUNT] ==0) then
		str = str.."chưa bái qua sư phụ, "
	else
		str = str.."đã bái sư "..tostring(app.task[TKID_MASTER_COUNT]).." sư phụ, "
	end
	if(FALSE(GetShituLeagueId(playerName))) then
		UpdatePlayerSelfLilian(pid)
	end
	if(GetPlayerLilianCount(pid)==0) then
		str = str.."trước nay chưa trãi qua nhiệm vụ thí luyện giang hồ nào."
	else
		str = str.."đã hoàn thành"..tostring(GetPlayerLilianCount(pid)).." việc thí luyện giang hồ."
	end
	if(app.tasktmp[TTKID_APPRENTICE_FLAG]==FileName2Id(GetName())) then
		str = str.."<enter> hiện đã bái bạn làm sư phụ. Hãy sử dụng chức năng <color=yellow>Thu nhận đệ tử<color> trong <color=green>Sư đồ thiếp<color> để trả lời."
	end
	if(app.tasktmp[TTKID_RECRUIT_FLAG] == FileName2Id(GetName())) then
		str = str.."<enter> hiện đã nhận  làm đồ đệ, đang đợi sự trả lời của "
	end
	/*
	local btn = {
		"nhận "..safeshow(playerName).." làm đồ đệ/#Shoutu('"..safestr(playerName).."')",
		"Trở lại/CallBack_ShoutuList",
		"Đóng/Quit"
	}
	Say(str,getn(btn),btn)
	*/
	Say(str,
		3,
		"nhận "..safeshow(playerName).." làm đồ đệ/#Shoutu('"..safestr(playerName).."')",
		"Trở lại/CallBack_ShoutuList",
		"Đóng/Quit")	
	return
end

tb_playerinfo_shifu = {"sex"}
tb_playertask_shifu = {TKID_APPRENTICE_COUNT, TKID_DICHUAN_APPRENTICE_COUNT, TKID_ZHIXI_APPRENTICE_COUNT, TKID_NORMAL_APPRENTICE_COUNT}

function XuanShifu(playerName)
	local pid = SearchPlayer(playerName)
	if(FALSE(pid)) then
		Msg2Player(playerName.."Hiện không biết tung tích.")
		return
	end
	-- local master = getPlayerInfo(pid,{"sex"},{TKID_APPRENTICE_COUNT,TKID_DICHUAN_APPRENTICE_COUNT,TKID_ZHIXI_APPRENTICE_COUNT,TKID_NORMAL_APPRENTICE_COUNT})
	local master = getPlayerInfo(pid, tb_playerinfo_shifu, tb_playertask_shifu)
	local btn = {
		"bái "..safeshow(playerName).."làm sư phụ /#Baishi('"..safestr(playerName).."')",
		"Trở lại/CallBack_BaishiList",
		"Đóng/Quit"
	}
	local str = safeshow(playerName)..":"..sex2Word(master.sex).."<enter>"
	st_print("XuanShifu(): "..GetName().."master: "..str);
	local lid = GetShituLeagueId(playerName)
	if(FALSE(lid) and FALSE(master.task[TKID_APPRENTICE_COUNT])) then
		str = str.."Đến nay, chưa làm qua sư phụ."
		Say(str,getn(btn),btn)
		return
	end
	str = str.."Đến nay, đã thu nhận "..tostring(master.task[TKID_APPRENTICE_COUNT]).." đồ đệ,"
	str = str.." trong đó huấn luyện thành công "..tostring(master.task[TKID_DICHUAN_APPRENTICE_COUNT]).." đích truyền đệ tử, "
	str = str..tostring(master.task[TKID_ZHIXI_APPRENTICE_COUNT]).." trực hệ đệ tử, "
	str = str..tostring(master.task[TKID_NORMAL_APPRENTICE_COUNT]).." phổ thông đệ tử."
	str = str.."Hiện tại, "..playerName.."tổng có thể dẫn dắt "..ComputeMasterLoad(master.task[TKID_DICHUAN_APPRENTICE_COUNT]).." đồ đệ,"
	str = str.." Hơn nữa, hiện đã thu nhận "..tostring(GetApprenticeNum(playerName)).." đồ đệ."
	Say(str,getn(btn),btn)
	return
end

function Baishi(master) --徒弟触发
	print("Call Baishi("..tostring(master)..").")
	local pid = SearchPlayer(master)
	if(FALSE(pid)) then
		Msg2Player("Xin lỗi! "..master.."Hiện không biết tung tích.")
		return
	end
	SetTaskTemp(TTKID_APPRENTICE_FLAG,FileName2Id(master))
	if(GetTaskTemp(TTKID_APPRENTICE_FLAG)==GetTaskTemp(TTKID_RECRUIT_FLAG)) then
		SetTaskTemp(TTKID_APPRENTICE_FLAG,0)
		SetTaskTemp(TTKID_RECRUIT_FLAG,0)
		--检查师父的土地容量
		local load = ComputeMasterLoad(callPlayerFunction(pid,GetTask,TKID_DICHUAN_APPRENTICE_COUNT))
		local appNum = GetApprenticeNum(master)
		if(not appNum) then
			print(" khác thường, master đột nhiên chưa bái sư.")
			return
		end
		if(load <= appNum) then --人数已满，不能再拜师
			Msg2Player(master.."Hiện đã dẫn đến quá nhiều đệ tử, không liệu nổi bạn rồi.")
			sendMessage(pid,"Bạn hiện đã thu nhận quá nhiều đệ tử, đã lo không xuể "..GetName().." ")
			return
		end
		Msg2Player(master.." đã đồng ý thu nhận bạn làm đồ đệ, đợi hệ thống xây dựng quan hệ sư đồ của các bạn.")
		sendMessage(pid,"Bạn đã đồng ý thu nhận "..GetName().." làm đồ đệ, đợi hệ thống xây dựng quan hệ sư đồ của các bạn.")
		SetTaskTemp(TTKID_RECRUIT_FLAG,0)
		SetTaskTemp(TTKID_APPRENTICE_FLAG,0)
		--AddGlobalNews("恭喜"..GetName().."拜入"..master.."的门下，成为"..master.."的弟子。")
		UpdatePlayerSelfLilian(PlayerIndex)
		BuildRelationship(GetName(),master)
		return
	end
	Msg2Player("Bạn định bái "..master.." làm sư phụ, đang đợi trả lời...")
	sendMessage(pid,GetName().." định bái bạn làm sư phụ, xin sử dụng chức năng <color=yellow>thu nhận đệ tử<color> trong <color=green>Sư đồ thiếp<color> để trả lời.")
	return
end

tb_playertemp_shoutu = {TTKID_APPRENTICE_FLAG,TTKID_RECRUIT_FLAG}

function Shoutu(apprentice) --师父触发
	print("Call Shoutu("..tostring(apprentice)..").")
	local pid = SearchPlayer(apprentice)
	if(FALSE(pid)) then
		Msg2Player("Xin lỗi! "..apprentice.."Hiện không biết tung tích.")
		return
	end
	
	if checkTudiLimit()~=1 then
		Say("Xin lỗi! Nội trong 7 ngày mỗi người chỉ có thể nhận 5 đồ đệ!", 0);
		return
	end;
	
	setPlayerTaskTemp(pid,{[TTKID_RECRUIT_FLAG]=FileName2Id(GetName())})
	-- local appinfo = getPlayerInfo(pid,nil,nil,{TTKID_APPRENTICE_FLAG,TTKID_RECRUIT_FLAG})
	local appinfo = getPlayerInfo(pid,nil,nil,tb_playertemp_shoutu)
	if(not appinfo) then
		return
	end
	if(appinfo.tasktmp[TTKID_APPRENTICE_FLAG]==appinfo.tasktmp[TTKID_RECRUIT_FLAG]) then
		callPlayerFunction(pid,SetTask,TTKID_APPRENTICE_FLAG,0)
		callPlayerFunction(pid,SetTask,TTKID_RECRUIT_FLAG,0)
		print("thu nhận đệ tử ")
		local load = ComputeMasterLoad(GetTask(TKID_DICHUAN_APPRENTICE_COUNT))
		local appNum = GetApprenticeNum(GetName())
		if(not appNum) then
			print("khác thường, người này đột nhiên không bái sư ")
			return
		end
		if(load <= appNum) then --人数已满，不能再拜师
			Msg2Player("Bạn hiện đã thu nhận quá nhiều đệ tử, đã lo không xuể "..apprentice.." ")
			sendMessage(pid,GetName().."Hiện đã dẫn đến quá nhiều đệ tử, không liệu nổi bạn rồi.")
			return
		end
		
		-- 写入徒弟数据
		writeTudiLimit();
		
		Msg2Player("Bạn đã đồng ý thu nhận "..apprentice.." làm đồ đệ, đợi hệ thống xây dựng quan hệ sư đồ của các bạn.")
		sendMessage(pid,GetName().." đã đồng ý thu nhận bạn làm đồ đệ, đợi hệ thống xây dựng quan hệ sư đồ của các bạn.")
		callPlayerFunction(pid,SetTaskTemp,TTKID_APPRENTICE_FLAG,0)
		callPlayerFunction(pid,SetTaskTemp,TTKID_RECRUIT_FLAG,0)
		--AddGlobalNews("恭喜"..apprentice.."拜入"..GetName().."的门下，成为"..GetName().."的弟子。")
		UpdatePlayerSelfLilian(pid)
		BuildRelationship(apprentice,GetName())
		return
	end
	
	-- 写入徒弟数据
	writeTudiLimit();
	
	Msg2Player("Bạn định thu nhận"..apprentice.." làm đồ đệ, đang đợi trả lời...")
	sendMessage(pid,GetName().."định thu nhận bạn làm đồ đệ. Hãy sử dụng chức năng <color=green>Bái sư<color> trong <color=green>Sư đồ thiếp"..GetName().."<color> trả lời.")
	return
end

function MasterDialog()
	local btn = {}
	local masterName = GetName()
	local num = GetApprenticeNum(masterName)
	if(not num) then 
		print("Bạn đã là Sư phụ rồi! Còn bái sư gì nữa chứ!")
		return
	end
	if(FindApprentice() and 
		num < ComputeMasterLoad(GetTask(TKID_DICHUAN_APPRENTICE_COUNT))) then
		tinsert(btn,"thu nhận đệ tử /CallBack_ShoutuList")
	end
	if(GetEnableChushiApps(masterName)) then
		tinsert(btn,"Đồ đệ xuất sư /ChushiList")
	end
	if(GetHaveNewLilianApps(masterName)) then
		tinsert(btn,"Tra xem rèn luyện giang hồ của đồ đệ/LilianList")
	end
	if(num > 0 ) then
		tinsert(btn,"Tra tin tức đồ đệ/TudiInfoList")
		tinsert(btn,"Hủy bỏ quan hệ đồ đệ/BreakTuList")
	end
	tinsert(btn,"Xem thông tin cá nhân/SfChaShifu")
	tinsert(btn,"Tìm hiểu Sư đồ thiếp/AboutShituCard")
	tinsert(btn,"Đóng/Quit")
	local str = "Hãy chọn thao tác tương quan của sư phụ:"
	Say(str,getn(btn),btn)
	return
end

function BreakTuList()
	local apps = GetApprentice(GetName())
	if(not apps) then
		Msg2Player("Bạn không có bất cứ sư đồ nào.")
		return
	end
	local btn={}
	for i=1,getn(apps) do
		tinsert(btn,"Hủy bỏ quan hệ sư đồ với "..safeshow(apps[i]).."./#ShiConform('"..safestr(apps[i]).."')")
	end
	tinsert(btn,"Trở lại/MasterDialog")
	tinsert(btn,"Đóng/Quit")
	local str = "Bạn muốn hủy bỏ quan hệ sư đồ với đồ đệ nào?"
	Say(str,getn(btn),btn)
	return
end

function ShiConform(appName)
	Say("Bạn muốn hủy bỏ "..safeshow(appName).."quan hệ sư đồ giữa  ? ",
		2,
		"Xác nhận/#BreakShituLeague('"..safestr(appName).."')",
		"Hủy bỏ /BreakTuList")
	return
end

function TuConform()
	local playerName = GetName();
	local btn = {
		"Xác nhận/#BreakShituLeague('"..safestr(playerName).."')",
		"Hủy bỏ /ApprenticeDialog"
	}
	
	local masterName = GetMaster(playerName)
	if (masterName == nil) then
		local lid = GetShituLeagueId(playerName)
		if(TRUE(lid)) then -- 师父不存在，但战队存在
			Say("Sư phụ của bạn đã mất tích, bạn quyết định hủy bỏ quan hệ sư đồ với sư phụ?",getn(btn),btn)
		else
			print("Quan hệ Sư đồ không tồn tại.")
		end
	else		
		Say("Bạn muốn hủy bỏ "..safeshow(masterName).."quan hệ sư đồ của ??",getn(btn),btn)
	end
	return
end

function TudiInfoList()
	local apps = GetApprentice(GetName())
	if(not apps) then
		Msg2Player("Bạn không có bất cứ sư đồ nào.")
		return
	end
	local btn={}
	local pid = 0;
	local state = 0;
	for i=1,getn(apps) do
		pid = SearchPlayer(apps[i])
		if (pid > 0) then
			state = callPlayerFunction(pid,GetTask,TKID_GOLD_APPRENTICE);
			if (state == 1 or state == 2) then
				tinsert(btn,"Xem tin tức  "..safeshow(apps[i]).."Tin tức tương quan của (Đệ tử Hoàng Kim) /#TudiInfo('"..safestr(apps[i]).."')")
			else
				tinsert(btn,"Xem tin tức  "..safeshow(apps[i]).."./#TudiInfo('"..safestr(apps[i]).."')")
			end
		end
	end
	tinsert(btn,"Trở lại/MasterDialog")
	tinsert(btn,"Đóng/Quit")
	local str = "Bạn muốn xem tin tức của đồ đệ nào?"
	Say(str,getn(btn),btn)
	return
end

--查看徒弟历练时的徒弟列表
function LilianList()
	local apps = GetHaveNewLilianApps(GetName())
	if(not apps) then
		Msg2Player("Cho đến nay, chưa có sư đồ nào trãi qua rèn luyện giang hồ mới.")
		return
	end
	local btn={}
	for i=1,getn(apps) do
		tinsert(btn,safeshow(apps[i][1]).."Đã hoàn thành mới!"..apps[i][2].."nhiệm vụ rèn luyện!/#ChaLilian('"..safestr(apps[i][1]).."')")
	end
	tinsert(btn,"Trở lại/MasterDialog")
	tinsert(btn,"Đóng/Quit")
	local str = "Bạn muốn xem rèn luyện giang hồ của đồ đệ nào?"
	Say(str,getn(btn),btn)
	return
end

tb_playerinfo_lilian = {TTKID_SELF_LILIAN_FLAG,TTKID_MASTER_LILIAN_FLAG}

function ChaLilian(appName) --师父触发
	local appIdx = SearchPlayer(appName)
	if(FALSE(appIdx)) then
		Msg2Player(appName.."Không biết tung tích.")
		return
	end
	setPlayerTaskTemp(appIdx,{[TTKID_MASTER_LILIAN_FLAG]=1})
	-- local appinfo = getPlayerInfo(appIdx,nil,nil,{TTKID_SELF_LILIAN_FLAG,TTKID_MASTER_LILIAN_FLAG})
	local appinfo = getPlayerInfo(appIdx, nil, nil, tb_playerinfo_lilian)
	if(not appinfo) then
		return
	end
	if(appinfo.tasktmp[TTKID_SELF_LILIAN_FLAG]==appinfo.tasktmp[TTKID_MASTER_LILIAN_FLAG] and appinfo.tasktmp[TTKID_SELF_LILIAN_FLAG]~=0) then
		Msg2Player("Bạn trả lời bắt đầu tra xem "..appName.."rèn luyện giang hồ của")
		sendMessage(appIdx,GetName().."trả lời bắt đầu tra xem rèn luyện giang hồ của bạn.")
		setPlayerTaskTemp(appIdx,{[TTKID_SELF_LILIAN_FLAG]=0,[TTKID_MASTER_LILIAN_FLAG]=0})
		UpdatePlayerLilian(appIdx)
		PayLilianBonus(appIdx,PlayerIndex)
		return
	end
	Msg2Player("Bạn muốn tra xem "..appName.." rèn luyện giang hồ của  , đang đợi phục mệnh")
	sendMessage(appIdx,GetName().."Cần tra xem rèn luyện giang hồ của, xin sử dụng chức năng <color=green>Phục mệnh sư phụ<color> trong <color=yellow>Sư đồ thiếp<color> để trả lời.")
	return
end

function FuLilian(masterName) --徒弟调用
	local masterIdx = SearchPlayer(masterName)
	if(FALSE(masterIdx)) then
		Msg2Player(masterName.."Không biết tung tích.")
		return
	end
	SetTaskTemp(TTKID_SELF_LILIAN_FLAG,1)
	if(GetTaskTemp(TTKID_SELF_LILIAN_FLAG)==GetTaskTemp(TTKID_MASTER_LILIAN_FLAG) and GetTaskTemp(TTKID_SELF_LILIAN_FLAG)~=0) then
		Msg2Player("Bạn cần phục mệnh với "..masterName..", để bạn chơi xem rèn luyện giang hồ của bạn")
		sendMessage(masterIdx,GetName().."cần phục mệnh với bạn, bạn bắt đầu tra xem rèn luyện giang hồ của bạn chơi!")
		setPlayerTaskTemp(PlayerIndex,{[TTKID_SELF_LILIAN_FLAG]=0,[TTKID_MASTER_LILIAN_FLAG]=0})
		UpdatePlayerLilian(PlayerIndex)
		PayLilianBonus(PlayerIndex,masterIdx)
		return
	end
	Msg2Player("Bạn cần phục mệnh với"..masterName..", đang đợi bạn chơi tra xem rèn luyện giang hồ của bạn.")
	sendMessage(masterIdx,GetName().."cần phục mệnh với bạn. Hãy sử dụng chức năng <color=green>Tra xem rèn luyện giang hồ của đồ đệ<color> trong <color=yellow >Sư đồ thiếp<color>để trả lời.")
	return
end

function SendBaiShiBidding()
	local mapid, x, y = GetWorldPos();
	local myMapName, myMapX, myMapY = tl_getMapInfo(mapid);
	local str = "người chơi mới ["..GetName().."] tư chất hơn người! Xuất sư nhớ đừng làm hổ danh sư phụ nhé!"
	if (myMapName ~= 0) then
		x = floor(x / 8);
		y = floor(y / 16);
		AddLocalNews(str.."người có ý hãy đến ["..myMapName.."]("..x..", "..y..")");
	else
		AddLocalNews(str.."người quan tâm, xin liên hệ với ");
	end
	
	-- 标记：2 - 发过拜师公告
	SetTask(TKID_GOLD_APPRENTICE, 2);
end

function ApprenticeDialog()
	print("Call ApprenticeDialog")
	local btn = {}
	
	local lvl = GetLevel()
	if (lvl < 80 and GetTask(TKID_GOLD_APPRENTICE) == 1) then
		tinsert(btn,"Phát thông báo bái sư trên tần số thế giới/SendBaiShiBidding")
	end
	
	if(lvl < 80) then
		tinsert(btn,"nhận được năng lực sư phụ cho bạn/GetAbility")
	else
		local master = GetMaster(GetName())
		if(TRUE(SearchPlayer(master))) then
			tinsert(btn,"xuất sư /TudiChushi")
		end
	end
	if(TRUE(HaveNewLilian(PlayerIndex))) then
		tinsert(btn,"phục mệnh với sư phụ /Fuming")
	end
	tinsert(btn,"Xem tình hình học nghệ /ChaSelfInfo")
	tinsert(btn,"Tìm hiểu tin tức sư phụ /TdChaShifu")
	tinsert(btn,"Hủy bỏ quan hệ đồ đệ/TuConform")
	tinsert(btn,"Tìm hiểu Sư đồ thiếp/AboutShituCard")
	-- VN_MODIFY_20060427
	-- 关闭黄金师徒卡(说明)
	-- tinsert(btn,"了解黄金师徒卡(特性说明)/AboutShituGoldCard")
	tinsert(btn,"Đóng/Quit")
	local str = "Hãy lựa chọn thao tác liên quan của đồ đệ:"
	Say(str,getn(btn),btn)
	return	
end

function ChushiList()
	local apps = GetEnableChushiApps(GetName())
	if(not apps) then
		Msg2Player("Hiện không có đệ tử thích hợp có thể xuất sư.")
		return
	end
	local btn={}
	for i=1,getn(apps) do
		tinsert(btn,safeshow(apps[i][1]).."["..apps[i][2].."cấp] Hiện đã có thể xuất sư /#ShiChushi('"..safestr(apps[i][1]).."')")
	end
	tinsert(btn,"Trở lại/MasterDialog")
	tinsert(btn,"Đóng/Quit")
	local str = "Bạn muốn đồ đệ nào xuất sư?"
	Say(str,getn(btn),btn)
	return
end

function ShiChushi(appName)
	local appIdx = SearchPlayer(appName)
	if(FALSE(appIdx)) then
		Msg2Player(appName.."Không biết tung tích, xem ra tạm thời không thể để đồ đệ xuất sư.")
		return
	end
	local app = getPlayerInfo(appIdx,{"level"})
	if(app.level <80) then
		Msg2Player(appName.."năng lực của   chưa đủ trình độ xuất sư. Hay là đợi 2 năm sau nhé!")
		return
	end
	setPlayerTaskTemp(appIdx,{[TTKID_MASTER_CHUSHI]=1})
	app = getPlayerInfo(appIdx,nil,nil,{TTKID_APPRENTICE_CHUSHI,TTKID_MASTER_CHUSHI})
	if(app.tasktmp[TTKID_MASTER_CHUSHI]== app.tasktmp[TTKID_APPRENTICE_CHUSHI] and app.tasktmp[TTKID_APPRENTICE_CHUSHI]~=0) then
		Msg2Player(appName.."đã vượt trội hơn thầy, bạn vô cùng vui mừng, quyết định cho "..appName.." xuất sư.")
		sendMessage(appIdx,GetName().." đã đồng ý để bạn xuất sư, cuối cùng bạn cũng có thể làm nên chuyện lẫy lừng!")
		--AddGlobalNews("恭喜"..appName.."学艺已成，从"..GetName().."门下出师。")
		OutShituLeague(appName,GetName())
		return
	end
	Msg2Player("Bạn cảm thấy"..appName.."Thông minh lanh lợi, chớp mắt đã không còn gì dạy đệ tử nữa, quyết định để đệ tử xuất sư,"..appName.."trong lúc suy nghĩ...")
	sendMessage(appIdx,GetName().."cảm thấy bạn đã ưu tú hơn thầy chớp mắt đã không còn gì dạy bạn nữa, quyết định để bạn xuất sư, đang đợi quyết định của bạn...")
	return
end

function TudiChushi() --徒弟激活
	local masterName = GetMaster(GetName())
	if(not masterName) then --师父不在
		Msg2Player("Bạn không có sư phụ, xuất sư gì chứ?")
		return
	end
	local masterIdx = SearchPlayer(masterName)
	if(FALSE(masterIdx)) then
		Msg2Player("Sư phụ đã đi mất, không thể xuất sư.")
		return
	end
	if(GetLevel() <80) then
		Msg2Player("Năng lực của bạn chưa đủ để xuất sư! Hãy tiếp tục khổ luyện thêm 2 năm.")
		return
	end
	SetTaskTemp(TTKID_APPRENTICE_CHUSHI,1)
	if(GetTaskTemp(TTKID_APPRENTICE_CHUSHI)==GetTaskTemp(TTKID_MASTER_CHUSHI) and GetTaskTemp(TTKID_MASTER_CHUSHI)~=0) then
		Msg2Player("được sư phụ bồi dưỡng nhiều năm, cuối cùng bạn học đã thành, dự định ra ngoài tự lập!")
		sendMessage(masterIdx,GetName().."được sư phụ bồi dưỡng nhiều năm, cuối cùng học đã thành, dự định ra ngoài tự lập!")
		--AddGlobalNews("恭喜"..GetName().."学艺已成，从"..masterName.."门下出师。")
		OutShituLeague(GetName(),masterName)
		return
	end
	Msg2Player("Bạn cảm thấy học nghệ đã thành xin"..masterName.."xuất sư, đang đợi sư phụ trả lời...")
	sendMessage(masterIdx,GetName().."cảm thấy học nghệ đã thành, xin bạn xuất sư. Hãy sử dụng chức năng <color=green>Đồ đệ xuất sư<color> trong <color=yellow>Sư đồ thiếp<color> trả lời.")
	return	
end

function Fuming()
	local masterName = GetMaster(GetName())
	FuLilian(masterName)
	return
end

function GetAbility()
	if(GetLevel()>80) then
		Msg2Player("Bản lĩnh của bạn đã học được kha khá, không cần dựa dẫm vào sư phụ nữa!")
		return
	end
	AddSkillState(531,10,1,30*60*18)
	AddSkillState(461,1, 1,30*60*18)
	Msg2Player("Bạn đã sử dụng năng lực tăng đôi điểm kinh nghiệm mà sư phụ cho bạn!")
	return
end

function TudiInfo(appName)  --师父查徒弟信息
	local pid = SearchPlayer(appName)
	if(FALSE(pid)) then
		Msg2Player(appName.."Không biết tung tích, không thể nhận được tin tức của")
		return
	end
	local sex = callPlayerFunction(pid,GetSex)
	local str
	if(FALSE(sex)) then --男
		str = "<link=image[0,0]:\\spr\\Ui3\\玩家肖像\\肖像\\001.spr>"
	else
		str = "<link=image[0,0]:\\spr\\Ui3\\玩家肖像\\肖像\\003.spr>"
	end
	str = str..appName.."<link>:"..sex2Word(sex).."<enter>"
	local joinLvl = callPlayerFunction(pid,GetTask,TKID_ENTER_LEVEL)
	str = str.."Khi bạn ở "..tostring(joinLvl).."cấp...của..., thu nhận bạn chơi làm đồ đệ, "
	local masterCount = callPlayerFunction(pid,GetTask,TKID_MASTER_COUNT)
	if(masterCount<=1) then
		str = str.."Bạn đã là người thầy đầu tiên của bạn chơi, "
		if(joinLvl<=25) then
			str = str.."Bạn chơi là đệ tử <color=yellow>Đích truyền<color> của bạn."
		else
			str = str.."Bạn chơi là đệ tử <color=green>trực hệ<color>của bạn."
		end
	else
		str = str.."Lúc trước, bạn chơi đã bái "..tostring(masterCount-1).." làm sư phụ, "
	end
	local appLvl = callPlayerFunction(pid,GetLevel)
	if(appLvl<80) then
		str = str.."Hiện tại đẳng cấp của bạn chơi đạt"..tostring(appLvl).."cấp.<enter>"
	else
		str = str.."Hiện tại bạn chơi đạt"..tostring(appLvl).."cấp. Bạn có thể bảo đệ tử tự mình phiêu bạt giang hồ.<enter>"
	end
	local lilianCount = GetPlayerLilianCount(pid)
	local newllc = HaveNewLilian(pid)
	if(lilianCount<1) then
		if(TRUE(newllc)) then
			str = str..appName.."đã hoàn thành như sau<color=yellow>"..newllc.."<color> Nhiệm vụ thí luyện giang hồ, đang đợi bạn kiểm tra:<enter>"
			local newll = GetNewLLInfo(GetPlayerNewLilian(pid))
			for i=1,getn(newll) do
				str = str.."  "..newll[i].."<enter>"
			end
		else
			str = str.."đến nay, "..appName.."còn 1 việc chưa thành."
		end
	else
		local masterllCount = GetPlayerMasterLilianCount(pid)
		if(FALSE(masterllCount)) then --还没复命任何历练
			if(TRUE(newllc)) then
				str = str.."Hiện tại"..appName.."đã hoàn thành như sau<color=yellow>"..newllc.."<color> Nhiệm vụ thí luyện giang hồ, đang đợi bạn kiểm tra:<enter>"
				local newll = GetNewLLInfo(GetPlayerNewLilian(pid))
				for i=1,getn(newll) do
					str = str.."  "..newll[i].."<enter>"
				end
			end
			str = str.."Trước kia, "..appName.."đã hoàn thành."..lilianCount.."nhiệm vụ thí luyện giang hồ, "
			str = str.."nhưng ở tên tuổi của bạn, chưa hoàn thành nhiệm vụ thí luyện giang hồ nào.<enter>"
		else
			if(TRUE(newllc)) then
				str = str..appName.."đã hoàn thành như sau<color=yellow>"..newllc.."<color> Nhiệm vụ thí luyện giang hồ, đang đợi bạn kiểm tra:<enter>"
				local newll = GetNewLLInfo(GetPlayerNewLilian(pid))
				for i=1,getn(newll) do
					str = str.."  "..newll[i].."<enter>"
				end
			end
			str = str.."Trước kia, "..appName.."còn hoàn thành"..lilianCount.."nhiệm vụ thí luyện giang hồ, "
			str = str.."Trong số nhiệm vụ hoàn thành mà bạn có như<color=green>"..masterllCount.."<color> nhiệm vụ thí luyện giang hồ:<enter>"
			local masterLilian = GetLLFinishedInfo(GetPlayerMasterLilian(pid))
			for i=1,getn(masterLilian) do
				str = str.."  "..masterLilian[i].."<enter>"
			end
		end
	end
	local unfinishedLilian = GetLLUnfinishedInfo(GetPlayerLilian(pid))
	if(unfinishedLilian) then
		str = str.."bạn chơi hiện còn<color=red>"..getn(unfinishedLilian).."<color>việc chưa phục mệnh với bạn, phân biệt là:<enter>"
		for i=1,getn(unfinishedLilian) do
			str = str.."  "..unfinishedLilian[i].."<enter>"
		end
	else
		str = str.."Đệ tử đã hoàn thành tất cả nhiệm vụ thí luyện giang hồ!"
	end
	local btn = {
		"Trở lại/TudiInfoList",
		"Đóng/Quit"
	}
	if(TRUE(newllc)) then
		tinsert(btn,1,"Tra xem"..appName..", Đệ tử đã hoàn thành"..newllc.."nhiệm vụ /#ChaLilian('"..safestr(appName).."')")
	end
	Describe(str,getn(btn),btn)
	return
end

function ChaSelfInfo() --徒弟查自己的信息
	local str
	if(FALSE(GetSex())) then --男
		str = "<link=image[0,0]:\\spr\\Ui3\\玩家肖像\\肖像\\001.spr>"
	else
		str = "<link=image[0,0]:\\spr\\Ui3\\玩家肖像\\肖像\\003.spr>"
	end
	str = str..GetName().."<link>:"..sex2Word(GetSex()).."<enter>"
	
	local master = GetMaster(GetName())
	master = master or ""
	str = str.."Khi bạn đạt "..tostring(GetTask(TKID_ENTER_LEVEL)).."cấp, bái nhập lương sư "..master.."sư môn của, "
	local masterCount = GetTask(TKID_MASTER_COUNT)
	if(masterCount<=1) then
		str = str.."Bạn chơi là người thầy đầu tiên của bạn."
	else
		str = str.."Trước kia, bạn đã bái "..tostring(masterCount-1).." làm sư phụ "
	end
	local myLvl = GetLevel()
	if(myLvl<80) then
		str = str.."Hiện tại đẳng cấp của bạn được nâng đến"..tostring(myLvl).."cấp.<enter>"
	else
		str = str.."Hiện tại bạn đạt"..tostring(myLvl)..". Đạt yêu cầu xuất sư.<enter>"
	end
	local lilianCount = GetLilianCount()
	local newllc = HaveNewLilian(PlayerIndex)
	if(lilianCount<1) then
		if(TRUE(newllc)) then
			str = str.."bạn đã hoàn thành <color=yellow>"..newllc.."<color> nhiệm vụ thí luyện giang hồ, đang chờphục mệnh với sư phụ:<enter>"
			local newll = GetNewLLInfo(GetPlayerNewLilian(PlayerIndex))
			for i=1,getn(newll) do
				str = str.."  "..newll[i].."<enter>"
			end
		else
			str = str.."đến nay, bạn còn 1 việc chưa thành."
		end
	else
		local masterllCount = GetMasterLilianCount()
		if(FALSE(masterllCount)) then --未在我名下完成了任务  
			if(TRUE(newllc)) then
				str = str.."Hiện bạn đã hoàn thành <color=yellow>"..newllc.."<color> nhiệm vụ thí luyện giang hồ, đang chờphục mệnh với sư phụ:<enter>"
				local newll = GetNewLLInfo(GetPlayerNewLilian(PlayerIndex))
				for i=1,getn(newll) do
					str = str.."  "..newll[i].."<enter>"
				end
			end
			str = str.."Trước kia, bạn đã hoàn thành."..lilianCount.."nhiệm vụ thí luyện giang hồ, "
			str = str.."nhưng dưới tên tuổi của sư phụ, bạn chưa hoàn thành nhiệm vụ thí luyện giang hồ nào.<enter>"
		else
			if(TRUE(newllc)) then
				str = str.."bạn đã hoàn thành <color=yellow>"..newllc.."<color> nhiệm vụ thí luyện giang hồ, đang chờphục mệnh với sư phụ:<enter>"
				local newll = GetNewLLInfo(GetPlayerNewLilian(PlayerIndex))
				for i=1,getn(newll) do
					str = str.."  "..newll[i].."<enter>"
				end
			end
			str = str.."Trước kia, bạn đã hoàn thành."..lilianCount.."nhiệm vụ thí luyện giang hồ, "
			str = str.."trong số nhiệm vụ hoàn thành như sau<color=green>"..masterllCount.."<color> nhiệm vụ thí luyện giang hồ:<enter>"
			local masterLilian = GetLLFinishedInfo(GetPlayerMasterLilian(PlayerIndex))
			for i=1,getn(masterLilian) do
				str = str.."  "..masterLilian[i].."<enter>"
			end
		end
	end
	local unfinishedLilian = GetLLUnfinishedInfo(GetPlayerLilian(PlayerIndex))
	if(unfinishedLilian) then
		str = str.."Bạn còn<color=red>"..getn(unfinishedLilian).."<color>việc chưa phục mệnh, phân biệt là:<enter>"
		for i=1,getn(unfinishedLilian) do
			str = str.."  "..unfinishedLilian[i].."<enter>"
		end
	else
		str = str.."Bạn đã hoàn thành tất cả nhiệm vụ thí luyện giang hồ!"
	end
	local btn = {
		"Trở lại/ApprenticeDialog",
		"Đóng/Quit"
	}
	if(TRUE(newllc)) then
		tinsert(btn,1,"Có "..newllc.."việc thí luyện có thể phục mệnh với sư phụ /Fuming")
	end
	Describe(str,getn(btn),btn)
	return
end

function SfChaShifu()
	local btn = {
		"Trở lại/MasterDialog",
		"Đóng/Quit"
	}
	local str = safeshow(GetName())..":"..sex2Word(GetSex()).."<enter>"
	local lid = GetShituLeagueId(GetName())
	if(FALSE(lid) and FALSE(GetTask(TKID_APPRENTICE_COUNT))) then
		str = str.."Đến nay, chưa làm qua sư phụ."
		Say(str,getn(btn),btn)
		return
	end
	str = str.."Đến nay, đã thu nhận "..GetTask(TKID_APPRENTICE_COUNT).." đồ đệ,"
	str = str.." trong đó huấn luyện thành công "..GetTask(TKID_DICHUAN_APPRENTICE_COUNT).." đích truyền đệ tử, "
	str = str..GetTask(TKID_ZHIXI_APPRENTICE_COUNT).." trực hệ đệ tử, "
	str = str..GetTask(TKID_NORMAL_APPRENTICE_COUNT).." phổ thông đệ tử."
	str = str.."Hiện tại, bạn có thể dẫn dắt"..ComputeMasterLoad(GetTask(TKID_DICHUAN_APPRENTICE_COUNT)).." đồ đệ,"
	str = str.." Hơn nữa, hiện đã thu nhận "..tostring(GetApprenticeNum(GetName())).." đồ đệ."
	Say(str,getn(btn),btn)
	return
end

function TdChaShifu()
	local masterName = GetMaster(GetName())
	if(not masterName) then
		Msg2Player("Hiện bạn chưa có sư phụ.")
		return
	end
	local btn = {
		"Trở lại/ApprenticeDialog",
		"Đóng/Quit"
	}
	local masterIdx = SearchPlayer(masterName)
	if(FALSE(masterIdx)) then
		Say("Sư phụ của bạn"..safeshow(masterName).." hiện đã mất tích, bạn không thể tìm hiểu tình hình của sư phụ.",getn(btn),btn)
		return
	end
	local master = getPlayerInfo(masterIdx,{"sex"},{TKID_APPRENTICE_COUNT,
		TKID_DICHUAN_APPRENTICE_COUNT,TKID_ZHIXI_APPRENTICE_COUNT,TKID_NORMAL_APPRENTICE_COUNT})
	local str = safeshow(masterName)..":"..sex2Word(master.sex).."<enter>"
	str = str.."Đến nay, đã thu nhận "..master.task[TKID_APPRENTICE_COUNT].." đồ đệ,"
	str = str.." trong đó huấn luyện thành công "..master.task[TKID_DICHUAN_APPRENTICE_COUNT].." đích truyền đệ tử, "
	str = str..master.task[TKID_ZHIXI_APPRENTICE_COUNT].." trực hệ đệ tử, "
	str = str..master.task[TKID_NORMAL_APPRENTICE_COUNT].." phổ thông đệ tử."
	str = str.."Hiện tại, "..safeshow(masterName).."tổng có thể dẫn dắt "..ComputeMasterLoad(master.task[TKID_DICHUAN_APPRENTICE_COUNT]).." đồ đệ,"
	str = str.." Hơn nữa, hiện đã thu nhận "..tostring(GetApprenticeNum(masterName)).." đồ đệ."
	Say(str,getn(btn),btn)
	return
end

--得到有新历练的徒弟列表
function GetHaveNewLilianApps(playerName)
	local apps = GetApprentice(playerName)
	if(not apps) then return nil end
	local tab = {}
	for i=1 ,getn(apps) do
		local pid = SearchPlayer(apps[i])
		if(TRUE(pid)) then
			local num = HaveNewLilian(pid)
			if(TRUE(num)) then
				tab[getn(tab) + 1] = {apps[i],num}
			end
		end
	end
	if(getn(tab)<1) then
		return nil
	end
	return tab
end

--得到可以出师的徒弟的列表
function GetEnableChushiApps(playerName)
	local apps = GetApprentice(playerName)
	if(not apps) then return nil end
	local tab = {}
	for i=1 ,getn(apps) do
		local pid = SearchPlayer(apps[i])
		if(TRUE(pid)) then
			local lvl = callPlayerFunction(pid,GetLevel)
			if(lvl>=80) then
				tinsert(tab,{apps[i],lvl})
			end
		end
	end
	if(getn(tab)<1) then
		return nil
	end
	return tab
end

function DefaultDialog()
	local btn = {}
	local szOp = {
		"Tìm hiểu Sư đồ thiếp/AboutShituCard",
		"Tìm hiểu Sư đồ thiếp hoàng kim (thuyết minh đặc tính) /AboutShituGoldCard",
		"Đóng/Quit"
	};
	
	local lvl = GetLevel()
	if (lvl < 80 and GetTask(TKID_GOLD_APPRENTICE) == 1) then
		tinsert(btn,"Phát thông báo bái sư trên tần số thế giới/SendBaiShiBidding")
	end
	
	tinsert(btn, szOp[1])
	-- VN_MODIFY_20060427
	-- 关闭黄金师徒卡(说明)
	--tinsert(btn, szOp[2])
	tinsert(btn, szOp[3])
	
	local str = "Sư đồ thiếp dùng để gắn kết quan hệ sư đồ, hơn nữa có thể sử dụng chức năng sư đồ tương quan. Nếu bạn chưa có quan hệ sư đồ, hãy lập đội nhóm với người chơi khác rồi mới sử dụng Sư đồ thiếp!"
	Say(str,getn(btn),btn)
	return
end

Quit = function() end

function AboutShituCard()
	local str =
		"Trong thế giới kiếm hiệp, người chơi từ cấp 80 trở xuống (không gồm cấp 80) , sử dụng <color=green>Sư đồ thiếp<color> có thể bái người chơi cấp 80 trở lên (gồm cả cấp 80) làm sư phụ.<enter>"..
		"Một khi sử dụng quan hệ sư đồ giữa người chơi, sư phụ cần có chức trách nhất định, chỉ đạo hoặc giúp đỡ đệ tử hoàn thành hệ thống nhiệm vụ <color=yellow>thí luyện giang hồ<color>, và cho đồ đệ sau khi dạt được cấp 80 xuất sư, sư phụ đó được xem như dẫn dắt 1 đồ đệ thành công.<enter>"..
		"Trong thế giới kiếm hiệp, 1 đồ đệ đồng thời chỉ có 1 sư phụ và 1 sư phụ có thể đồng thời thu nhận nhiều đồ đệ. Nếu người chơi từ cấp 25 trở xuống (bao gồm cấp 25) và chưa bao giờ bái sư, sau khi bái nhập thành công 1 sư phụ, người chơi đó chính là <color=yellow>Đíchtruyền đệ tử<color> của sư phụ;Nếu người chơi từ cấp 25 trở lên (không bao gồm cấp 25) bái nhập 1 sư phụ, người chơi là <color=yellow>đệ tử trực hệ<color> của sư phụ;Nếu người chơi trước kia đã bái sư nhưng đã chấm dứt quan hệ sư đồ với tiền sư, bái nhận 1 sư phụ, người chơi sẽ là <color=yellow>phổ thông đệ tử<color> của sư phụ.<enter>"..
		"<enter>Điều kiện trở thành đồ đệ:<enter>"..
		"1, Người chơi từ cấp 80 trở xuống (không gồm cấp 80)<enter>"..
		"2, Không là đồ đệ của một sư phụ nào đó<enter>"..
		"<enter>Điều kiện trở thành sư phụ:<enter>"..
		"1, Người chơi từ cấp 80 trở lên (bao gồm cấp 80)<enter>"..
		"2, Không là đồ đệ của một sư phụ nào đó<enter>"..
		"<enter>Cách nhận được Sư đồ thiếp:<enter>"..
		"1, nhân vật được tạo mới: có sẵn Sư đồ thiếp trong hành trang<enter>"..
		"2, Nhân vật đã tạo: mua Sư đồ thiếp ở các tiệm tạp hóa, giá bán là 100 lượng<enter>"
	Describe(str,2,"Trở lại/main","Đóng/Quit")
	return
end

function AboutShituGoldCard()
	local str =
		"<color=yellow>Sư đồ thiếp Hoàng Kim<color>ngoài chức năng là Sư đồ thiếp bình thường ra, nó còn mang những đặc tính dưới đây:<enter>"..
		" 1. Có thể phát thông báo 1 lần lên tần số thế giới, tìm thầy xin bái sư<enter>"..
		" 2. Khi phục mệnh với sư phụ đồ đệ sẽ nhận được 50%, sư phụ 20% phần thưởng điểm kinh nghiệm<enter>"..
		" 3. Phần thưởng bất ngờ Sư đồ thiếp Hoàng Kim chỉ có hiệu lực khi đồ đệ sử dụng<enter>"..
		" 4. Sư đồ thiếp Hoàng Kim không thể để rơi xuống đất, không thể giao dịch với người chơi khác<enter>"..
		"<enter>Cách nhận Sư đồ thiếp Hoàng Kim:<enter>"..
		" 1. Sử dụng cd-key kích hoạt vào số tài khoản gia nhập <color=green>hệ thống Quảng cáo<color>, là có thể nhận được 1 tấm <color=yellow>Sư đồ thiếp Hoàng Kim<color><enter>"..
		" 2. Sử dụng một tài khoản chỉ có 1 nhân vật có thể nhận được <color=yellow>Sư đồ thiếp Hoàng Kim<color>"
		
	Describe(str,2,"Trở lại/main","Đóng/Quit")
	return
end


-- 检测七天之内是否已经收了 5 个徒弟
function checkTudiLimit()
	
	-- 在此判断是否超过了 7 天 5 个徒弟的限制
	local nNowTime = GetCurServerTime();
	local nOldTime = GetTask(ID_SHITU_LIMIT_DATE);  -- 第一次收徒弟的记录
	local nNowCount = GetTask(ID_SHITU_LIMIT_NUM);
	
		if nNowTime - nOldTime<CONST_SHITU_LIMIT_TIME then
			-- 如果超过了次数限制
			if nNowCount>=5 then
				return 0;
			else
				return 1;
			end;
		else
			-- 如果超过了 7 天，则重置变量
			SetTask(ID_SHITU_LIMIT_NUM, 0);
			return 1;
		end;
end;


-- 写入收徒弟的限制
function writeTudiLimit()
	
	-- 在此加入收徒弟的限制记录
	SetTask(ID_SHITU_LIMIT_NUM, GetTask(ID_SHITU_LIMIT_NUM) + 1);	
	
	-- 如果是第一次收徒弟则记录日期
	if GetTask(ID_SHITU_LIMIT_NUM)==1 then
		SetTask(ID_SHITU_LIMIT_DATE, GetCurServerTime());
	end;
	
end;


function main()
	if SuDoThiep ~= 1 then Say("Hiện tại Tính năng sư đồ đang tạm đóng, sẽ mở lại tính năng này sau khi có thông báo!") return 1 end
	if (ST_IsTransLife() == 1 and GetLevel() < 80) then
		Say("Lĩnh hội Bắc Đẩu Trường Sinh Thuật - Tâm Pháp Thiên xong, ở cấp 80 về trước không thể sử dụng Sư Đồ Thiếp.", 0);
		return 1
	end;
	local degree = GetPlayerDegree(PlayerIndex)
	
	if(degree == CONST_DEGREE_PREAPPRENTICE) then
		local masters = FindMaster()
		if(not masters) then
			DefaultDialog()
			return 1
		end
		BaishiList(masters)
		return 1
	end
	if(degree == CONST_DEGREE_PREMASTER) then	
		local apps = FindApprentice()
		if(not apps) then
			DefaultDialog()
			return 1
		end
		ShoutuList(apps)
		return 1
	end
	if(degree == CONST_DEGREE_MASTER) then
		MasterDialog()
		return 1
	end
	if(degree == CONST_DEGREE_APPRENTICE) then
		ApprenticeDialog()
		return 1
	end
	return 1
end
