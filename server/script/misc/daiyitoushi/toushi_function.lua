-- ====================== 文件信息 ======================

-- 剑侠情缘网络版一“带艺投师”头文件

-- Edited by 子非魚
-- 2008/02/28 12:10

-- ======================================================

IncludeLib("LEAGUE");
Include("\\script\\misc\\daiyitoushi\\toushi_head.lua");
Include("\\script\\misc\\daiyitoushi\\toushi_resetbase.lua");
Include("\\script\\lib\\gb_modulefuncs.lua");


-- 检查“带艺投师”，退出门派的条件：等级达到120级，或120级以上
function toushiCheckApplyState()
	if (GetLevel() < 120) then
		return TOUSHI_LVLERR;
	end
	
	if (GetLastFactionNumber() == -1) then
		return TOUSHI_NOFACTERR;
	end
	
	return TOUSHI_SUCCEED;
end


-- 检查“带艺投师”，加入新门派条件
function toushiCheckTransFactState(nFactionNumb, nStage)
	local bFlag			= GetTask(TSK_TOUSHI_FLAG);				-- 获得转投师门的标记
	local nMyFacNumb	= GetLastFactionNumber();				-- 获得原门派ID
	local nSex			= GetSex();								-- 角色性别
	local nLastChange   = GetTask(TSK_LAST_CHANGE_FACTION)      -- 上次转投师门标记
	local nCurTime      = tonumber( GetCurServerTime() );
	
	if (bFlag == 0) then
		return TOUSHI_FLAGERR;
	end
	
	if (bFlag >= 2) then
		return TOUSHI_UNKNOWN;
	end
	
	if (nMyFacNumb == -1) then
		return TOUSHI_NOFACTERR;
	end
	--Bỏ giới hạn thời gian chuyển môn phái - Modified By DinhHQ - 20110813
--	if ((nCurTime - nLastChange) < TOUSHI_COLDDOWN_TIME) then
--	    return TOUSHI_TIMEERR;
--	end
	
	if ((nSex == 0 and (nFactionNumb == 4 or nFactionNumb == 5)) or (nSex == 1 and nFactionNumb == 0)) then
		return TOUSHI_MALEERR;
	end
	
	if (nMyFacNumb == nFactionNumb) then
		return TOUSHI_EQFACTERR;
	end
	
	if (GetLevel() < 120) then
		return TOUSHI_LVLERR;
	end
	
	if (nStage == 2) then
--		if (check_zhuansheng_league(LG_WLLSLEAGUE) == 1) then
--			return TOUSHI_LGERR;
--		end
		
		if (CalcItemCount(2,0,-1,-1,-1) > 0) then
			return TOUSHI_EQUIPERR;
		end
	end
	
	if (GetTask(TSK_TOUSHI_COUNT) == 0 and CalcFreeItemCellCount() < 2) then
		return TOUSHI_NOFREEBAG;
	end
	
	return TOUSHI_SUCCEED;
end


function toushiGetHierarchTitle(nFactionNumb)
	if (nFactionNumb == 7 or nFactionNumb == 3) then			-- 五毒教，天忍教 为教主
		return TB_TOUSHI_HIERARCH[2];
	elseif (nFactionNumb == 1 or TB_TOUSHI_HIERARCH == 6) then	-- 天王帮，丐帮 为帮主
		return TB_TOUSHI_HIERARCH[3];
	else														-- 其他 为掌门
		return TB_TOUSHI_HIERARCH[1];
	end
end


function toushiGetSexName(nSex)
	if (nSex == 0) then
		return "Nam";
	else
		return "Nữ ";
	end
end


function OnCancel()
end

function daiyitoushi_main(nFactionNumb)
	--if (gb_GetModule("SWITH_DAIYITOUSHI") ~= 1) then
		--Say("Xin lỗi, công năng này tạm thời đã bị đóng, thời gian mở lại sẽ đựoc thông báo sau ", 0);
		--return 1;
	--end
	
	local nFlag	= GetTask(TSK_TOUSHI_FLAG);
	local tbDes	= {"<dec><npc>Thiên hạ đại loạn như  ngày hôm nay, các đại môn phái trong võ lâm ai cũng chỉ biết lo cho cái lợi của mình, tùy theo chiến sự mà bế quan,  trung nhân võ lâm thì bị tổn thất hơn quá nửa. Vị kế võ lâm hương hỏa, trùng tân chấn hưng võ lâm. Tôn mệnh võ lâm minh chủ, kể từ hôm nay các đại môn phái xóa bỏ các quy tắc, mở rộng môn quy, cho phép các đệ tử gia nhập các môn phái khác, để cùng nhau ấn chứng võ học, sáng lập ra những tuyệt học võ công mới lạ, trung hưng ngã võ lâm."};
	
	if (nFlag == 0) then
		tinsert(tbDes, format("Đái nghệ đầu sư, chuyển môn phái/#toushiApplyEnter(%d)", nFactionNumb));
	elseif (nFlag == 1) then
		tinsert(tbDes, format("Đái nghệ đầu sư, bái nhập môn hạ/#toushiTransEnter(%d)", nFactionNumb));
	elseif (nFlag == 2 and GetLastFactionNumber() == nFactionNumb) then
		tbDes	= {"<dec><npc>Nếu như ngươi đã muốn gia nhập bổn phải, sau này phải chuyên tâm mà khổ luyện, sớm có ngày ngộ ra được tuyệt kỹ võ học"};
	else
		tbDes	= {"<dec><npc>Xem ra, vị <sex> này mang gánh nặng trên vai trùng tân chấn hưng võ lâm."};
	end
	
	tinsert(tbDes, "Kết thúc đối thoại/OnCancel");
	
	CreateTaskSay(tbDes);
