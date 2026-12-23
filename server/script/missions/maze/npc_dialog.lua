-- 试剑谷护剑使
Include("\\script\\missions\\maze\\maze.lua")
Include("\\script\\global\\station.lua")
Include("\\script\\global\\autoexec_head.lua")
Include("\\script\\global\\dlgnpc_list.lua")
Include("\\script\\missions\\maze\\head.lua")
Include("\\script\\missions\\maze\\addstatdata.lua")
Include("\\script\\activitysys\\playerfunlib.lua")

LEVEL_MIN = 120

LIMITS = {
	MIN_TEAMSIZE = 4,
	FLAG_CHECKTIME = 1,
}

-- 车夫
NpcChefu = {
	m_Caption = "Muốn ngồi xe đi đâu? ",
	m_Options = {
		"Ta muốn đi Phượng Tường",
		"Ta muốn đi Thành Đô",
		"Ta muốn đi Đại Lý",
		"Ta muốn đi Biện Kinh",
		"Ta muốn đi Tương Dương.",
		"Ta muốn đi Dương Châu.",
		"Ta muốn đi Lâm An",
		"Không đi đâu cả"
	}
}
function NpcChefu:Say(player)
	return self.m_Caption, self.m_Options
end

function NpcChefu:OnAnswer(player, sel)
	if (sel > 0 and sel < 8) then
		local mapid, x, y = GetStationPos(sel)
		if (mapid ~= nil and NewWorld(mapid, x, y) == 1) then
			player:Msg2Player("Ngồi yên chưa? Chúng ta đi ")
		end
	end
end

-- 周君
NpcZhoujun = {
	m_Caption = "Cung nghênh đại hiệp, lão phu ta là Thiên Xu Hộ Kiếm Sứ của Ngọc Long Sơn Trang .",
	m_Options = {
		"Là ta đến đây để hoàn thành nhiệm vụ vủa Ngọc Long Anh hùng Thiếp",
		"Ta đến để nhận Ngọc Long Danh Kiếm Phổ của Không Bạch",
		"Ta đến để nhận phần thưởng thu thập Ngọc Long Danh Kiếm của tháng này",
		"Ta chỉ đến chơi",
	}
}

function NpcZhoujun:Say(player)
	do
		player:Say("Tính năng này tạm thời đóng.")
		return
	end
	return self.m_Caption, self.m_Options
end

function NpcZhoujun:OnAnswer(player, nIndex)
	if (nIndex == 1) then
		local nTask = player:GetTask(TASK_MAZEINVITATION)
		if (nTask == 0) then
			player:Say("Xin lượng thứ, ngươi chưa nhận được nhiệm vụ này.")
		elseif (nTask == 1) then
			if (player:CalcFreeItemCellCount() == 0) then
				player:Say("Xin hãy sắp xếp lại hành trang sau này hãy đến gặp ta.")
				return
			end
			player:Describe(
				format("%s đại hiệp, lão phu ta đã nghe danh ngài từ lâu, hôm nay được tương ngộ, quả là nhân trung long phượng. Lần này Ngọc Long Sơn Trang mời ngài đến đây là có việc muốn thương lượng, lão phu sẽ kể đầu đuôi câu chuyện. <enter> Sơn Trang của ta trước đây có nghe đặc thám báo lại, Kim Quốc đang âm thầm chuẩn bị một âm mưu to lớn, họ dự tính một âm mưu phát động một cuộc đại chiến kinh thiên đối với vương triều của ta . Để chống lại âm mưu của họ, Ngọc Long Sơn Trang đã quyết định tuyển chọn và huấn luyện một số cao thủ tuyệt đỉnh võ lâm trí dũng song toàn, thâm nhập vào nội cung của kẻ địch ám sát thủ lĩnh của họ. Trang chủ cảu chúng tôi một đời của ngài rất thích thu thập danh kiếm, để đề phòng Độc Cô Cầu Bại nên đã cất giữ danh kiếm ở trong “Kiếm Gia”. Hơn nữa đã  tuyển chọn noững vệ sỹ tinh anh . <enter> hôm nay là để mưu cầu đại sự, Bổn Trang chúng tôi nguyện lòng mở cửa Kiếm Gia để cho những anh hùng võ lâm khắp nơi hội tụ cùng chung chí hướng rèn luyện võ công vì nước báo ân, đồng thời cũng cống hiến tất cả những thần binh lợi khí của Bổn Trang, những báu vật đó sẽ dâng tặng cho những anh hùng kiệt xuất , nhưng để tìm ra một cao thủ chân chính thì thật là vĩ đại. Đại hiệp lần này đến đây, Bổn Trang ta quả lấy làm vinh hạnh vô cùng. Đây là tín vật của Bổn Trang<color=red> “Ngọc Long Lệnh Bài” <color>, có tín vật này trên tay, đại hiệp có thể đi vào Kiếm Gia bất cứ lúc nào. Mong rằng đại hiệp có thể qua việc huấn luyện tại đây, nhận được những trang bị cực phẩm, sớm muộn gì cũng có ngàyđền ân báo quốc.", player:GetName()),
				1,
				"Biết rồi/Cancel")
			if (player:AddItem(6, 1, 2623, 1, 0, 0) > 0) then
				player:SetTask(TASK_MAZEINVITATION, 2)
			end
		elseif (nTask == 2) then
			player:Say("Ngươi đã hoàn thành nhiệm vụ này rồi, không cần phải làm lại đâu")		
		end
	elseif (nIndex ~= 4) then
		player:Say("Tính năng này tạm thời chưa mở.")
	end
