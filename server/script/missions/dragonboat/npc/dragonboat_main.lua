Include("\\script\\missions\\dragonboat\\include.lua")
Include("\\script\\missions\\dragonboat\\npc\\duanwu_convert.lua")
IncludeLib("RELAYLADDER")

DWGOLDENLASTDATE = tonumber(date("%d")) --上一次用巨型龙舟换取黄金装备的日期 只记录天
DWGOLDENMAXCOUNT = 2	--端午用巨型龙舟换定国安邦、侠骨柔情，每天每台服务器可以换取的数量，每台gameserver的上限，共16个
DWGOLDENNOWCOUNT = 0 --当前用巨型龙舟换取黄金装备数

DWORELASTDATE = tonumber(date("%d")) --上一次用兽型龙舟换取玄晶、神秘矿石的日期 只记录天
DWOREMAXCOUNT = 12	--端午用兽型龙舟换玄晶、神秘矿石，每天每台服务器可以换取的数量，每台gameserver的上限，共96个
DWORENOWCOUNT = 0 --当前用兽型龙舟换取玄晶、神秘矿石数

AWARD_BIRDBOAT = {
					{"Tiên Thảo Lộ ",{6,1,71,1,0,0},30},
					{"Tử Thủy Tinh",{239},15},
					{"Lam Thủy Tinh",{238},15},		
					{"Lục Thủy Tinh",{240},15},
					{"Tinh Hồng Bảo Thạch",{353},15},	
					{"Thiên sơn  Bảo Lộ ",{6,1,72,1,0,0},10},	
					}

AWARD_BEASTBOAT = {
					{"Huyền Tinh cấp 5",{6,1,147,5,0,0},20},
					{"Huyền Tinh cấp 6",{6,1,147,6,0,0},43},
					{"Huyền Tinh cấp 7",{6,1,147,7,0,0},30},		
					{"Huyền Tinh cấp 8",{6,1,147,8,0,0},3},
					{"Thần bí khoáng thạch",{6,1,398,1,0,0},4},
					}

AWARD_HUGEBOAT = {
					{"Định Quốc Thanh Sa Trường Sam",{159},100},
					{"Định Quốc Ô Sa Phát Quán",{160},51},
					{"Định Quốc Xích Quyên Nhuyễn Ngoa",{161},70},	
					{"Định Quốc Tử Đằng Hộ uyển",{162},70},
					{"Định Quốc Ngân Tàm Yêu đái",{163},70},
					{"An Bang Băng Tinh Thạch Hạng Liên",{164},51},
					{"An Bang Cúc Hoa Thạch Chỉ hoàn",{165},51},
					{"An Bang Điền Hoàng Thạch Ngọc Bội",{166},51},
					{"An Bang Kê Huyết Thạch Giới Chỉ ",{167},51},
					{"Hiệp Cốt Thiết Huyết Sam",{186},70},
					{"Hiệp Cốt Đa Tình Hoàn",{187},70},
					{"Hiệp Cốt Đan Tâm Giới",{188},70},
					{"Hiệp Cốt Tình ý Kết",{189},20},
					{"Nhu Tình Cân Quốc Nghê Thường",{190},14},
					{"Nhu Tình Thục Nữ Hạng Liên",{191},60},
					{"Nhu Tình  Phụng Nghi Giới Chỉ ",{192},80},
					{"Nhu Tình  Tuệ Tâm Ngọc Bội",{193},51},
					}
																									
function dragonboat_main()
	Say(" Hoạt động Tết Đoan Ngọ đã kết thúc nhưng mọi người vẫn có thể dùng những vật liệu còn lại để ghép thuyền rồng và đổi lấy phần thưởng. Người chơi trong 10 tên đứng đầu của bảng xếp hạng đua Thuyền rồng cao và sơ cấp nhanh chân đến chỗ ta đổi Trang bị Hoàng Kim.", 5,"Tạo thuyền rồng/duanwu_convert","Dùng thuyền rồng đổi phần thưởng/dragon_award","10 tên đứng đầu bảng xếp hạng đua thuyền rồng nhận Trang bị Hoàng Kim./dragon_golden","Hoạt động có liên quan/aboutboat", "Không cần/OnCancel");
end