end
--

-- 带艺投师，转投门派
function toushiApplyEnter(nFactionNumb)
	
	local nTaskValue = GetTask(2885)
	local nTmpRes = floor(nTaskValue/100)
	if nTaskValue > 0 and mod(nTmpRes, 100) < 14 then
		Msg2Player("Ngươi đã nhận nhiệm vụ kỹ năng 150, xin hãy hoàn thành nhiệm vụ rồi hãy đến gặp ta")
		return 
	end
	local nSex	= GetSex();
	local szDes = "";
	local szHierarchTitle	= toushiGetHierarchTitle(nFactionNumb);
	
	if (GetLastFactionNumber() ~= nFactionNumb) then
		CreateTaskSay({TB_TOUSHI_ERR_MSG[TOUSHI_FLAGERR], "Kết thúc đối thoại/OnCancel"});
		return
	end
	
    local nLastChange   = GetTask(TSK_LAST_CHANGE_FACTION)      -- 上次转投师门标记
	local nCurTime      = tonumber( GetCurServerTime() );
	--Bỏ giới hạn thời gian chuyển môn phái - Modified By DinhHQ - 20110813
--	if ((nCurTime - nLastChange) < TOUSHI_COLDDOWN_TIME) then
--	    CreateTaskSay({TB_TOUSHI_ERR_MSG[TOUSHI_TIMEERR], "Kết thúc đối thoại/OnCancel"});
--	    return
--	end
	
	if (nSex == 1) then
		szDes = "{Nếu như có được tín vật của bang chủ thiên vương bang Dương Anh thì có thể gia nhập môn phái thiên vương.}";
	end
	
	szDes	= format("<dec><npc>Võ học trong giới võ lâm của chúng ta bác đại uyên thâm, làm sư phụ ta cũng muốn mở rộng môn quy để cùng nhau ứng chính các môn phái khác, nay ta để ngươi rời khỏi  bổn môn ta cũng có thể thu nhận %s môn phái đệ tử . %s<enter>, con đường cầu mong võ học quả không dễ dàng chút nào, là một sư phụ ta cũng phải thử thách ngươi một phen. Nếu như ngươi có thể{{đạt đến cấp 120}} hơn nữa còn phải tìm về đây cho bổn phái tín vật đã bị thất lạc từ lâu {{ “Tín Vật Môn Phái”}}, sư phụ  mới cho ngươi hạ sơn.", 
				toushiGetSexName(nSex),
				szDes);
	
	
	CreateTaskSay({szDes,
					format("%s yên tâm, đệ tử sẽ đem tín vật về đây./OnCancel", szHierarchTitle),
					format("%s, Xin mời xem đây có phải là tín vật môn phái?/#toushiApplyMenPaiXinWu(%d)", szHierarchTitle, nFactionNumb),
					"Kết thúc đối thoại/OnCancel"
				});
end

-- 给与界面提交门派信物
function toushiApplyMenPaiXinWu()
	local bFlag = toushiCheckApplyState();
	if (bFlag == TOUSHI_SUCCEED) then
		GiveItemUI("Trình tín vật môn phái", "Bỏ tín vật môn phái vào ô trống bên dưới.", "toushiApplyShowXinWu", "OnCancel", 1);
	else
		CreateTaskSay({TB_TOUSHI_ERR_MSG[bFlag], "Kết thúc đối thoại/OnCancel"});
	end
end