end

-- 柳药师
NpcLiuyaoshi = {}
function NpcLiuyaoshi:Say(player)
	player:Sale(99, 1)
end

-- 小珠珠
NpcXiaozhuzhu = {
	m_Caption = "Chào đại hiệp, ta là một người con gái nghiêng nước nghiêng thành, tuyết nhường màu da Ngọc Long Sơn Trang đệ nhất mỹ nhân Tiểu Châu Châu, xin hỏi đại hiệp kiếm ta có chuyện gì xin chỉ giáo?",
	m_Options = {
		"Giới thiệu về Phó Bản Kiếm Gia",
		"Báo danh vào Kiếm Gia",
		"Kiểm tra số lần hôm nay ta có thể đi vào Kiếm Gia",
		"Ta chỉ ghé thăm",
	}
}
NpcXiaozhuzhu.tbTSK_JoinTotal = 3075
function NpcXiaozhuzhu:Say(player)
	return self.m_Caption, self.m_Options
end

function NpcXiaozhuzhu:CheckTime()
	if (LIMITS.FLAG_CHECKTIME == 0) then
		return 1
	end
	local _, _, _, _, m = MakeDateTime(5, GetCurServerTime())
	if (m > 30) then
		return 0
	else
		return 1
	end
end

function NpcXiaozhuzhu:CheckTeam(player)
	local count = player:GetTeamSize()
	if (count < LIMITS.MIN_TEAMSIZE) then
		player:Say("Từ 4-8 người cấp 120 trở lên cùng nhau tổ đội mới được đi vào.")
		return 0
	elseif (self:CheckTime() == 0) then
		player:Say("Chỉ có thể báo danh sau đầu mỗi giờ và trước 30 phút.")
		return 0
	end
	local mapid, _, _ = player:GetWorldPos()
	for i = 1, count do
		local index = player:GetTeamMember(i)
		local mate = PlayerList:GetPlayer(index)
		if (not mate) then
			return 0
		elseif (mate:GetLevel() < LEVEL_MIN) then
			player:Say(format("Thành viên tổ đội<color=red>%s<color> đẳng cấp chưa đủ.", mate:GetName()))
			return 0
		elseif(self:VnCheckNLPass(mate) == 0) then	--Kiểm tra ngoc long lệnh bài
			player:Say(format("Xin thứ lỗi,<color=red>%s<color> không có Ngọc Long Lệnh Bài. Không đủ điều kiện đi vào Kiếm Gia tiến hành thí luyện.", mate:GetName()))
			return 0
		elseif (self:VnGetJoinTotal(mate) == 0) then --Kiểm tra số lần đi
			player:Say(format("<color=red>%s<color> Hôm nay hết số lần đi vào thí luyện ở Kiếm Gia rồi.", mate:GetName()))
			return 0	