function want_playboat()
	OldSubWorld = SubWorld
	OldPlayer = PlayerIndex
	local totalboat = 0
	local freeboat = 0
	local startboat = 0
	local blevel = 0
	if (IsCaptain() ~= 1) then
		Say(" Xin lỗi! Cần đội trưởng báo danh tham gia hoạt động đua thuyền rồng mới được.",0)
		return
	end
	if (GetTeamSize() < 4) then
		Say(" Xin lỗi! Đội thi đấu tham gia hoạt động đua thuyền rồng cần ít nhất <color=red>4<color> người. Hiện đội của bạn không đủ người! Hãy đi tìm thêm bằng hữu nhé!",0)
		return
	end
	if (GetLevel() >= 90) then
		blevel = 1
	end
	
	for i = 1, GetTeamSize() do 
		PlayerIndex = GetTeamMember(i)
		local bmbrlevel = 0
		if (GetLevel() >= 90) then
			bmbrlevel = 1
		end
		
		if (blevel ~= bmbrlevel) then
			if (blevel == 0) then
				Say(" Xin lỗi! Trong đội của bạn có đội viên có đẳng cấp <color=red>vượt quá cấp 90<color>, không thể tham gia thi đấu! Kiểm tra lại rồi đến báo danh tham gia! ",0)
				return
			else
				Say(" Xin lỗi! Trong đội của bạn có đội viên có đẳng cấp <color=red>chưa đến cấp 90<color>, không thể tham gia thi đấu! Kiểm tra lại rồi đến báo danh tham gia! ",0)
				return
			end
		end
	end
	
	PlayerIndex = OldPlayer
	for i = 1, getn(map_map) do 
		sub = SubWorldID2Idx(map_map[i])
		if (sub >= 0) then
			print("have "..map_map[i])
			totalboat = totalboat + 1
			SubWorld = sub
			local state = GetMissionV(VARV_STATE)
			if (state > 0) then
				startboat = 1
			end
			if ( state == 1 and GetMSPlayerCount(MISSION_MATCH, 1) == 0 and map_isadvanced[map_map[i]] == blevel) then
				freeboat = freeboat + 1
			end
		end
	end
	print("total"..totalboat.."free"..freeboat)
	local strlevel ="";
	if (blevel == 0) then
		strlevel = "đua thuyền rồng sơ cấp"
	else
		strlevel = "thuyền rồng cao cấp"
	end
	
	if (startboat == 1) then
		if (freeboat == 0) then
			Say(" Khu vực này đang trong"..strlevel.."đã bắt đầu. Không còn chỗ nữa.",0)
			return
		else
			Say(" Khu vực này đang trong"..strlevel.."giai đoạn báo danh đua thuyền rồng, vẫn còn <color=red>"..freeboat.."<color>thuyền rồng còn trống. Tham gia thi đấu cần nộp <color=red>5 vạn<color>lượng, bạn có muốn tham gia?",2, "Phải! Ta muốn dẫn dắt đội của ta tham gia./dragon_join", "Không cần/OnCancel")
			return
		end
	else
		Say(" Xin lỗi! Khu vực này"..strlevel.."hiện chưa mở hoạt động đua thuyền rồng nào để tham gia. Báo danh <color=red>đúng mỗi giờ<color> bắt đầu. Thời gian báo danh là 5 phút. Xin chú ý thông báo của hệ thống!",0)
		return
	end
	
end

