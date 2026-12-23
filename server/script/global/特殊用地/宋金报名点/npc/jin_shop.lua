
-- 宋金报名点	金军军需官
-- lixin 2004-12-13
IncludeLib("BATTLE")
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\battles\\weeklyrank.lua")

Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")

Include("\\script\\global\\特殊用地\\宋金报名点\\npc\\head.lua")
Include("\\script\\global\\特殊用地\\宋金报名点\\npc\\songjin_shophead.lua")

Include("\\script\\global\\global_tiejiang.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\battles\\vngbattlesign.lua")

--Điều chỉnh điểm kinh nghiệm giới hạn khi đổi điểm tích luỹ - Modified by DinhHQ - 20110810
--Limit_Exp = 550000
--Limit_Exp = 700000
tbLimit_Exp = {
						[0] = 1000000,
						[3] = 1500000,
						[4] = 2000000, 
						[5] = 2000000, 
						[6] = 2000000
					};
YUEWANGHUN_STONECOUNT = 100
nState = 0;

function main(sel)
	local nWorld, _, _ = GetWorldPos()
	-- if nWorld ~= 162 then
	-- 	Talk(1, "", "Chức năng đã đóng.")
	-- 	return
	-- end
	nOldSW = SubWorld
	SubWorld = SubWorldID2Idx(325)
	if (nState == 0) then
		bt_setnormaltask2type()
		nState = 1;
	end
	battlemapid = BT_GetGameData(GAME_MAPID);
	
	--当前没有任何战役打响
	if (battlemapid <= 0) then
			maintalk()
			return 
	end
	SyncTaskValue(747);--同步玩家的总积分给客户端，用于积分购买功能
	battlemap = SubWorldID2Idx(BT_GetGameData(GAME_MAPID));
	if (battlemap < 0) then
		Msg2Player("error"..battlemap)
		return
	end
	
	tempSubWorld = SubWorld;
	SubWorld = battlemap
	state = GetMissionV(MS_STATE);
	
	if (state == 0 or state == 1) then
		maintalk()
		SubWorld = tempSubWorld;
		return
	else
		Talk(1,"","Quân Nhu quan: Chiến tranh đang diễn ra ác liệt phía trước, các vị nên tạm lánh một chút!")
		SubWorld = tempSubWorld;
		return
	end;
	SubWorld = nOldSW;	
end;

function no()
end;

function jinshop_sell()
		Sale(98, 4);			
end;

--str1 = "金军军需官：金国的勇士们，你既然响应吾主号召，参加我金国灭宋大军，便可以在我这里用宋金积分<color=yellow>换取经验、岳王魂之石<color>，还可以购买<color=yellow>宋金专用道具<color>。"
--str2 = "如果，你有岳王魂之石的话，还能在我这里炼造岳王剑哦！"
function maintalk()
	--Say(str1..str2.."你有<color=yellow>"..nt_getTask(747).."<color>总积分，有什么需要吗？", 8,"我要购买宋金道具/jinshop_sell","我要用宋金积分换取经验/exp_exchange","看看宋金评价称号-特殊形象/person_change","看看宋金评价称号-特效光环/effect_aura","用岳王魂之石炼造岳王剑/yuewang_want","购买黄金图谱/goldenitem_menu","购买玄晶矿石和属性矿石/ore","我再考虑考虑/no");	
	
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)
	--弹出对话框
	
	tbDailog.szTitleMsg = format("Quân Nhu Quan: Hiện tại ngươi có <color=yellow>%d<color> điểm tích lũy, có muốn mua gì không?", GetTask(747))
	tbDailog:AddOptEntry("Ta muốn mua đạo cụ", jinshop_sell)
	--tbDailog:AddOptEntry("Ta muốn đổi điểm kinh nghiệm", exp_exchange)	
	tbDailog:AddOptEntry("Sử dụng Nhạc Vương Hồn Thạch để đúc luyện Nhạc Vương Kiếm", yuewang_want)	
	--tbDailog:AddOptEntry("Chiến trường vô song mãnh tướng",wushuangmengjiang)--ẻịậôÃÍẵô	
	--tbDailog:AddOptEntry("Cửa hàng tinh lực", energy_sale);
	--tbDailog:AddOptEntry("Đổi Bí Bảo", duihuangmibao)
	--Tạm đóng kiếm gia mê cung - Modified by DinhHQ - 20110810
	--tbDailog:AddOptEntry("Dùng Nhạc Vương Hồn Thạch đổi lấy Ngọc Long Anh Hùng Thiếp", talk_yulongtie)
	--tbDailog:AddOptEntry("Bảng Tống Kim Long Hổ", sj_GetRankTop10)

	tbDailog:Show()
end