--		elseif (MazePermission:CheckPermission(mate) == 0) then
--			player:Say(format("Xin thứ lỗi,<color=red>%s<color> không đủ điều kiện đi vào Kiếm Gia tiến hành thí luyện.", mate:GetName()))
--			return 0
--		elseif (MazePermission:QueryLeftCount(mate) == 0) then
--			player:Say(format("<color=red>%s<color>Hôm nay hết số lần đi vào thí luyện ở Kiếm Gia rồi.", mate:GetName()))
--			return 0
		else
			local m, _, _ = mate:GetWorldPos()
			if (m ~= mapid) then
				player:Say("Yêu cầu tất cả đội viên đều ở gần đây thì mới có thể tiến hành báo danh tham gia.")
				return 0
			end
		end
	end
	return 1
end

function NpcXiaozhuzhu:Enter(player, maze)
	AddStatDataTeamEnterMazeCount(1)
	local count = player:GetTeamSize()
	local members = {}
	for i = 1, count do
		local index = player:GetTeamMember(i)
		local mate = PlayerList:GetPlayer(index)
		tinsert(members, mate)
	end
	for i = 1, getn(members) do
		local mate = members[i]
		self:VnSetJoinTotal(mate) --Thêm lần đi Kiếm Gia
		self:VnConsumeNLPass(mate) -- Thu Lệnh Bài
		maze:Join(mate)
		if (not maze:Enter(mate)) then
			maze:Log(format("[MAZE ERROR]player(%s) failed to enter maze(%d)", mate:GetName(), maze.m_Id))
			player:Msg2Player(format("Thật sự xin lỗi, thành viên đội ngũ [%s] tạm thời không thể đI vào Kiếm Gia.", mate:GetName()))
		else
			mate:Msg2Player("Ngươi và đội ngũ của ngươi đã đi vào Kiếm Gia, bắt đầu huấn luyện.")
			AddStatDataPlayerEnterMazeCount(1)
			MazePermission:ReduceLeftCount(mate)
		end
	end
end

function NpcXiaozhuzhu:OnAnswer(player, sel)
	if (sel == 1) then
		player:Describe(
			"Tổ đội từ 4-8 người cấp 120 trở lên, vào đầu mỗi giờ và trước 30 phút có thể đến chỗ của ta để báo danh, sau khi báo danh tiến vào phó bản. Sau khi tiến vào phó bản ngươi sẽ được chuyển đến một căn phòng trong Kiếm Gia, chỉ cần hoàn thành sự kiện của căn phòng này, ngươi và tổ đội của ngươi sẽ tiếp tục tham gia vào một căn phòng tiếp theo, những cao thủ có thể thành công đi vào căn phòng cuối cùng thì có thể gặp được trang chủ của Ngọc Long Sơn Trang và nhận được tư cách thí luyện cuối cùng. Nếu như trong lúc chiến đấu ở trong căn phòng phát sinh sự kiện của Kiếm Gia mà bị trọng thương, ngươI có thể đến Vạn Hoa Trì để trị thương, sau khi trị thương thành công sẽ được quay trở lại trong căn phòng đã tong được vượt qua trước đó, đương nhiên ngươi cũng có thể sử dụng Phục Sịnh Phù có ở trên Kỳ Trân Các để quay trở lại căn phòng mà tổ đội ngươi đang chiến đấu để tiếp tục tác chiến. Mỗi người mỗi lần tham gia phó bản sẽ có 3 lần cơ hội đi vào vào Vạn Hoa Trì để trị thương. Mỗi lần tham gia phó bản nhiều nhất là 30 phút. Chúc ngươi may mắn",
			1,
			"Biết rồi/Cancel")
	elseif (sel == 2) then	
		if (player:IsCaptain() == 0) then
			player:Say("Chỉ có đội trưởng mới có thể dẫn dắt đội ngũ đi vào Kiếm Gia")
			return
		elseif (self:CheckTeam(player) == 0) then
			return
		elseif (MazeList:CheckCount() == 0) then
			player:Say("Số lương mở mê cung đã đến giới hạn, xin hãy thử lại sau.")
			return
		end
		local maze = Maze:New()
		if (not maze) then
			player:Say("Người tham gia mê cung đã đầy, xin hãy thử lại sau.")
			return
		end
		maze:SetCaptainName(player:GetName())
		self:Enter(player, maze)
	elseif (sel == 3) then
		local count = MazePermission:QueryLeftCount(player)
		if (count <= 0) then
			player:Say("Hôm nay ngươi không thể đi vào Kiếm Gia tiến hành thí luyện nữa.")
		else
			player:Say(format("Hôm nay tích lũy số lần đi vào Kiếm Gia là<color=red>%d<color> lần.", count))
		end
	end