-- 出示信物判断，并进行退出门派处理
-- 这里的退出门派仅仅设置允许转投他门变量标记
function toushiApplyShowXinWu(nCount)
	if (nCount ~= 1) then
		CreateTaskSay({"<dec><npc>Tín Vật Môn Phái không phải là món đồ chơi của trẻ con. Không lẽ ngươi muốn làm mờ mắt ta hay sao?", 
						"Trình lại môn phái tín vật/toushiApplyMenPaiXinWu",
						"Mạn phép cho ta tìm lại một lần nữa/OnCancel"
					});
		return 0;
	end
	
	local nItemIdx = GetGiveItemUnit(nCount);		--由给与界面中物品序号获得物品索引
	local nG, nD, nP = GetItemProp(nItemIdx);		--获得物品的ID属性值
	local szKey = join({nG, nD, nP});
	
	if (szKey ~= join(TB_TOUSHI_MENPAIXINWU)) then
		CreateTaskSay({"<dec><npc>Tín Vật Môn Phái không phải là món đồ chơi của trẻ con. Không lẽ ngươi muốn làm mờ mắt ta hay sao?", 
						"Trình lại môn phái tín vật/toushiApplyMenPaiXinWu",
						"Mạn phép cho ta tìm lại một lần nữa/OnCancel"
					});
		return 0;
	end
	
	--
	RemoveItemByIndex(nItemIdx);					-- 删除门派信物
	SetTask(TSK_TOUSHI_FLAG, 1);					-- 设置带艺投师申请成功标记
	WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\tLevel:%d,FactionId:%d%s",
				"Đái nghệ đầu sư",
				GetLocalDate("%Y-%m-%d %X"),
				GetName(), GetAccount(),
				GetLevel(), GetLastFactionNumber(),
				"Đưa ra môn phái tín vật, yêu cầu chuyển môn phái thành công"));
				
	CreateTaskSay({"<dec><npc>Đúng vật này rồi, ta phê chuẩn cho ngươi hạ sơn, ta mong rằng ngươi sớm có ngày ngộ ra được tuyệt kỹ võ học để quang đại ngã võ lâm.", "Đệ tử nhất định sẽ nghe lời dạy của sư phụ/OnCancel"});
end

-- 带艺投师，拜入门墙
function toushiTransEnter(nFactionNumb)
	local nTaskValue = GetTask(2885)
	local nTmpRes = floor(nTaskValue/100)
	if nTaskValue > 0 and mod(nTmpRes, 100) < 14 then
		Msg2Player("Ngươi đã nhận nhiệm vụ kỹ năng 150, xin hãy hoàn thành nhiệm vụ rồi hãy đến gặp ta")
		return 
	end
	local bFlag				= toushiCheckTransFactState(nFactionNumb, 1);
	local nSex				= GetSex();
	local szHierarchTitle	= toushiGetHierarchTitle(nFactionNumb);
	
	if (bFlag == TOUSHI_SUCCEED) then
		
		local szDes = "<dec><npc>Vị <sex> này, ngươi đã tìm được đường đến chỗ của ta đây, ta buộc ngươi phải quên đi những tuyệt học mà ngươi đã lãnh ngộ được từ sư phụ của ngươi. {{ ngươi phải biết rằng đã là gia nhập bổn môn, thì những võ công đã học trước đây không thể sử dụng, đương nhiên ta sẽ truyền thụ võ công của bổn phái cho ngươi, đưa ngươi gia nhập bổn phái, ta tin tưởng rằng sẽ không tổn thất thế lực.}} ngươi đã nghĩ kỹ chưa đó, quả thực là ngươi muốn gia nhập bổn phái hay không?";
		
		if (nFactionNumb == 1 and nSex == 1) then
			szDes = "<dec><npc>Vị <sex> này, ngươi đã tìm được đường đến chỗ của ta đây, ta buộc ngươi phải quên đi những tuyệt học mà ngươi đã lãnh ngộ được từ sư phụ của ngươi. Có điều bổn phái ta vốn dĩ không thu nhận nữ đệ tử, là vì sợ rằng nữ đệ tử sẽ không lĩnh ngộ được công pháp thuần dương của bổn phái. Mãi cho đến nửa năm trước đây bổn bang chủ vô tình đạt được một Thiếp Cổ Phương, mới tìm được công pháp chế giải. Chỉ là bí dược ở trong phương thuốc này cũng không lấy gì ổn định cho lắm, cần phải có bổn bang chủ truyền công đã thông kinh mạch. Nếu như ngươi có thể tìm được {{ Tín vật của bổn bang chủ }}, mới có thể gia nhập bổn bang. Ngoài ra {{ ngươi cũng phải biết rằng đã là gia nhập bổn môn, thì những võ công đã học trước đây không thể sử dụng, đương nhiên ta sẽ truyền thụ võ công của bổn phái cho ngươi, đưa ngươi gia nhập bổn phái, ta tin tưởng rằng sẽ không tổn thất thế lực.}} ngươi đã nghĩ kỹ chưa đó, quả thực là ngươi muốn gia nhập bổn phái hay không?";
		end
		
		CreateTaskSay({szDes, 
				format("%s, ta đã nghĩ kỹ rồi, muốn gia nhập môn phái của bổn bang./#toushiTransSureTodo(%d)", szHierarchTitle, nFactionNumb),
				format("%s, để ta suy nghĩ thêm/OnCancel", szHierarchTitle),
			});
		
	else
		CreateTaskSay({TB_TOUSHI_ERR_MSG[bFlag], "Kết thúc đối thoại/OnCancel"});
	end
end