function xunzhang_exchange()
	if( GetLevel() < 40 ) then
		Talk( 1, "", "Quân Nhu Quan : Chỉ có người chơi cấp từ 50 trở lên mới có thể nhận Huy chương");
		return 0
	elseif ( GetExtPoint(0)==0 ) then
		Talk( 1, "", "Quân Nhu Quan: Chỉ có người chơi đã nạp thẻ mới có thể nhận Huy chương");
		return 0
	elseif ( CalcFreeItemCellCount() < 1 ) then
		Talk( 1, "", "Hãy chuẩn bị 1 ô trống để đặt vào 1 Huy chương");
		return 0;
	else
		Say("Quân Nhu Quan: Người có muốn dùng 500 điểm tích lũy để đổi lấy Huy chương không?", 2,"Đổi lấy Huy chương/xunzhang_do", "Hiện tại không muốn đổi/no");
	end
end

function xunzhang_do()
	if nt_getTask(747) < 500 then
		Say("Điểm tích lũy không đủ 500, không thể nhận Huy chương",0);
		return 0;
	end
	nt_setTask(747, floor(nt_getTask(747) - 500));
	local nidx = AddItem(6,1,1412,1,0,0) --获得宋金勋章
	WriteLog(format("[GetZhanGongXunZhang]\t date:%s \t Account:%s \t Name:%s \t GetItem:%s Del:500SongJinJiFen\t",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(nidx)));
	Say("Đã nhận thành công 1 Huy chương",0);
end

function exp_exchange()
	--Say("本功能暂不开放，敬请期待！", 0 )
	if( GetLevel() < 40 ) then
		Talk( 1, "", "Quân Nhu quan: Bạn chưa đạt được cấp 40 không thể tham gia Phong Vân Luận Kiếm, sao có thể lấy điểm tích lũy đổi điểm kinh nghiệm?");
	else
		if (GetTiredDegree() == 2) then
			Say("Quân Nhu Quan: Đang ở trạng thái mệt mỏi, không thể đổi điểm kinh nghiệm.",0);
		else
			local tbOpt = 
			{
				"500 điểm tích lũy/#wantpay(500)", 
				"1000 điểm tích lũy/#wantpay(1000)",
				 "2000 điểm tích lũy/#wantpay(2000)",
				  "5000 điểm tích lũy/#wantpay(5000)",
				   "Tất cả điểm tích lũy/#wantpay(9999)",
				   "Hiện tại không muốn đổi/no"
			}
			local nDate = tonumber(GetLocalDate("%Y%m%d"))
			local nHM	= tonumber(GetLocalDate("%%H%M"))
			
			
			if  20090925 <= nDate and  nDate <= 20091101 then
			--	tinsert(tbOpt, 5, format("%d点积分/#wantpayex(%d,%d)",80000,80000,0))
			end
			--活动期间(2009/09/25至2009/11/01)从12h30 至 23h30
			
			Say("Quân Nhu quan: Bạn muốn tốn bao nhiêu điểm tích lũy để đổi điểm kinh nghiệm?", getn(tbOpt), tbOpt);
		end;
	end
end;


function wantpayex(mark, nStep)
	
	if GetLevel() < 120 then
		Talk(1, "", format("Yêu cầu cần %d cấp trở lên mới có thể đổi.", 120))
		return 
	end
	
	if PlayerFunLib:CheckTaskDaily(2645, 1, "Phần thưởng này mỗi ngày chỉ có thể nhận 1 lần.", "<") ~= 1 then
		return
	end
	local nDate = tonumber(GetLocalDate("%Y%m%d"))
				
	if gb_GetTask("songjin butianshi2009", 1) ~= nDate then
		gb_SetTask("songjin butianshi2009", 1, nDate)
		gb_SetTask("songjin butianshi2009", 2, 0)
	end
	
	if gb_GetTask("songjin butianshi2009", 2) >= 10 then
		Talk(1, "", "Mỗi ngày mỗi server, 10 người nhanh nhất mới có thể đổi phần thưởng này.")
		return 
	end
	
	if( mark > nt_getTask(747) ) then
		Say("Quân Nhu quan: Điểm tích lũy của bạn không đủ.", 1, "Đóng/no");
	elseif (mark == 0) then
		Say("Quân Nhu quan: Không có điểm tích lũy mà muốn đổi điểm kinh nghiệm àh, đúng là chuyện hoang đường.", 1, "Đóng/no");
	else
		local level = GetLevel();
		local bonus = bt_exchangeexp(level, mark)
		
		local tbItem = {szName="Mảnh Bổ Thiên Thạch (trung)", tbProp={6, 1, 1309, 1, 0, 0}}
		if nStep == 1 then
			if (expchange_limit(mark) == 1) then
				nt_setTask(747, floor(nt_getTask(747) - mark))
				AddOwnExp( bonus);
				--Add120SkillExp(bonus);
				
				tbAwardTemplet:GiveAwardByList(tbItem, "MidAutumn,GetItemFromSongjin")
				gb_AppendTask("songjin butianshi2009", 2, 1)
				PlayerFunLib:AddTaskDaily(2645, 1)	
				Msg2Player("<#>Bạn đã tốn"..mark.."<#>điểm tích lũy, đổi lấy"..bonus .."<#>điểm kinh nghiệm.");
				WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Đã tốn"..mark.."điểm tích lũy, đổi lấy"..bonus.."điểm kinh nghiệm.");
			end
			
			
			
		elseif nStep == 0 then
			Say("Quân Nhu quan : Bạn có thể đổi được"..bonus.."Điểm kinh nghiệm, xác định đổi phải không?", 2, "Đúng, ta cần đổi/#wantpayex("..mark..",1"..")", "Uhm, Để ta suy nghĩ lại!/no")	
		end
		
	end	
