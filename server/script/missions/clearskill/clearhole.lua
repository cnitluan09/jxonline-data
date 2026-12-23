Include("\\script\\missions\\clearskill\\head.lua");
Include("\\script\\task\\system\\task_string.lua");

TTID_CityIndex 	= 101;

-- 洗点洞(第一层)相关功能
-- 返回值: -1 失败，1成功
function CSP_EnterClearMap(nCityIndex)
	nLevel = GetLevel();
	if (nLevel < CSP_NEEDLEVEL) then
		Talk(1, "", "Tráng sĩ chưa đạt cấp "..CSP_NEEDLEVEL..", chưa thể vào đảo Tẩy Tủy")
		return -1;
	end
	
	if (GetCamp() == 0) then
		Talk(1, "", "Ngươi không có kỹ năng nào, vậy mà cũng muốn đi tẩy tủy ư? ")
		return -1;
	end

	-- 将城市号记录到临时变量中
	SetTaskTemp(TTID_CityIndex, nCityIndex);
	
	-- 去洗髓岛的免费次数
	nResult = GetTask(CSP_TID_ClearFreeTime);
	if (nResult < CSP_MAXClearTime) then -- 免费进岛
		Say("Cơ hội vào đảo tẩy Tủy miễn phí chỉ có <color=red>"..CSP_MAXClearTime.."lần<color>. Tráng sĩ đã suy nghĩ kỹ chưa?", 2, "Đi đảo Tẩy Tủy/CSP_FreeEnterClearMap", "Để nghỉ thêm một chút /gotocsm_no")
		return 1;
	else
		-- 没有免费机会了，找水晶或宝石
		strNoFree = 
		{
			"Xa phu: Ngươi đã hết lần tẩy tủy miễn phí rồi",		
--			"<#>Xa phu: Lần dùng miễn phí đã dùng hết, nhưng các hạ có thể sử dụng <color=blue>Thủy Tinh (hoặc Bạch Ngọc)<color> hoặc <color=blue>Tinh Hồng Bảo Thạch (hoặc Tử Ngọc) <color> để có thể đi vào đảo tẩy tủy. Ngươi có đồng ý như vậy không?",
			"Chỉ tẩy điểm kỹ năng [3 viên Thủy Tinh]/CSP_JEnterClearMap_Skill",
			--"Chỉ tẩy điểm kỹ năng [Bạch Ngọc]/CSP_JEnterClearMap_Skill2",
			"Chỉ tẩy điểm tiềm năng [6 viên Tinh Hồng Bảo Thạch]/CSP_JEnterClearMap_Prop",
			--"Chỉ tẩy điểm tiềm năng [Tử Ngọc]/CSP_JEnterClearMap_Prop2",
			"Tẩy cả điểm tiềm năng và kỹ năng [3 viên Thủy Tinh + 6 viên Tinh Hồng Bảo Thạch]/CSP_JEnterClearMap_All",
			--"Tẩy điểm kỹ năng tiềm năng [Bạch Ngọc + Tử Ngọc]/CSP_JEnterClearMap_All2",
			"Để ra nghĩ lại/CSP_Cancel"
		};
		-- Say(strNoFree[1], 7, strNoFree[2], strNoFree[3], strNoFree[4], strNoFree[5], strNoFree[6], strNoFree[7], strNoFree[8]);
		CreateTaskSay(strNoFree)
		return 1;
	end
	return 1;
end;

-- 免费进岛的机会
function CSP_FreeEnterClearMap()
	
	-- 记录进岛洗点类型
	SetTask(CSP_TID_ClearType, CSP_CTYPE_ALL); -- ȫϴ
	CSP_EnterClearMapCore();
end