end
function NpcXiaozhuzhu:VnCheckNLPass(mate)
	local nOldPlayer = PlayerIndex
	PlayerIndex = mate.m_PlayerIndex
	if CalcItemCount(3, 6, 1, 2623, -1) < 1 then
		PlayerIndex = nOldPlayer
		return 0
	end
	PlayerIndex = nOldPlayer	
	return 1
end
function NpcXiaozhuzhu:VnConsumeNLPass(mate)
	local nOldPlayer = PlayerIndex
	PlayerIndex = mate.m_PlayerIndex
	ConsumeItem(3, 1, 6, 1, 2623, -1)
	PlayerIndex = nOldPlayer
end
function NpcXiaozhuzhu:VnGetJoinTotal(mate)
	local nOldPlayer = PlayerIndex
	PlayerIndex = mate.m_PlayerIndex
	print("PlayerFunLib:GetTaskDaily(self.tbTSK_JoinTotal)",PlayerFunLib:GetTaskDaily(NpcXiaozhuzhu.tbTSK_JoinTotal))
	if PlayerFunLib:GetTaskDaily(NpcXiaozhuzhu.tbTSK_JoinTotal) >= 3 then
		PlayerIndex = nOldPlayer
		return 0
	end
	PlayerIndex = nOldPlayer
	return 1
end
function NpcXiaozhuzhu:VnSetJoinTotal(mate)
	local nOldPlayer = PlayerIndex
	PlayerIndex = mate.m_PlayerIndex
	PlayerFunLib:AddTaskDaily(NpcXiaozhuzhu.tbTSK_JoinTotal, 1);
	print("PlayerFunLib:GetTaskDaily(self.tbTSK_JoinTotal)",PlayerFunLib:GetTaskDaily(NpcXiaozhuzhu.tbTSK_JoinTotal))
	PlayerIndex = nOldPlayer
end
function LoadNpc()
	DlgNpcManager:AddNpc("Chu Quân", 1614, 949, 49344, 102720, NpcZhoujun)
	DlgNpcManager:AddNpc("Đường Vũ", 1615, 949, 49408, 101408)
	DlgNpcManager:AddNpc("Vương Binh", 1616, 949, 49152, 101856)
	DlgNpcManager:AddNpc("Vu Khiết", 1617, 949, 49536, 100576)
	DlgNpcManager:AddNpc("Trương Chiêu", 1618, 949, 49760, 100576)
	DlgNpcManager:AddNpc("Đổng Chí", 1619, 949, 49760, 103488)
	DlgNpcManager:AddNpc("Tiểu Chu Chu.", 1620, 949, 50880, 100736, NpcXiaozhuzhu)
	DlgNpcManager:AddNpc("Liễu Dược Sư", 1621, 949, 50496, 100608, NpcLiuyaoshi)
	DlgNpcManager:AddNpc("Xa phu", 238, 949, 51264, 101984, NpcChefu)
end

AutoFunctions:Add(LoadNpc)
