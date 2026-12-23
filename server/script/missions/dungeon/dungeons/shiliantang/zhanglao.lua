Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\missions\\dungeon\\npcdialog.lua")
Include("\\script\\missions\\dungeon\\dungeonmanager.lua")

function main()	
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<#><npc>Vị đại hiệp thật là đa lễ. Đã có trong người đã có thí luyện thiếp chắc hẳn ngoài giang hồ cũng là một vị anh hùng hào kiệt. Một lúc nữa thí luyện đường sẽ mở, trong lúc chờ đợi để ta giải thích cho ngươi luật ở trong thí luyện đường này."
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	
	tbDailog:AddOptEntry("Xin trưởng lão chỉ dạy.",readRule);
	
	if (tbDungeon ~= nil and tbDungeon:IsBattleOver() ~= 1 and tbDungeon:IsPrepareTime() ~= 1) then
		tbDailog:AddOptEntry("Ta muốn đổi 1 cơ hội triệu tập cung tiễn thủ",buyChance);
	end

	tbDailog:AddOptEntry("Đến nhận triệu tập phù",getCallItem);
	
	if (tbDungeon ~= nil and tbDungeon:IsBattleOver() ~= 1 and tbDungeon:IsPrepareTime() == 1) then
		tbDailog:AddOptEntry("Bỏ qua bước chuẩn bị",skipPrepareTime);
	end
	
	tbDailog:AddOptEntry("Xem thành tích của đợt này",queryKillCount);
	tbDailog:AddOptEntry("Xem nhận được bao nhiêu huy chương",queryMedalCount);
	
	if (tbDungeon ~= nil and tbDungeon:IsBattleOver() == 1) then
		tbDailog:AddOptEntry("Ta đến nhận phần thưởng",getAward);
	end

	tbDailog:AddOptEntry("Ta muốn rời khỏi thí luyện đường",leave);
	
	--弹出对话框
	tbDailog:Show()
end

function buyChance()
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	if (tbDungeon ~= nil) then
		tbDungeon:BuyChance();
	end
end

function getAward()
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	if (tbDungeon ~= nil) then
		tbDungeon:GetAward();
	end
end

function leave()
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	if (tbDungeon ~= nil) then
		tbDungeonManager:LeaveDungeon(tbDungeon.nDungeonId, PlayerIndex);
	end
end

function getCallItem()
	if (CalcEquiproomItemCount(6,1,2315,-1) >= 1) then
		Talk(1,"","Ngươi đã có triệu tập phù rồi.");
		return
	end
	
	if (PlayerFunLib:CheckFreeBagCell(1, "default") == 1) then
		PlayerFunLib:GetItem("return {tbProp={6,1,2315,1,0,0},}",1,"Nhận [Thí Luyện Đường triệu tập phù]")
	end
end

function skipPrepareTime()
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	if (tbDungeon ~= nil) then
		tbDungeon:SkipPrepare();
	end
end

function queryMedalCount()
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	if (tbDungeon ~= nil) then
		Talk(1,"",format("Hiện tại các hạ có <color=green>%d<color> huy chương thí luyện đường.", tbDungeon:GetMedal()));
	end
end

function queryKillCount()
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	if (tbDungeon ~= nil) then
		Talk(1,"",format("Ngươi đã đánh lùi được <color=green>%d<color> tên thích khách", tbDungeon:GetKillCount()));
	end
end

function readRule()
	local szTitle =  "<npc>Đại hiệp có thể xem trước quang cảnh của bổn đường, một lúc nữa sẽ xuất hiện hàng loạt thích khách xuất hiện. Việc của ngươi là điều binh để phòng thủ. Bổn đường có 10 nơi ẩn giấu cơ quan, các hạ chỉ cần đến gần nơi cần gọi cung tiễn thủ để gọi sự trợ giúp, mỗi lần mở 1 cơ quan cần 100 điểm tinh lực và 5 huy hiệu thí luyện. Ngươi vẫn có thể điều phối đến vị trí khác để phát huy hết tác dụng, mỗi lần điều phối mất 2 huy chương thí luyện. Hầu hết mỗi thích khách đều có huy chương thí luyện, đánh bại có cơ may nhận được. Sau 100 tên thích khách xuất hiện về sau, càng đánh bại càng nhiều thì phần thưởng càng hấp dẫn, lão phu cũng sẽ chuẩn bị phần thưởng hấp dẫn hơn. <enter>Đả bại 1-49 thích khách nhận được mộc chế bảo hạp <enter>Đả bại 50-69 thích khách nhận được đồng chế bảo hạp <enter>Đả bại 70-89 thích khác nhận được ngân chế bảo hạp <enter>Đả bại 90-99 thích khách nhận được hoàng kim bảo hạp <enter>Đả bại 100 thích khách trở lên có thể nhận được huyền thiết bảo hạp <enter>Còn về bảo hạp chưa những phần thưởng gì thì xem vận may của các hạ đó."
	local tbOpt = {}
	tinsert(tbOpt, {"Đa ta trưởng lão chỉ dạy."})
	CreateNewSayEx(szTitle, tbOpt);
end


function OnExit()

end;