-- 提示转职成功后,需要设置90级技能熟练度
function toushiTransSureTodo(nFactionNumb)
	local tbDescrib		= {"<dec><npc>Ngươi cần phải lựa chọn con đường chủ công:"};

	for k, v in TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].tbSkillID[90] do
		if (type(v) == "table") then
			tbDescrib[getn(tbDescrib) + 1]	= format("%s/#toushiTransSure(%d, %d)", v[3], nFactionNumb, k);
		end
	end
	
	tbDescrib[getn(tbDescrib) + 1]	= "Ta cần phải suy nghĩ thêm/OnCancel";
	
	CreateTaskSay(tbDescrib);
end


-- 确认拜入门墙，判断角色状态，处理角色属性
function toushiTransSure(nFactionNumb, nMagicIdx)
	local bFlag	= toushiCheckTransFactState(nFactionNumb, 2);
	local nSex	= GetSex();
	local szLog	= "";
	
	if (bFlag == TOUSHI_SUCCEED) then
		
		if (nFactionNumb == 1 and nSex == 1) then
			--local ndnumzimu		= CalcItemCount(23, unpack(TB_TOUSHI_YANGYINGXINWU), -1);	-- 检查子母袋
			local ndnumbeibao	= CalcItemCount(3, TB_TOUSHI_YANGYINGXINWU[1],TB_TOUSHI_YANGYINGXINWU[2],TB_TOUSHI_YANGYINGXINWU[3], -1);	-- 检查背包
			
			if (ndnumbeibao >= 1) then
				ConsumeItem(3, 1, TB_TOUSHI_YANGYINGXINWU[1],TB_TOUSHI_YANGYINGXINWU[2],TB_TOUSHI_YANGYINGXINWU[3], -1);
			--elseif (ndnumzimu >= 1) then
			--	ConsumeItem(23, 1, unpack(TB_TOUSHI_YANGYINGXINWU), -1);
			
			else
				CreateTaskSay({TB_TOUSHI_ERR_MSG[TOUSHI_TWFEMALEERR], "Kết thúc đối thoại/OnCancel"});
				return TOUSHI_TWFEMALEERR;
			end
			
			szLog = "Giao tín vật của Dương Anh thành công";
		end
		
		local bTrans = toushiDoTransPlayer(GetLastFactionNumber(), nFactionNumb, nMagicIdx, szLog);			-- 处理角色相关属性
		
		-- 设置冷却时间
		local nCurTime = tonumber( GetCurServerTime() );
		SetTask(TSK_LAST_CHANGE_FACTION, nCurTime);
	else
		CreateTaskSay({TB_TOUSHI_ERR_MSG[bFlag], "Kết thúc đối thoại/OnCancel"});
	end
end


-- 转换角色加入对应门派
-- 设置角色五行，门派，称号，阵营，门派任务变量
function toushiDoTransPlayer(nMyFacNumb, nFactionNumb, nMagicIdx, szLog)
	LeaveTeam();															-- 先做离队操作
	
	local nLevel		= GetLevel();
	local tbOldSkill	= TB_DAIYITOUSHI_FACTS[nMyFacNumb + 1].tbSkillID;
	local tbNewSkill	= TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].tbSkillID;
	local tb90SkillExp		= {};
	local tb120SkillExp	= {};
	local tb150SkillExp	= {};
	
	zhuansheng_clear_skill(0, 0)											-- 调用转生 洗技能点函数
	
	for i = 1, getn(tbOldSkill[90]) do										-- 保留原技能熟练度
		if (type(tbOldSkill[90][i]) == "table") then
			local nMagicLvl, nMagicExp, nMagicExpPre		= toushiGetMagicProp(tbOldSkill[90][i][1]);

--			if (nMagicLvl == 0) then
--				nMagicLvl = 1;
--			end

			if (tb90SkillExp.nShuliandu == nil) then
				tb90SkillExp.nShuliandu = {};
			end
			if (nMagicLvl > 0) then
				
				tb90SkillExp.nShuliandu[getn(tb90SkillExp.nShuliandu) + 1]	= {["nMagicLvl"] = nMagicLvl, ["nMagicExpPre"] = nMagicExpPre};
			end
		else
			
			if (HaveMagic(tbOldSkill[90][i]) >= 0) then
				tb90SkillExp.nJinengdian = 1;
			end
		end
	end
	
	sort(tb90SkillExp.nShuliandu, toushiSortSkillsExp);									-- 对熟练度等级经验做排序，给主攻路线加最高熟练度
	
	if (HaveMagic(tbOldSkill[120][1][1]) > 0) then							-- 保留120级技能熟练度
		local nMagicLvl, nMagicExp, nMagicExpPre		= toushiGetMagicProp(tbOldSkill[120][1][1]);
		