end

function wantpay(mark)
	if (mark == 9999) then		--换取所有积分
		mark = nt_getTask(747)
	end
	
	if( mark > nt_getTask(747) ) then
		Say("Quân Nhu quan: Điểm tích lũy của bạn không đủ", 1, "Đóng/no");
	elseif (mark == 0) then
		Say("Quân Nhu quan: Không có điểm tích lũy mà muốn đổi điểm kinh nghiệm àh, đúng là chuyện hoang đường.", 1, "Đóng/no");
	else
		local level = GetLevel();
		local bonus = bt_exchangeexp(level, mark)
		Say("Quân Nhu quan: Bạn có thể đổi được"..bonus.."Điểm kinh nghiệm, xác định đổi phải không?", 2, "Đúng, ta cần đổi/#paymark("..mark..")", "Uhm, Để ta suy nghĩ lại!/no")
	end	
end

function paymark(mark)
	if (mark == 9999) then		--换取所有积分
		mark = nt_getTask(747)
	end
	
	if( mark > nt_getTask(747) ) then
		Say("Quân Nhu quan: Điểm tích lũy của bạn không đủ", 1, "Đóng/no");
	elseif (mark == 0) then
		Say("Quân Nhu quan: Không có điểm tích lũy mà muốn đổi điểm kinh nghiệm àh, đúng là chuyện hoang đường.", 1, "Đóng/no");
	else
		local level = GetLevel();
		local bonus = bt_exchangeexp(level, mark)
		if (expchange_limit(mark) == 1) then
			nt_setTask(747, floor(nt_getTask(747) - mark))
			AddOwnExp( bonus);
			--Add120SkillExp(bonus);
			Msg2Player("<#>Bạn đã tốn"..mark.."<#>điểm tích lũy, đổi lấy"..bonus .."<#>điểm kinh nghiệm.");
			WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]: Đã tốn"..mark.."điểm tích lũy, đổi lấy"..bonus.."điểm kinh nghiệm.");
		end
	end
end


function expchange_limit(cost)
	--local ww = tonumber(date("%W"))
	--local yy = tonumber(date("%Y")) - 2000
	local nNumber = tbVNG2011_ChangeSign:GetTransLife()	
	local Limit_Exp = tbLimit_Exp[nNumber]
	if ( (nt_getTask(1017) + cost) <= Limit_Exp) then
		nt_setTask(1017, nt_getTask(1017) + cost)
		return 1
	else
		Say("Quân Nhu quan: Đừng tham lam như vậy, trong một tuần không thể đổi quá<color=red>"..Limit_Exp.."<color>điểm kinh nghiệm của tích lũy", 0)
		return -1
	end
end

function nt_setTask(nTaskID, nTaskValue)
	SetTask(nTaskID, nTaskValue)
	SyncTaskValue(nTaskID) -- 同步到客户端
end

-- 获取任务状态
function nt_getTask(nTaskID)
	return GetTask(nTaskID)
end

function person_change()
	Say("Quân Nhu quan: Tại<color=yellow> bảng bình phẩm xếp hạng <color>xếp hạng<color=yellow> 5 tên<color> người chơi đầu tiên sẽ nhận được danh hiệu đặc biệt và hình tượng oai phong", 3, "Xem hình tượng nhân vật nam Tống Kim/title_male","Xem hình tượng nhân vật nữ Tống Kim/title_female","Không muốn xem đâu!/no" )
end;