-- 使用宝石换取进岛洗点的机会 - 技能点
-- JEnter - JewelEnter
function CSP_JEnterClearMap_Skill()
	j238 = GetItemCountEx(238)
	j239 = GetItemCountEx(239)
	j240 = GetItemCountEx(240)
	nJCount = j238 + j239 + j240;
	if (nJCount < CSP_NEEDJEWEL_SKILL) then
		Talk(1,"","Ngươi không mang <color=blue>3 viên Thủy Tinh <color>. Đừng nóng ruột tìm đủ rồi hãy quay lại. ")
		return -1;
	end
	if (nJCount > CSP_NEEDJEWEL_SKILL) then
		Talk(1, "", "Trên người ngươi đem theo rất nhiều Thủy Tinh, ta không tiện quyết định giùm ngươi sử dụng 3 viên nào, hay là hãy cất những thứ còn dư vào rương chứa đồ? ")
		return -1;
	end

	-- 扣水晶
	for i = 1,j238 do DelItemEx(238) end
	for i = 1,j239 do DelItemEx(239) end
	for i = 1,j240 do DelItemEx(240) end
	
	CSP_WriteLog("Sử dụng rồi"..nJCount.."Hạt thủy tinh, tiến vào đảo Tẩy Tủy");
	-- 记录进岛洗点类型
	SetTask(CSP_TID_ClearType, CSP_CTYPE_SKILL); -- 洗技能点
	CSP_EnterClearMapCore(); -- 进入洗髓岛
	Msg2Player("Tiến vào đảo Tẩy tủy, bạn có thể có vô số lần tẩy điểm kỹ năng. ");

end;

-- 使用宝石换取进岛洗点的机会 - 潜能点
-- JEnter - JewelEnter
function CSP_JEnterClearMap_Prop()
	j353 = GetItemCountEx(353)
	if (j353 < CSP_NEEDJEWEL_PROP) then
		Talk(1,"","Ngươi không mang <color=red>6 viên Tinh Hồng Bảo Thạch <color>. Đừng nóng ruột, tìm đủ rồi hãy quay lại. ")
		return -1;
	end
	
	-- 扣猩红宝石(六颗)
	for i = 1, CSP_NEEDJEWEL_PROP do DelItemEx(353) end

	CSP_WriteLog("Sử dụng rồi"..CSP_NEEDJEWEL_PROP.."Hạt tinh hồng bảo thạch, tiến vào đảo Tẩy Tủy");
	-- 记录进岛洗点类型
	SetTask(CSP_TID_ClearType, CSP_CTYPE_PROP); -- 洗潜能点
	CSP_EnterClearMapCore(); -- 进入洗髓岛
	Msg2Player("Tiến vào đảo Tẩy tủy, bạn có thể có vô số lần tẩy điểm kỹ năng. ");
end;

-- 使用宝石换取进岛洗点的机会 - 技能点&潜能点
-- JEnter - JewelEnter
function CSP_JEnterClearMap_All()
	j353 = GetItemCountEx(353)
	if (j353 < CSP_NEEDJEWEL_PROP) then
		Talk(1,"","Ngươi không mang <color=red>6 viên Tinh Hồng Bảo Thạch <color>. Đừng nóng ruột, tìm đủ rồi hãy quay lại. ")
		return -1;
	end
	
	j238 = GetItemCountEx(238)
	j239 = GetItemCountEx(239)
	j240 = GetItemCountEx(240)
	nJCount = j238 + j239 + j240;
	if (nJCount < CSP_NEEDJEWEL_SKILL) then
		Talk(1,"","Ngươi không mang <color=blue>3 viên Thủy Tinh <color>. Đừng nóng ruột tìm đủ rồi hãy quay lại. ")
		return -1;
	end
	if (nJCount > CSP_NEEDJEWEL_SKILL) then
		Talk(1, "", "Trên người ngươi đem theo rất nhiều Thủy Tinh, ta không tiện quyết định giùm ngươi sử dụng 3 viên nào, hay là hãy cất những thứ còn dư vào rương chứa đồ? ")
		return -1;
	end
	
	-- 扣猩红宝石(六颗)
	for i = 1,CSP_NEEDJEWEL_PROP do DelItemEx(353) end
	-- 扣水晶
	for i = 1,j238 do DelItemEx(238) end
	for i = 1,j239 do DelItemEx(239) end
	for i = 1,j240 do DelItemEx(240) end	

	CSP_WriteLog("Sử dụng rồi"..nJCount.."Hạt thủy tinh, và "..CSP_NEEDJEWEL_PROP.."Hạt tinh hồng bảo thạch, tiến vào đảo Tẩy Tủy");
	SetTask(CSP_TID_ClearType, CSP_CTYPE_ALL); -- 洗技能点和潜能点
	CSP_EnterClearMapCore(); -- 进入洗髓岛
	Msg2Player("Tiến vào đảo Tẩy tủy, bạn có thể có vô số lần tẩy điểm kỹ năng. ");