function dragon_join()
	local blevel = 0
	if (GetLevel() >= 90) then
		blevel = 1
	end
	if (IsCaptain() ~= 1) then
		Say(" Xin lỗi! Cần đội trưởng báo danh tham gia hoạt động đua thuyền rồng mới được.",0)
		return
	end
	if (GetTeamSize() < 1) then
		Say(" Xin lỗi! Đội thi đấu tham gia hoạt động đua thuyền rồng cần ít nhất <color=red>4<color> người. Hiện đội của bạn không đủ người! Hãy đi tìm thêm bằng hữu nhé!",0)
		return
	end
	local bhaveboat = 0
	local boatstr = "Thuyền Rồng nhỏ "
	if (blevel > 0) then
		boatstr = "Thuyền Rồng truyền thống"
	end
	
	if (blevel == 0) then
		bhaveboat = CalcEquiproomItemCount( 6, 1, 422, 1 )
	else
		bhaveboat = CalcEquiproomItemCount( 6, 1, 423, 1 )
	end
	
	if (GetCash() < 50000 or bhaveboat == 0 and blevel == 0) then
		Say(" Xin lỗi! Tham gia thi đấu thuyền rồng cần nộp<color=red> 5 vạn lượng và "..boatstr.."<color>mới được, tiền của bạn không đủ hoặc không mang theo thuyền rồng nhỏ!Chuẩn bị đủ rồi hãy đến!.", 0)
		return
	end
	if (GetCash() < 50000 or bhaveboat == 0 and blevel == 1) then
		Say(" Xin lỗi! Tham gia thi đấu thuyền rồng cần nộp<color=red> 5 vạn lượng và "..boatstr.."<color=red>mới được, tiền của bạn không đủ hoặc không mang theo thuyền rồng truyền thống! Chuẩn bị đủ rồi hãy đến!", 0)
		return
	end
	
	local OldPlayer = PlayerIndex
	
	for i = 1, GetTeamSize() do 
		PlayerIndex = GetTeamMember(i)
		local bmbrlevel = 0
		if (GetLevel() >= 90) then
			bmbrlevel = 1
		end
		
		if (blevel ~= bmbrlevel) then
			if (blevel == 0) then
				Say(" Xin lỗi! Trong đội của bạn có đội viên có đẳng cấp <color=red>vượt quá cấp 90<color>, không thể tham gia thi đấu! Kiểm tra lai rồi đến báo danh tham gia! ",0)
				return
			else
				Say(" Xin lỗi! Trong đội của bạn có đội viên có đẳng cấp <color=red>chưa đến cấp 90<color>, không thể tham gia thi đấu! Kiểm tra lại rồi đến báo danh tham gia! ",0)
				return
			end
		end
	end
	
	PlayerIndex = OldPlayer
	
	OldSubWorld = SubWorld
	
	for i = 1, getn(map_map) do 
		sub = SubWorldID2Idx(map_map[i])
		if (sub >= 0) then
			SubWorld = sub
			local state = GetMissionV(VARV_STATE)
			if ( state == 1 and GetMSPlayerCount(MISSION_MATCH, 1) == 0 and blevel == map_isadvanced[map_map[i]] ) then
				local tabplayer = {}
				for i = 1, GetTeamSize() do 
					tabplayer[i] = GetTeamMember(i)
					print("plal"..tabplayer[i])
				end
				PlayerIndex = tabplayer[1]
				w,x,y = GetWorldPos()
				SetMissionV(VARV_SIGNUP_WORLD, w)
				SetMissionV(VARV_SIGNUP_POSX, x)
				SetMissionV(VARV_SIGNUP_POSY, y)
				SetMissionS(VARS_TEAM_NAME,GetName())
				
				-- DEBUG
				print(format("%s từ (%d, %d, %d) vị trí vào thuyền rồng", GetName(), w, x, y));

				Pay(50000)
				if (blevel == 0) then
					ConsumeEquiproomItem( 1, 6, 1, 422, 1)
				else
					ConsumeEquiproomItem( 1, 6, 1, 423, 1)
				end

				for i = 1 , getn(tabplayer) do 
					PlayerIndex = tabplayer[i]
					print("player"..PlayerIndex)
					JoinMission(MISSION_MATCH, 1)
				end
				return
			end
		end
	end
	SubWorld = OldSubWorld
	PlayerIndex = OldPlayer
	local strlevel ="";
	if (blevel == 0) then
		strlevel = "đua thuyền rồng sơ cấp"
	else
		strlevel = "thuyền rồng cao cấp"
	end
	Say("Xin lỗi! Hiện tại<color=red>"..strlevel.."<color> đã không còn chỗ. Xin đợi vòng sau!",0)
end

