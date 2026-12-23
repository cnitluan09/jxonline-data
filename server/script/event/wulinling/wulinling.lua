--武林令活动
--By 小浪
--2007-03-29
Include( "\\script\\event\\wulinling\\head.lua" )

function wulinling_main()
	local aryTalk = {}
	tinsert(aryTalk,"<dec><npc>Nhân dịp Sinh nhật <color=yellow>Võ lâm Truyền Kỳ tròn 2 năm<color> (11/06/2005 - 11/06/2007), hoan nghênh mọi người đến tham gia hoạt động thu thập Võ lâm lệnh bài!");
	tinsert(aryTalk,"Ta muốn tìm hiểu hoạt động này/wulinling_about");
	
	if wulinling_date() == 1  then
		tinsert(aryTalk,"Ta đến giao lệnh bài!/wulinling_give");
	end
	tinsert(aryTalk,"Ta muốn xem số lượng Võ lâm lệnh của các bang hội đã giao/wulinling_query");
	tinsert(aryTalk,"Ta sẽ quay lại sau!/OnCancel");
	
	CreateTaskSay(aryTalk);
end

function wulinling_query()
	local szary = "<dec><npc>Lúc 00:00 sẽ cập nhật số lượng lệnh bài của từng bang hội giao nạp trong ngày và thống kê xếp hạng. \n\n";
	local nDate = tonumber(WULINLING_DATE[2]..date("%M"))
	if tonumber(GetLocalDate("%Y%m%d%H%M")) > (nDate + 5) then --推迟10分钟.防止Relay延迟问题
		checkwulinlingPh();
		if WULINLING_PHTB[1][1] ~= nil then
			szary = format("Hoạt động %s đã kết thúc, chúc mừng bang hội <color=red>%s<color> đã nhận được tư cách tham dự cuộc thi <color=yellow> Thiên Hạ Đệ Nhất Bang <color> vào tháng 5. \n",szary,WULINLING_PHTB[1][1][1]);
		end
	end
	CreateTaskSay({ szary,
			 "Ta muốn xem số lượng Võ lâm lệnh đã được bang hội thu thập/wulinling_queryMy",
			 "Ta muốn xem số lượng Võ lâm lệnh của 10 bang hội xếp hạng đầu tiên/wulinling_queryFirst",
			 "Kết thúc đối thoại/OnCancel"
		 });
end

function wulinling_queryFirst()
	if tonumber(GetLocalDate("%Y%m%d%H")) < ( tonumber(WULINLING_DATE[1]) + 100 ) then
		CreateTaskSay({"<dec><npc>Hiện chưa công bố số lượng Võ lâm lệnh của 10 bang hội xếp hạng đầu tiên","Kết thúc đối thoại/OnCancel"});
		return 0;
	end
	checkwulinlingPh();
	local szary = "<dec><npc>Xếp hạng Bang hội thu thập Võ lâm lệnh\n";
	for szkey,szName in WULINLING_PHTB[1] do
		szary = format("%s Hạng <color=yellow>%2s<color>: <color=red>%-25s<color> <color=yellow>%d<color><enter>",
							szary, tostring(szkey),szName[1],szName[2]);
	end
	CreateTaskSay({szary,"Kết thúc đối thoại/OnCancel"});
end

function wulinling_queryMy()
	
	if checkwulinlingLimit() == 0 then
		CreateTaskSay({"Xin lỗi! Đại hiệp chưa gia nhập bang hội nào cả!", "Kết thúc đối thoại/OnCancel"});
		return 0;
	end
	local szlgname = GetTongName();
	--****判断是否创建了该社团
	checkCreatLG(szlgname);
	
	--**判断是否加入了该社团
	checkJoinLG(szlgname);
	
	local nLgTaskSum = LG_GetLeagueTask(WULINLING_LGTYPE, szlgname, WULINLING_LGTASK)
	local nLgTaskPh = LG_GetLeagueTask(WULINLING_LGTYPE, szlgname, WULINLING_LGTASKPH) --排名
	--local nLgMemberTaskSum = LG_GetMemberTask(WULINLING_LGTYPE, szlgname,GetName(), WULINLING_LGMEMTASK); --成员提交量
	local szPh = "";
	if nLgTaskPh == 0 or nLgTaskPh == nil then
		szPh = "<color=yellow>hiện chưa<color>";
	else
		szPh = format("<color=yellow>%d<color>", nLgTaskPh);
	end
	CreateTaskSay({format("<dec><npc> Kết quả tham gia thu thập<enter>Bang này xếp hạng: %s<enter>Tổng số thu được: <color=yellow>%d<color><enter> ", szPh, nLgTaskSum),"Kết thúc đối thoại/OnCancel"});
	