end;

function CSP_Cancel()
end

-- 进岛的核心函数
function CSP_EnterClearMapCore()
	-- 从临时变量中取出城市号
	nCityIndex = GetTaskTemp(TTID_CityIndex);
	nMapID = CSP_GetClearMapID(nCityIndex);
	-- 地图找不到，返回
	if (nMapID == -1) then
		CSP_WriteLog("ID khu vực:"..nMapID.." tìm không thấy, vào đảo Tẩy Tủy thất bại!");
		return -1;
	end

	LeaveTeam();
	nResult = NewWorld(nMapID,1615,3200);
	if (nResult == 0) then
		CSP_WriteLog("ID khu vực:"..nMapID.." Nhập điểm có sai sót, vào đảo Tẩy Tủy thất bại!");
		Msg2Player("Nhập điểm có sai sót!");
		return -1;
	end
	
	-- 屏蔽某些功能：不能使用回城符、心心相映符，不允许摆摊
	DisabledUseTownP(1);
	DisabledUseHeart(1);
	DisabledStall(1);
	
	-- 设置非战斗状态
	SetFightState(0)
	
	-- 记录重生点(离开时复原)
	nSWID, nRevID = GetPlayerRev();
	SetTask(CSP_TID_RevivalSWID, nSWID);
	SetTask(CSP_TID_ReviveID, nRevID);
	
	-- 设置新的临时重生点
	SetRevPos(nMapID, CSP_RevieSWID);
	SetPunish(0);	
end;

-- 返回值: -1 失败，1成功
function CSP_LeaveClearMap(nClearMapID)
	nCityIndex = CSP_GetCityIndexByClearMap(nClearMapID);
	if (nCityIndex == -1) then
		return -1;
	end

	-- 恢复重生点(只有状态合法时，才重设重生点)
	if (CSP_CheckValid() == 1) then
		nSWID = GetTask(CSP_TID_RevivalSWID);
		nRevID = GetTask(CSP_TID_ReviveID);
		SetRevPos(nSWID, nRevID);
	end
		
	-- 关闭被屏蔽的功能：不能使用回城符、心心相映符，不允许摆摊
	DisabledUseTownP(0);
	DisabledUseHeart(0);
	DisabledStall(0);
	
	-- 离岛时离开队伍
	LeaveTeam();
	
	-- 设置非战斗状态
	SetFightState(0);
	SetPunish(1);
	SetLogoutRV(0);

	nResult = GetTask(CSP_TID_ClearFreeTime);
	if (nResult < CSP_MAXClearTime) then -- 免费进岛
		SetTask(CSP_TID_ClearFreeTime, nResult + 1) -- 记录免费次数
	else
		SetTask(CSP_TID_JewelEnterTime, GetTask(CSP_TID_JewelEnterTime) + 1) -- 记录使用宝石进入次数
	end
	

	if (nCityIndex == 1) then
		NewWorld(1, 1557, 3112) -- 凤翔		
	elseif (nCityIndex == 2) then
		NewWorld(11, 3193, 5192) -- 成都	
	elseif (nCityIndex == 3) then
		NewWorld(162, 1669, 3129) -- 大理	
	elseif (nCityIndex == 4) then
		NewWorld(37, 1598, 3000) -- 汴京
	elseif (nCityIndex == 5) then
		NewWorld(78, 1592, 3377) -- 襄阳
	elseif (nCityIndex == 6) then
		NewWorld(80, 1670, 2996) -- 扬州		
	elseif (nCityIndex == 7) then
		NewWorld(176, 1603, 2917) -- 临安
	else
		Msg2Player("Hệ thống xuất hiện sự cố! Vui lòng tìm nhân viên phục vụ xác nhận giải quyết vấn đề. ");
	end	