function dragon_award()
	Say(" Cuộc đua thuyền rồng đang sôi nổi. Lão phu đang thu nhận thuyền rồng. Bạn muốn dùng loại thuyền nào để đổi phần thưởng?",7,"Thuyền rồng nhỏ đổi Bánh chưng nhân đậu/dousha","Thuyền rồng truyền thống đổi Bánh chưng nhân nấm/xianggu","Mã đầu thuyền rồng đổi Bánh chưng nhân trứng/danhuang"," Thuyền rồng đầu phụng ngẫu nhiên đổi lấy Tiên Thảo lộ, Thủy Tinh, Bảo Thạch, Thiên Sơn Bảo Lộ /birdboat_award","Thuyền rồng hình thú ngẫu nhiên đổi lấy Khoáng thạch thần bí, 5-Huyến Tinh khoáng thạch cấp 8/beastboat_award","Thuyền rồng loại lớn ngẫu nhiên đổi lấy Định Quốc An Bang, 1 bộ trang bị hoàng kim Hiệp Cốt Nhu Tình/hugeboat_award","Không cần!/OnCancel");
end

function dragon_golden()
	--Say("礼官：龙舟大赛正在如火如荼的进行中，要等到<color=red>活动结束<color>后才能来领奖哦。",0);
	Say(" Bạn muốn nhận phần thưởng thi đấu nào?", 3, "Đua thuyền rồng sơ cấp/dragon_golden_low","Đua thuyền rồng cao cấp/dragon_golden_high","Không cần!/OnCancel");
end

function dragon_golden_low()
	for i = 1, 10 do
		RoleName, Data = Ladder_GetLadderInfo(10141, i);
		if( GetName() ==  RoleName) then
			if(GetTask(1507) ~= 0) then
				Say(" Bạn đã lãnh phần thưởng 10 tên đứng đầu trong bảng xếp hạng thuyền rồng sơ cấp!",0);
				return 0
			end			
			if(CalcFreeItemCellCount() < 6) then
				Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
				return 0
			end
			dragon_givegolden();
			SetTask(1507,1);
			return 1
		end
	end
	Say(" Bạn không nằm trong 10 tên đứng đầu bảng xếp hạng đua thuyền rồng sơ cấp, không thể lãnh thưởng.",0);
end

function dragon_golden_high()
	for i = 1, 10 do
		RoleName, Data = Ladder_GetLadderInfo(10142, i);
		if( GetName() ==  RoleName) then
			if(GetTask(1508) ~= 0) then
				Say(" Bạn đã lãnh phần thưởng 10 tên đứng đầu trong bảng xếp hạng thuyền rồng cao cấp!",0);
				return 0
			end			
			if(CalcFreeItemCellCount() < 6) then
				Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
				return 0
			end
			dragon_givegolden();
			SetTask(1508,1);
			return 1
		end
	end
	Say(" Bạn không nằm trong 10 tên đứng đầu bảng xếp hạng đua thuyền rồng cao cấp, không thể lãnh thưởng.",0);
end

function aboutboat()
	Say(" Bạn muốn tìm hiểu mục nào?", 5,"Công thức ghép thuyền rồng/aboutmaking","Lịch sử đua thuyền rồng/abouthistory","Liên quan báo danh/aboutjoin","Hạng mục chú ý /aboutnotice","Ta đã biết rồi!/OnCancel");
end

function aboutmaking()
	local a = "Thuyền rồng nhỏ = 1 đầu rồng + 1 đuôi rồng + 1 thân rồng + 1sườn rồng + 4 mái chèo + 1 bánh lái + 1 trống";
	local b = "<enter>Thuyền rồng truyền thống = 1 Thuyền rồng nhỏ + 4 mái chèo";
	local c = "<enter>Mã đầu thuyền rồng = 1 Thuyền rồng nhỏ + 1 Thuyền rồng truyền thống + 1 đầu rồng";
	local d = " Thuyền rồng đầu phụng = 1 Thuyền rồng đầu ngựa + 1 Thuyền rồng truyền thống + 1 đầu rồng";
	local e = "<enter>Thuyền rồng hình thú = 1 Thuyền rồng đầu phụng + 1 Thuyền rồng đầu ngựa + 1 đầu rồng";
	local f = "<enter>Thuyền rồng loại lớn = 1 Thuyền rồng hình thú + 1 Thuyền rồng đầu phụng + 1 Thuyền rồng đầu ngựa";
	Talk(2,"",a..b..c,d..e..f);
end