function title_male()
	Describe("<link=image:\\spr\\npcres\\enemy\\enemy208\\enemy208_at.spr>Hình tượng nhân vật nam Tống Kim<link>Bình phẩm nhân vật nam có tên 5 người trong bảng xếp hạng sẽ nhận được hình tượng tương ứng", 1, "Đóng/no" );
end

function title_female()
	Describe("<link=image:\\spr\\npcres\\enemy\\enemy207\\enemy207_at.spr>Hình tượng nhân vật nữ Tống Kim<link>Bình phẩm nhân vật nữ có tên 5 người trong bảng xếp hạng sẽ nhận được hình tượng tương ứng", 1, "Đóng/no" );
end

function effect_aura()
	Say("Quân Nhu quan: Tại<color=yellow> bảng bình phẩm xếp hạng <color>xếp hạng <color=yellow>5 tên<color> nhân vật đầu tiên sẽ nhận được đặc hiệu vòng tròn đặc biệt", 6, "Xem Định Quốc Nguyên Soái Đặc Hiệu/aura_dingguo","Xem An Bang Đại Tướng Quân Đặc Hiệu/aura_anbang","Xem Phiêu Kỳ Tướng Quân Đặc Hiệu/aura_biaoji","Xem Vũ Lâm Trung Lang Đặc Hiệu/aura_yulin","Xem Chiêu Võ Hiệu úy Đặc Hiệu/aura_zhaowu","Không muốn xem đâu!/no" );
end

function aura_dingguo()
	Describe("<link=image:\\spr\\skill\\others\\title_dg.spr>Định Quốc Nguyên Soái Đặc Hiệu<link>Bình phẩm nhân vật xếp hạng 1 trong bảng xếp hạng sẽ nhận được đặc hiệu của vòng tròn", 1, "Đóng/no" );
end

function aura_anbang()
	Describe("<link=image:\\spr\\skill\\others\\title_ab.spr>An Bang Đại Tướng Quân Đặc Hiệu<link>Bình phẩm nhân vật xếp hạng 2 trong bảng xếp hạng sẽ nhận được đặc hiệu của vòng tròn", 1, "Đóng/no" );
end

function aura_biaoji()
	Describe("<link=image:\\spr\\skill\\others\\title_bj.spr>Phiêu Kỳ Tướng Quân Đặc Hiệu<link>Bình phẩm nhân vật xếp hạng 3 trong bảng xếp hạng sẽ nhận được đặc hiệu của vòng tròn", 1, "Đóng/no" );
end

function aura_yulin()
	Describe("<link=image:\\spr\\skill\\others\\title_yl.spr>Vũ Lâm Trung Lang Đặc Hiệu<link>Bình phẩm nhân vật xếp hạng 4 trong bảng xếp hạng sẽ nhận được đặc hiệu của vòng tròn", 1, "Đóng/no" );
end

function aura_zhaowu()
	Describe("<link=image:\\spr\\skill\\others\\title_zw.spr>Chiêu Võ Hiệu úy Đặc Hiệu<link>Bình phẩm nhân vật xếp hạng 5 trong bảng xếp hạng sẽ nhận được đặc hiệu của vòng tròn", 1, "Đóng/no" );
end

function yuewang_want()
	Say("Quân Nhu quan: Từ những tinh hoa có được trong Nhạc Vương Hồn Thạch ta chế tạo ra Nhạc Vương Kiếm, cần phải tốn"..YUEWANGHUN_STONECOUNT.."Viên Nhạc Vương Hồn Thạch này xác định đổi phải không?", 2, "Muốn/yuewang_change", "Để ta xem lại/no")
end

function yuewang_change()
	Say("Quân Nhu quan: Nhạc Vương Kiếm chiếm không gian trong hành trang là <color=yellow>6 (2 X 3)<color>ô, ngươi xác định còn chỗ trống trong hành trang chưa?", 2, "Muốn/yuewang_sure", "Để ta xếp gọn hành trang đã/no")
end

function yuewang_sure()
	if (CalcEquiproomItemCount(4, 507, 1, -1) >= YUEWANGHUN_STONECOUNT) then
		ConsumeEquiproomItem(YUEWANGHUN_STONECOUNT, 4, 507, 1, -1)
		AddEventItem(195)
		Say("Quân Nhu quan: Thanh Nhạc Vương Kiếm này rất quý báu, ngươi phải biết tận dụng tốt đấy!", 0)
		Msg2Player("Bạn nhận được Nhạc Vương Kiếm")
	else
		Say("Quân Nhu quan: Ngươi không có nhiều Nhạc Vương Hồn Thạch, hãy kiểm tra lại đi! Thanh Nhạc Vương Kiếm không phải người nào cũng có được đâu.", 0)
	end
end

function ore()
	Sale( 102, 4);
end

function goldenitem_menu()
	Sale( 103, 4);
end