--		if (nMagicLvl == 0) then
--			nMagicLvl = 1;
--		end
		tb120SkillExp = {["nMagicLvl"] = nMagicLvl, ["nMagicExpPre"] = nMagicExpPre};
	end
	
	for i = 1, getn(tbOldSkill[150]) do
		if (type(tbOldSkill[150][i]) == "table") then
			local nMagicLvl, nMagicExp, nMagicExpPre		= toushiGetMagicProp(tbOldSkill[150][i][1]);
			
			if (tb150SkillExp.nShuliandu == nil) then
				tb150SkillExp.nShuliandu = {};
			end
			if (nMagicLvl > 0) then
				
				tb150SkillExp.nShuliandu[getn(tb150SkillExp.nShuliandu) + 1]	= {["nMagicLvl"] = nMagicLvl, ["nMagicExpPre"] = nMagicExpPre};
			end
		else
			
			if (HaveMagic(tbOldSkill[150][i]) >= 0) then
				tb150SkillExp.nJinengdian = 1;
			end
		end
	end
	
	sort(tb150SkillExp.nShuliandu, toushiSortSkillsExp);									-- 对熟练度等级经验做排序，给主攻路线加最高熟练度
	for i=1,getn(tb150SkillExp.nShuliandu) do
		print(tb150SkillExp.nShuliandu[i].nMagicLvl, tb150SkillExp.nShuliandu[i].nMagicExpPre)
	end
	
	for nSkillLvl, tbLvlSkill in tbOldSkill do							-- 删除旧门派技能
		for i = 1, getn(tbLvlSkill) do
			if (type(tbLvlSkill[i]) == "table") then
				DelMagic(tbLvlSkill[i][1]);
			else
				DelMagic(tbLvlSkill[i]);
			end
		end
	end
	
	--for nSkillLvl, tbLvlSkill in tbNewSkill do							-- 学习新门派技能
	for nSkillLvl = 10, 150, 10  do							-- 学习新门派技能
		local tbLvlSkill = tbNewSkill[nSkillLvl];
		if (tbLvlSkill) then
			if (nSkillLvl == 150) then
				toushiAdd150Skill(nMyFacNumb, nFactionNumb, tbOldSkill, tb150SkillExp, tbLvlSkill, nMagicIdx);	
			
			elseif (nSkillLvl == 120) then										-- 如果是120级技能,直接设置为旧120级技能等级和熟练度
				
				toushiAdd120Skill(tb120SkillExp, tbLvlSkill[1][1]);			
				
			elseif (nSkillLvl == 90) then									-- 如果是90级技能
				
				toushiAdd90Skill(nMyFacNumb, nFactionNumb, tbOldSkill, tb90SkillExp, tbLvlSkill, nMagicIdx);			-- 
				
			else															-- 如果是加点技能
				for i = 1, getn(tbLvlSkill) do 
					AddMagic(tbLvlSkill[i]);
				end
			end
		end
	end
	
	
	local nOldSeries	= GetSeries();
	local nNewSeries	= TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nSeries;
	
	toushiAddWuXingSkill(nOldSeries, nNewSeries);		-- 如果有五行技能，那么更换为新五行
	
	zhuansheng_clear_prop(0, 0, nNewSeries)			-- 调用转生 洗潜能点函数,以新五行洗点,各五行基础潜能点不一样
	
	SetSeries(nNewSeries);							-- 转换角色五行属性
	
	toushiResetMaxLife(nNewSeries, nLevel);			-- 角色对应五行等级 的基础血量
	toushiResetMaxMana(nNewSeries, nLevel);			-- 角色对应五行等级 的基础内力
	SetTask(TSK_TOUSHI_RESETBASE, 1);										-- 
	
	SetLastFactionNumber(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nFacNumb);					-- 角色门派ID
	
	SetTask(TB_DAIYITOUSHI_FACTS[nMyFacNumb + 1].nTaskId_Fact, 0);				-- 清角色原门派任务变量
	
	if (GetFaction() ~= "Mới nhập giang hồ ") then
		SetFaction(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].szFacName);			-- 角色门派名称
		
		SetCamp(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nCamp);					-- 对应门派阵营
		SetCurCamp(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nCamp);				-- 对应门派阵营
		
		SetTask(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nTaskId_Fact, TOUSHI_FACTION_HUISHI);	-- 门派任务变量,回师
	else
		SetTask(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nTaskId_Fact, TOUSHI_FACTION_CHUSHI);	-- 门派任务变量,出师
	end
	
	SetRank(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nRankId);					-- 角色头衔
	
	SetTask(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nTaskId_137, 
					TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].nValue_137);			-- 门派任务变量,出师
	
	SetTask(144, 0);	--免费洗点
	SetTask(TSK_TOUSHI_FLAG, 0);												-- 清带艺投师成功标记
	SetTask(TSK_TOUSHI_COUNT, GetTask(TSK_TOUSHI_COUNT) + 1);					-- 设置带艺投师成功次数
	
	if (GetByte(GetTask(TSK_ZHENPAILINGDAN_USECNT), 3) ~= 1) then
		SetItemBindState(AddItem(unpack(TB_TOUSHI_ZHENPAILINGDAN)), -2);			-- 赠送的物品为永久绑定
		SetItemBindState(AddItem(unpack(TB_TOUSHI_ZHENPAILINGYAO)), -2);
		SetTask(TSK_ZHENPAILINGDAN_USECNT, SetByte(GetTask(TSK_ZHENPAILINGDAN_USECNT), 3, 1))
		szLog = szLog..", thu được trấn phái linh đơn và trấn phái linh dược";
	end
	
	
	CreateTaskSay({"<dec><npc>Nếu như ngươi đã muốn gia nhập bổn phải, sau này phải chuyên tâm mà khổ luyện, sớm có ngày ngộ ra được tuyệt kỹ võ học. Đây là hai viên linh dược của bổn phái, có thể giúp ngươi nâng cao công lực, hãy nhận lấy mà sử dụng.",
					"Kết thúc đối thoại/OnCancel"});
	
	Msg2Faction(format(TB_DAIYITOUSHI_FACTS[nFactionNumb + 1].szMsg, GetName()));
	
	WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\tLevel:%d,OldFactionId:%d,NewFactionId:%d,MainMagic:%d,%s",
				"Đái nghệ đầu sư",
				GetLocalDate("%Y-%m-%d %X"),
				GetName(), GetAccount(),
				GetLevel(), nMyFacNumb, nFactionNumb,nMagicIdx,
				"Xử lý chuyển môn phái thành công"..szLog));
	KickOutSelf();