function abouthistory()
	Talk(1,"","Truyền thuyết nói rằng sau khi Khuất Nguyên trầm mình trên sông Mịch La. Người bà con thân thuộc ở quê nhà ông nằm mộng thấy Khuất Nguyên thân hình tiều tụy bèn dùng lá trúc gói cơm thành những chiếc bánh có góc (Bánh chưng) , chất lên thuyền rồng rồi đẩy ra dòng sông để các loài thủy tộc do Long Vuong cai quản dưới nước nhìn thấy rồng sẽ cho là đồ của Long Vương đưa tới sẽ không dám ăn nên có thể cúng tế cho Khuất Nguyên dùng. Đây chính là nguyên do có cuộc đua thuyền rồng và tục ăn Bánh chưng.");
end

function aboutjoin()
	Talk(2,"","Người chơi giữ <color=red>Thuyền rồng nhỏ và Thuyền rồng truyền thống<color> làm <color=red>đội trưởng<color>, dẫn theo các đội viên đến <color=red>Lễ quan<color> báo danh tham gia đua thuyền rồng sơ và cao cấp, mỗi giờ tổ chức 1 lần, <color=red>đúng giờ <color> đưa ra thông báo bắt đầu tiếp nhận báo danh. Thời gian báo danh là 5phút.","Thi đấu sơ cấp cho phép nhiều nhất <color=red>8<color> đội cùng tham gia đối ứng với 8 tấm bản đồ thuyền rồng;Thi đấu cao cấp cho phép nhiều nhất <color=red>16<color> đội cùng tham gia đối ứng với 16 tấm bản đồ thuyền rồng. Nếu số tên báo danh Lễ quan ở thành thị nào đó đã đầy. Mời người chơi đến Lễ quan các thành thị khác báo danh.");
end

function aboutnotice()
	Talk(3,"","Sau khi báo danh thành công, tất cả các đội được chuyển đến bản đồ thuyền rồng. Trong lúc đợi thời gian thi đấu bắt đầu, người chơi bị <color=red>rớt mạng hoặc bị hạ gục<color> thì được phán định mất đi tư cách thi đấu. Nếu đội trưởng bị rớt mạng hoặc bị hạ gục, các thành viên còn lại vẫn có thể tiếp tục thi đấu và nhận được phần thưởng của vòng đấu, nhưng thành tích không được ghi lên bảng xếp hạng.","Sau khi <color=red>2 tuần<color> hoạt động đua thuyền rồng kết thúc, đội trưởng<color=red> 10 đội đứng đầu bảng xếp hạng cuộc đua thuyền rồng sơ và cao cấp<color> có thể đến Lễ quan lãnh Định Quốc An Bang, 1 bộ trang bị hoàng kim ngẫu nhiên Hiệp Cốt Nhu Tình.","Để biết thông tin chi tiết xin xem trang chủ: www.volam.com.vn");
end

function dousha()
	Say(" Ăn Bánh chưng nhân đậu ngẫu nhiên nhận được <color=red>1 vạn, 2 vạn, 5 vạn điểm kinh nghiệm<color> hoặc tham gia <color=red>đua thuyền rồng sơ cấp<color>, có thật bạn muốn đổi không?",2,"ta muốn đổi/dousha_yes","Không cần!/OnCancel");
end

function dousha_yes()
	if(CalcEquiproomItemCount(6,1,422,1) <= 0) then
		Say(" Bạn không có thuyền rồng nhỏ, không thể đổi phần thưởng!",0);
		return
	end	
	if(CalcFreeItemCellCount() < 1) then
		Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
		return
	end
	DelCommonItem(6,1,422);
	AddItem(6,1,435,1,0,0);
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]:lãnh 1 cái Bánh chưng nhân đậu");
	Say(" Bạn nhận được Bánh chưng nhân đậu.",0);
end

function xianggu()
	Say(" Ăn Bánh chưng nhân nấm ngẫu nhiên nhận được <color=red>5 vạn, 10 vạn, 25 vạn điểm kinh nghiệm<color>hoặc tham gia<color=red>thuyền rồng cao cấp<color>, có thật bạn muốn đổi không?",2,"ta muốn đổi/xianggu_yes","Không cần!/OnCancel");
end

function xianggu_yes()
	if(CalcEquiproomItemCount(6,1,423,1) <= 0) then
		Say(" Bạn không có <color=red>Thuyền rồng truyền thống<color>, không thể đổi phần thưởng!",0);
		return
	end	
	if(CalcFreeItemCellCount() < 1) then
		Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
		return
	end
	DelCommonItem(6,1,423);
	AddItem(6,1,436,1,0,0);
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: lãnh 1 cái Bánh chưng nhân nấm");	
	Say(" Bạn nhận được 1 cái Bánh chưng nhân nấm.",0);