end;


function CSP_JEnterClearMap_Skill2()
	if (CalcItemCount(3, 6, 1, 2390,-1) < CSP_NEEDJEWEL_SKILL2) then
		Talk(1,"","Xa phu: Trên người không có <color=blue>Bạch Ngọc<color>. Hay là để quên ở đâu đó rồi?")
		return -1;
	end

	if (ConsumeItem(3, 1, 6,1,2390,-1) ~= 1) then
		return -1;
	end
	
	CSP_WriteLog(format("Đã sử dụng %d Bạch Ngọc, tiến vào đảo tẩy tủy", CSP_NEEDJEWEL_SKILL2));
	-- 记录进岛洗点类型
	SetTask(CSP_TID_ClearType, CSP_CTYPE_SKILL); -- 洗技能点
	CSP_EnterClearMapCore(); -- 进入洗髓岛
	Msg2Player("Tiến vào đảo Tẩy tủy, bạn có thể có vô số lần tẩy điểm kỹ năng. ");

end;

-- 使用宝石换取进岛洗点的机会 - 潜能点
-- JEnter - JewelEnter
function CSP_JEnterClearMap_Prop2()
	if (CalcItemCount(3, 6, 1, 2391,-1) < CSP_NEEDJEWEL_PROP2) then
		Talk(1,"","Xa phu: Trên người không có <color=red>Tử Ngọc<color>. Hay là để quên ở đâu đó rồi?")
		return -1;
	end
	
	if (ConsumeItem(3, 1, 6,1,2391,-1) ~= 1) then
		return -1;
	end
	
	CSP_WriteLog(format("Đã sử dụng %d Tử Ngọc, tiến vào đảo tẩy tủy", CSP_NEEDJEWEL_PROP2));
	-- 记录进岛洗点类型
	SetTask(CSP_TID_ClearType, CSP_CTYPE_PROP); -- 洗潜能点
	CSP_EnterClearMapCore(); -- 进入洗髓岛
	Msg2Player("Tiến vào đảo Tẩy tủy, bạn có thể có vô số lần tẩy điểm kỹ năng. ");
end;

-- 使用宝石换取进岛洗点的机会 - 技能点&潜能点
-- JEnter - JewelEnter
function CSP_JEnterClearMap_All2()
	if (CalcItemCount(3, 6, 1, 2390,-1) < CSP_NEEDJEWEL_SKILL2) then
		Talk(1,"","Xa phu: Trên người không có <color=blue>Bạch Ngọc<color>. Hay là để quên ở đâu đó rồi?")
		return -1;
	end
	
	if (CalcItemCount(3, 6, 1, 2391,-1) < CSP_NEEDJEWEL_PROP2) then
		Talk(1,"","Xa phu: Trên người không có <color=red>Tử Ngọc<color>. Hay là để quên ở đâu đó rồi?")
		return -1;
	end
	
	if (ConsumeItem(3, 1, 6,1,2390,-1) ~= 1 or ConsumeItem(3, 1, 6,1,2391,-1) ~= 1) then
		return -1;
	end
	
	CSP_WriteLog(format("Đã sử dụng %d %s và %d %s, tiến vào đảo tẩy tủy",CSP_NEEDJEWEL_SKILL2, "Bạch Ngọc", CSP_NEEDJEWEL_PROP2, "Tử Ngọc") );
	SetTask(CSP_TID_ClearType, CSP_CTYPE_ALL); -- 洗技能点和潜能点
	CSP_EnterClearMapCore(); -- 进入洗髓岛
	Msg2Player("Tiến vào đảo Tẩy tủy, bạn có thể có vô số lần tẩy điểm kỹ năng. ");
end;