end


function toushiSetTask(nTaskId, isHigh, nValue)
	local nTaskValue	= GetTask(nTaskId);
	local nTaskValue_H	= floor(nTaskValue / 2^16);
	local nTaskValue_L	= mod(nTaskValue, 2^16);
	
	if (isHigh == 1) then
		nTaskValue_H	= nValue;
	else
		nTaskValue_L	= nValue;
	end
	
	nTaskValue			= nTaskValue_H * 2^16 + nTaskValue_L;
	
	SetTask(nTaskId, nTaskValue);
	
	return nTaskValue;
end


function toushiAddTask(nTaskId, isHigh, nAdd)
	local nTaskValue	= GetTask(nTaskId);
	local nTaskValue_H	= floor(nTaskValue / 2^16);
	local nTaskValue_L	= mod(nTaskValue, 2^16);
	local nValue		= 0;
	
	if (isHigh == 1) then
		nTaskValue_H	= nValue;
	else
		nTaskValue_L	= nValue;
	end
	
	nValue			= nValue + nAdd;
	
	toushiSetTask(nTaskId, isHigh, nValue)
	
	return nTaskValue;
end


function toushiGetTask(nTaskId, isHigh)
	local nTaskValue	= GetTask(nTaskId);
	local nTaskValue_H	= floor(nTaskValue / 2^16);
	local nTaskValue_L	= mod(nTaskValue, 2^16);
	
	if (isHigh == 1) then
		return nTaskValue_H;
	else
		return nTaskValue_L;
	end
end


function toushiGetMagicProp(nMagicId)
	local nMagicLvl		= HaveMagic(nMagicId);
	
	if (nMagicLvl == -1) then
		return 0, 0, 0;
	end
	
	if (nMagicLvl <= 0) then
		nMagicLvl = 1;
	end
	
	if (nMagicLvl > 20) then
		nMagicLvl = 20;
	end
	
	local nMagicExp		= GetSkillExp(nMagicId);
	local nMagicExpPre	= floor((nMagicExp * 10000) / TB_TOUSHI_SKILLEXP[nMagicId][nMagicLvl]);
	
	return nMagicLvl, nMagicExp, nMagicExpPre;
end


-- 将原职业各技能熟练度排序
function toushiSortSkillsExp(tb1, tb2)
	if (tb1.nMagicLvl ~= tb2.nMagicLvl) then
		return tb1.nMagicLvl > tb2.nMagicLvl;
	else
		return tb1.nMagicExpPre > tb2.nMagicExpPre;
	end

end