end

function danhuang()
	Say(" Ăn Bánh chưng nhân trứng ngẫu nhiện nhận được <color=red>15 vạn, 30 vạn, 75 vạn điểm kinh nghiệm<color>, bạn thật sự muốn đổi?",2,"ta muốn đổi/danhuang_yes","Không cần!/OnCancel");
end

function danhuang_yes()
	if(CalcEquiproomItemCount(6,1,424,1) <= 0) then
		Say(" Bạn không có <color=red>Mã đầu thuyền rồng<color>, không thể đổi phần thưởng!",0);
		return
	end	
	if(CalcFreeItemCellCount() < 1) then
		Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
		return
	end
	DelCommonItem(6,1,424);
	AddItem(6,1,437,1,0,0);
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]:lãnh 1 cái Bánh chưng nhân trứng");		
	Say(" Bạn nhận được1 cái Bánh chưng nhân trứng.",0);
end

function birdboat_award()
	local awardpro = {}
	if(CalcEquiproomItemCount(6,1,425,1) <= 0) then
		Say(" Bạn không có <color=red>Thuyền rồng đầu phụng<color>, không thể đổi phần thưởng!",0);
		return
	end	
	if(CalcFreeItemCellCount() < 1) then
		Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
		return
	end
	for i = 1, getn(AWARD_BIRDBOAT) do
		awardpro[i] = AWARD_BIRDBOAT[i][3];
	end
	numth = randomaward(awardpro);
	if( getn(AWARD_BIRDBOAT[numth][2]) == 6 ) then
		AddItem(AWARD_BIRDBOAT[numth][2][1],AWARD_BIRDBOAT[numth][2][2],AWARD_BIRDBOAT[numth][2][3],AWARD_BIRDBOAT[numth][2][4],AWARD_BIRDBOAT[numth][2][6],AWARD_BIRDBOAT[numth][2][6]);
	else
		AddEventItem(AWARD_BIRDBOAT[numth][2][1])
	end
	DelCommonItem(6,1,425);
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: lãnh 1 cái"..AWARD_BIRDBOAT[numth][1]);		
	Say(" Bạn nhận được 1 cái"..AWARD_BIRDBOAT[numth][1]..".",0);
end

function beastboat_award()
	local awardpro = {};
	if(CalcEquiproomItemCount(6,1,426,1) <= 0) then
		Say(" Bạn không có <color=red>Thuyền rồng hình thú<color>, không thể đổi phần thưởng!",0);
		return
	end	
	if(CalcFreeItemCellCount() < 1) then
		Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
		return
	end
	
	local nNowDate = tonumber(date("%d"));	
	if ( nNowDate == DWORELASTDATE ) then	--如果上次用兽形龙舟换取玄晶、神秘矿石是当天的话
		if ( DWORENOWCOUNT >= DWOREMAXCOUNT ) then	--达到用兽形龙舟换取玄晶、神秘矿石最大数不能再换
			print(" Hôm nay dùng thuyền rồng hình thú đổi huyền tinh và khoáng thạch thần bí đã vượt mức.")
			Say(" Hôm nay dùng thuyền rồng hình thú đổi huyền tinh và khoáng thạch thần bí quá nhiều.Lão phu không còn hàng nữa. Hãy thử đi các thành thị khác hoặc ngày mai hãy đến!",0);
			return
		end
	else	--如果用兽形龙舟换取玄晶、神秘矿石数日期与当前不是同一天
		DWORELASTDATE = nNowDate;	--更新最近的日期
		DWORENOWCOUNT = 0;	--当前用兽形龙舟换取玄晶、神秘矿石数置0
	end
	
	for i = 1, getn(AWARD_BEASTBOAT) do
		awardpro[i] = AWARD_BEASTBOAT[i][3];
	end
	numth = randomaward(awardpro);
	if( getn(AWARD_BEASTBOAT[numth][2]) == 6 ) then
		AddItem(AWARD_BEASTBOAT[numth][2][1],AWARD_BEASTBOAT[numth][2][2],AWARD_BEASTBOAT[numth][2][3],AWARD_BEASTBOAT[numth][2][4],AWARD_BEASTBOAT[numth][2][6],AWARD_BEASTBOAT[numth][2][6]);
	else
		AddEventItem(AWARD_BEASTBOAT[numth][2][1])
	end
	DWORENOWCOUNT = DWORENOWCOUNT + 1;
	DelCommonItem(6,1,426);
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: lãnh 1 cái"..AWARD_BEASTBOAT[numth][1]);		
	Say(" Bạn nhận được 1 cái"..AWARD_BEASTBOAT[numth][1]..".",0);	