end


function wulinling_give()
	if checkwulinlingLimit() == 0 then
		CreateTaskSay({"Xin lỗi! Đại hiệp chưa gia nhập bang hội nào cả!", "Kết thúc đối thoại/OnCancel"});
		return 0;
	end
	local szlgname = GetTongName();
	--****判断是否创建了该社团
	checkCreatLG(szlgname);
	
	--**判断是否加入了该社团
	checkJoinLG(szlgname);
	
	--**提交武林令
	wulinling_process(szlgname);
	
end

function wulinling_process(szlgname)
	local nSumCount = CalcEquiproomItemCount(6,1,WULINLING_ITEM,-1);
	--print(nSumCount);
	if nSumCount == 0 then
		CreateTaskSay({"<dec><npc>Đại hiệp chưa có lệnh bài nào trong người!","Kết thúc đối thoại/OnCancel"});
		return 0;
	end
	--删物品
	if ConsumeEquiproomItem(nSumCount,6,1,WULINLING_ITEM,-1) ~= 1 then
		WriteLog(format("[Võ Lâm lệnh]\t%s\tAccount:%s\tName:%s\tXóa vật phẩm thất bại: Võ lâm lệnh ",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName() ));
		CreateTaskSay({"<dec><npc>Không thể giao Võ lâm lệnh !","Kết thúc đối thoại/OnCancel"});
		return 0;
	end
	--设置变量
	local nLgTaskSum = LG_GetLeagueTask(WULINLING_LGTYPE, szlgname, WULINLING_LGTASK)
	if nLgTaskSum == nil then
		LG_ApplySetLeagueTask(WULINLING_LGTYPE, szlgname, WULINLING_LGTASK, 0 , "", "");
	end
	LG_ApplyAppendLeagueTask(WULINLING_LGTYPE, szlgname, WULINLING_LGTASK, nSumCount, "", "")
	LG_ApplySetLeagueTask(WULINLING_LGTYPE, szlgname, WULINLING_LGTASKDATA, date("%m%d%H%M%S") , "", "");

	--LG_ApplyAppendMemberTask(WULINLING_LGTYPE, szlgname, GetName(), WULINLING_LGMEMTASK, nSumCount, "","");
	
	--LG_ApplySetLeagueTask(WULINLING_LGTYPE, szlgname, WULINLING_LGTASKPH, 1 , "", "");
	WriteLog(format("[Võ Lâm lệnh]\t%s\tAccount:%s\tName:%s\t giao Võ lâm lệnh thành công. Tổng số: %d",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(), nSumCount));
	CreateTaskSay({"<dec><npc>Bạn đã giao thành công " .. nSumCount .. " Võ lâm lệnh", "Kết thúc đối thoại/OnCancel"});
end

function wulinling_about()
	CreateTaskSay({"<dec><npc>Từ <color=yellow>ngày 6 tháng 4<color> đến <color=yellow>24h ngày 26 tháng 4<color>, quái vật tại các khu vực luyện công từ cấp 50 trở lên sẽ ngẫu nhiên rơi ra Võ lâm lệnh. Bang hội nào thu thập và giao cho Võ lâm Truyền nhân tại các thành thị nhiều nhất sẽ nhận được tư cách tham gia cuộc thi đấu <color=yellow>Thiên hạ đệ nhất bang<color> (Xem thông tin chi tiết trên trang chủ)!","Kết thúc đối thoại/OnCancel"});
end


function OnCancel()
	
end