-- 添加150级技能处理
--  150级技能任务只分完成和未进行，so未进行不给，完成全给
function toushiAdd150Skill(nMyFacNumb, nFactionNumb, tbOldSkill, tbOldSkillExp, tbNewSkill, nMagicIdx)
	local nOldNumb		= nMyFacNumb + 1;
	local nNewNumb		= nFactionNumb + 1;
	local tbAddSkill	= {};
	local tbFactStepList = {
		[5] = 6,
		[2] = 7,
		[4] = 7,
		[3] = 5,
		[6] = 9,
		[7] = 9,
		[0] = 6,
		[8] = 5,
		[1] = 4,
		[9] = 5,
	}
	
	if (mod(floor(GetTask(TSK_LV150_SKILL) / 100), 100) >= TOUSHI_150SKILL_TASKSTATE) then
	-- 如果150级技能任务变量为完成的处理
		--改变150任务完成的任务变量，门派支线的修改
		SetTask(TSK_LV150_SKILL, TOUSHI_150SKILL_TASKSTATE*100+tbFactStepList[nFactionNumb])
		
		local nCount	= getn(tbOldSkillExp.nShuliandu);
		local nAddCnt	= 0;
		
		if (nCount > 0) then
			nAddCnt			= nAddCnt + 1;
			tbAddSkill[1]	= {tbNewSkill[nMagicIdx][1], tbOldSkillExp.nShuliandu[nAddCnt].nMagicLvl, tbOldSkillExp.nShuliandu[nAddCnt].nMagicExpPre};						-- 先将主攻路线技能加记录
		else
			tbAddSkill[1] = {tbNewSkill[nMagicIdx][1], 1, 0};
		end
		print(150,tbAddSkill[1][1], tbAddSkill[1][2], tbAddSkill[1][3])
		for k = 1, getn(tbNewSkill) do
			if (type(tbNewSkill[k]) == "table") then											-- 如果是熟练度技能
				if (tbNewSkill[k][1] ~= tbNewSkill[nMagicIdx][1]) then											-- 按顺序给与熟练度
																								-- 如果旧门派技能熟练度不够安排
					if (nCount > nAddCnt) then													-- 则给与技能为一级，熟练度为0
						nAddCnt = nAddCnt + 1;
						tbAddSkill[getn(tbAddSkill) + 1] = {tbNewSkill[k][1], tbOldSkillExp.nShuliandu[nAddCnt].nMagicLvl, tbOldSkillExp.nShuliandu[nAddCnt].nMagicExpPre};
						print(tbNewSkill[k][1], tbOldSkillExp.nShuliandu[nAddCnt].nMagicLvl, tbOldSkillExp.nShuliandu[nAddCnt].nMagicExpPre)
					else
						tbAddSkill[getn(tbAddSkill) + 1] = {tbNewSkill[k][1], 1, 0};
						print(tbNewSkill[k][1], 1, 0)
					end
				end
			else																				-- 如果是加点技能，则记录要加
				tbAddSkill[getn(tbAddSkill) + 1] = tbNewSkill[k];								-- 在给与的时候直接给0级
			end
		end
	else
		return
	end
	
	for k = 1, getn(tbAddSkill) do
		if (type(tbAddSkill[k]) == "table") then
			AddMagic(tbAddSkill[k][1], tbAddSkill[k][2]);
			AddSkillExp(tbAddSkill[k][1], tbAddSkill[k][3], 1, 1);
		else
			AddMagic(tbAddSkill[k]);
		end
	end
end

-- 添加120级技能处理。如果原来有120级技能则给与新门派120级技能
function toushiAdd120Skill(tbOldSkill, nNewSkill)
	if (tbOldSkill.nMagicLvl and tbOldSkill.nMagicLvl > 0) then
		SetTask(LV120_SKILL_ID, nNewSkill);
		AddMagic(nNewSkill, tbOldSkill.nMagicLvl);
		AddSkillExp(nNewSkill, tbOldSkill.nMagicExpPre, 1, 1);
	end
end