end

function hugeboat_award()
	local awardpro = {};
	if(CalcEquiproomItemCount(6,1,427,1) <= 0) then
		Say(" Bạn không có <color=red>Thuyền rồng loại lớn<color>, không thể đổi phần thưởng!",0);
		return
	end	
	if(CalcFreeItemCellCount() < 6) then
		Say(" Chỗ trống hành trang của bạn không đủ. Sắp xếp lại rồi hãy đổi nhé!",0);
		return
	end
	
	local nNowDate = tonumber(date("%d"));	
	if ( nNowDate == DWGOLDENLASTDATE ) then	--如果上次用巨型龙舟换取黄金装备是当天的话
		if ( DWGOLDENNOWCOUNT >= DWGOLDENMAXCOUNT ) then	--达到用巨型龙舟换取黄金装备最大数不能再换
			print(" Hôm nay dùng thuyền rồng loại lớn đổi Trang bị hoàng kim đã đạt mức.")
			Say(" Hôm nay dùng thuyền rồng loại lớn đổi Trang bị hoàng kim đã quá nhiều. Lão phu không còn hàng nữa. Hãy đi thành thị khác thử xem, hoặc ngày mai hãy đến!",0);
			return
		end
	else	--如果用巨型龙舟换取黄金装备日期与当前不是同一天
		DWGOLDENLASTDATE = nNowDate;	--更新最近的日期
		DWGOLDENNOWCOUNT = 0;	--当前用巨型龙舟换取黄金装备数置0
	end
	
	for i = 1, getn(AWARD_HUGEBOAT) do
		awardpro[i] = AWARD_HUGEBOAT[i][3];
	end	
	numth = randomaward(awardpro);
	if( getn(AWARD_HUGEBOAT[numth][2]) == 6 ) then
		AddItem(AWARD_HUGEBOAT[numth][2][1],AWARD_HUGEBOAT[numth][2][2],AWARD_HUGEBOAT[numth][2][3],AWARD_HUGEBOAT[numth][2][4],AWARD_HUGEBOAT[numth][2][6],AWARD_HUGEBOAT[numth][2][6]);
	else
		AddGoldItem(0,AWARD_HUGEBOAT[numth][2][1])
	end
	DWGOLDENNOWCOUNT = DWGOLDENNOWCOUNT + 1;
	DelCommonItem(6,1,427);
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: lãnh 1 cái"..AWARD_HUGEBOAT[numth][1]);		
	Say(" Bạn nhận được 1 cái"..AWARD_HUGEBOAT[numth][1]..".",0);	
end

function randomaward(aryProbability)
	local nRandNum;
	local nSum = 0;
	local nArgCount = getn( aryProbability );
	local nCompareSum = 0;
	for i = 1, nArgCount do
		nSum = nSum + aryProbability[i];
	end
	nRandNum = random(1,nSum);
	for i = 1,nArgCount do
		nCompareSum = nCompareSum + aryProbability[i]
		if( nRandNum <= nCompareSum) then
			return i;
		end
	end
end

function dragon_givegolden()
	local awardpro = {};
	for i = 1, getn(AWARD_HUGEBOAT) do
		awardpro[i] = AWARD_HUGEBOAT[i][3];
	end	
	numth = randomaward(awardpro);
	AddGoldItem(0,AWARD_HUGEBOAT[numth][2][1])
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: 10 tên đứng đầu trong bảng xếp hạng thuyền rồng nhận được 1 cái"..AWARD_HUGEBOAT[numth][1]);		
	Say(" Bạn nhận được 1 cái"..AWARD_HUGEBOAT[numth][1]..".",0);	
end	