-- 添加90级技能处理
-- 	如果90级技能任务完成，则给与所有新门派90级技能
-- 	如果90级技能任务未完成，则按旧门派90级技能数量给与新门派技能
function toushiAdd90Skill(nMyFacNumb, nFactionNumb, tbOldSkill, tbOldSkillExp, tbNewSkill, nMagicIdx)
	local nOldNumb		= nMyFacNumb + 1;
	local nNewNumb		= nFactionNumb + 1;
	local tbAddSkill	= {};
	
	
	if (GetTask(TB_DAIYITOUSHI_FACTS[nOldNumb].nTaskId_90Skill) == TOUSHI_90SKILL_TASK) then
	-- 如果90级技能任务变量为完成的处理
		SetTask(TB_DAIYITOUSHI_FACTS[nNewNumb].nTaskId_90Skill, TOUSHI_90SKILL_TASK);	-- 新门派技能任务设置为完成
		
		local nCount	= getn(tbOldSkillExp.nShuliandu);
		local nAddCnt	= 0;
		
		if (nCount > 0) then
			nAddCnt			= nAddCnt + 1;
			tbAddSkill[1]	= {tbNewSkill[nMagicIdx][1], tbOldSkillExp.nShuliandu[nAddCnt].nMagicLvl, tbOldSkillExp.nShuliandu[nAddCnt].nMagicExpPre};						-- 先将主攻路线技能加记录
		else
			tbAddSkill[1] = {tbNewSkill[90][nMagicIdx], 1, 0};
		end
		
		for k = 1, getn(tbNewSkill) do
			if (type(tbNewSkill[k]) == "table") then											-- 如果是熟练度技能
				if (tbNewSkill[k][1] ~= tbNewSkill[nMagicIdx][1]) then											-- 按顺序给与熟练度
																								-- 如果旧门派技能熟练度不够安排
					if (nCount > nAddCnt) then													-- 则给与技能为一级，熟练度为0
						nAddCnt = nAddCnt + 1;
						tbAddSkill[getn(tbAddSkill) + 1] = {tbNewSkill[k][1], tbOldSkillExp.nShuliandu[nAddCnt].nMagicLvl, tbOldSkillExp.nShuliandu[nAddCnt].nMagicExpPre};
					else
						tbAddSkill[getn(tbAddSkill) + 1] = {tbNewSkill[k][1], 1, 0};
					end
				end
			else																				-- 如果是加点技能，则记录要加
				tbAddSkill[getn(tbAddSkill) + 1] = tbNewSkill[k];								-- 在给与的时候直接给0级
			end
		end
	else
		local tbOtherMagic	= {tbShuliandu = {}, tbJinengdian = {}};
		local nCount		= getn(tbOldSkillExp.nShuliandu);
		local nAddCnt		= 0;
		local nAddJinengCnt	= 0;
		
		if (nCount > 0) then
			nAddCnt = nAddCnt + 1;
			tbAddSkill[1]	= {tbNewSkill[nMagicIdx][1], tbOldSkillExp.nShuliandu[1].nMagicLvl, tbOldSkillExp.nShuliandu[1].nMagicExpPre};					-- 先将主攻路线技能加记录
		else
			tbOtherMagic.tbShuliandu[getn(tbOtherMagic.tbShuliandu) + 1]	= {tbNewSkill[nMagicIdx][1], 1, 0};
		end
		
		for k = 1, getn(tbNewSkill) do
			if (type(tbNewSkill[k]) == "table") then
				if (tbNewSkill[k][1] ~= tbNewSkill[nMagicIdx][1]) then
					if (nCount > nAddCnt) then
						nAddCnt = nAddCnt + 1;
						tbAddSkill[getn(tbAddSkill) + 1] = {tbNewSkill[k][1], tbOldSkillExp.nShuliandu[nAddCnt].nMagicLvl, tbOldSkillExp.nShuliandu[nAddCnt].nMagicExpPre};
						
					else
						
						tbOtherMagic.tbShuliandu[getn(tbOtherMagic.tbShuliandu) + 1]	= {tbNewSkill[k][1], 1, 0};
					end
				end
				
			else
				
				if (tbOldSkillExp.nJinengdian) then
					tbAddSkill[getn(tbAddSkill) + 1]	= tbNewSkill[k];
					nAddJinengCnt						= nAddJinengCnt + 1;
					
				else
					
					tbOtherMagic.tbJinengdian[getn(tbOtherMagic.tbJinengdian) + 1]	= tbNewSkill[k];
				end
			end
		end
		
		if (getn(tbOtherMagic.tbJinengdian) > 0) then
			for j = 1, getn(tbOtherMagic.tbJinengdian) do
				
				if (nCount - nAddCnt <= 0) then
					break
				end

				nAddCnt								= nAddCnt + 1;
				tbAddSkill[getn(tbAddSkill) + 1]	= tbOtherMagic.tbJinengdian[j];
				
			end
		end
		
		if (getn(tbOtherMagic.tbShuliandu) > 0) then
			for j = 1, getn(tbOtherMagic.tbShuliandu) do
				if (not tbOldSkillExp.nJinengdian or tbOldSkillExp.nJinengdian - nAddJinengCnt <= 0) then
					break
				end
				nAddJinengCnt						= nAddJinengCnt + 1;
				tbAddSkill[getn(tbAddSkill) + 1]	= tbOtherMagic.tbShuliandu[j];
				
			end
		end
		
	end
	
	SetTask(TB_DAIYITOUSHI_FACTS[nOldNumb].nTaskId_90Skill, 0);	-- 取消原职业90级技能任务
	
	for k = 1, getn(tbAddSkill) do
		if (type(tbAddSkill[k]) == "table") then
			AddMagic(tbAddSkill[k][1], tbAddSkill[k][2]);
			AddSkillExp(tbAddSkill[k][1], tbAddSkill[k][3], 1, 1);
			
		else
			
			AddMagic(tbAddSkill[k]);
		end
	end
end

-- 如果角色五行更换，那么五行技能也更换
function toushiAddWuXingSkill(nOldSeries, nNewSeries)
	if (nOldSeries ~= nNewSeries) then
		local nMagicLvl1	= HaveMagic(TB_WUXING_SKILL_ID[nOldSeries + 1].nMagicId1);
		local nMagicLvl2	= HaveMagic(TB_WUXING_SKILL_ID[nOldSeries + 1].nMagicId2);
		if (nMagicLvl1 ~= -1) then
			DelMagic(TB_WUXING_SKILL_ID[nOldSeries + 1].nMagicId1);
			AddMagic(TB_WUXING_SKILL_ID[nNewSeries + 1].nMagicId1);
		elseif (nMagicLvl2 >= 1) then
			local nMagicExp2	= GetSkillExp(TB_WUXING_SKILL_ID[nOldSeries + 1].nMagicId2);
			DelMagic(TB_WUXING_SKILL_ID[nOldSeries + 1].nMagicId2);
			AddMagic(TB_WUXING_SKILL_ID[nNewSeries + 1].nMagicId2, nMagicLvl2);
			AddSkillExp(TB_WUXING_SKILL_ID[nNewSeries + 1].nMagicId2, nMagicExp2, 1);
		end
	end
end
