Include("\\script\\global\\login_head.lua")
-- 120级技能任务头文件

LV120_SKILL_STATE = 2450	-- 存放当前任务状态的全局任务变量，初始值为1，为0表示任务已经完成
LV120_SKILL_ID = 2463		-- 纪录玩家120级技能ID
LOCK_MAP_SEQUENCE =		-- 存放解锁图顺序的全局任务变量
{
	{2451, 2452, 2453, 2454, 2455, 2456},	-- 第一重锁解锁图顺序
	{2457, 2458, 2459, 2460, 2461, 2462},	-- 第二重锁解锁图顺序
}

DGJ_WULINMIJI	= {6, 1, 1120}	-- 不太寻常的武林秘籍
COFFIN_MAP		= {6, 1, 1119}	-- 汴京东部事发点地图
COFFIN			= {6, 1, 1121}	-- 神秘棺木
LOCK_MAP1		= {6, 1, 1122}	-- 棺木解锁图 第一重锁
LOCK_MAP2		= {6, 1, 1123}	-- 棺木解锁图 第二重锁
CADAVER			= {6, 1, 1124}	-- 奇异死尸
LV120SKILLBOOK	= {6, 1, 1125}	-- 120级技能诀要

COFFIN_POSITION = {37, 1832, 3439, 6, 6}	-- 棺材所在位置{地图, X坐标, Y坐标, X误差, Y误差}

LV120SKILL_NEW_NPC =	-- 新建NPC列表
{	-- 格式 {NpcId, MapId, X, Y, Name, Script},
	{1203, 57, 1583, 3203, " ", "\\script\\task\\lv120skill\\npc\\衡山大厅_独孤剑的武林秘籍.lua"},
}

ORG_WULIMIJI	= {6, 1, 26}		-- 普通的武林秘籍
BANRUOXINJING	= {6, 1, 12}		-- 般若心经
XISUIJING		= {6, 1, 22}		-- 洗髓经
XINGHONGBAOSHI	= {4, 353, 1}		-- 猩红宝石
CRYSTAL =
{
	{4, 238, 1},		-- 蓝水晶
	{4, 239, 1},		-- 紫水晶
	{4, 240, 1},		-- 绿水晶
}
BLUE_C = 1
PURPLE_C = 2
GREEN_C = 3

LOCK_MAP1_KEY =			-- 第一重锁答案
{
	{1,  CRYSTAL[GREEN_C]},
	{3,  CRYSTAL[PURPLE_C]},
	{11, CRYSTAL[BLUE_C]},
	{14, CRYSTAL[BLUE_C]},
	{22, CRYSTAL[PURPLE_C]},
	{24, CRYSTAL[GREEN_C]},
}

LOCK_MAP2_KEY =			-- 第二重锁答案
{
	{2,  CRYSTAL[GREEN_C]},
	{6,  CRYSTAL[PURPLE_C]},
	{10, CRYSTAL[BLUE_C]},
	{15, CRYSTAL[BLUE_C]},
	{19, CRYSTAL[GREEN_C]},
	{23, CRYSTAL[PURPLE_C]},
}

FACTION_TEXT = 			-- 门派相关文本定义
{
	[0] = {"<link=image[0,14]:\\spr\\npcres\\enemy\\enemy037\\enemy037_pst.spr>", "Huyền nhân phương trượng", "Phương trượng"},	-- 少林
	[1] = {"<link=image[0,11]:\\spr\\npcres\\enemy\\enemy084\\enemy084_pst.spr>", "Dương Anh", "Bang chủ "},		-- 天王
	[2] = {"<link=image[0,13]:\\spr\\npcres\\enemy\\enemy077\\enemy077_pst.spr>", "Đường Cừu", "Chưởng môn"},		-- 唐门
	[3] = {"<link=image[0,12]:\\spr\\npcres\\enemy\\enemy091\\enemy091_pst.spr>", "Hắc Diện Lang Quân", "Giáo chủ"},	-- 五毒
	[4] = {"<link=image[0,11]:\\spr\\npcres\\enemy\\enemy055\\enemy055_pst.spr>", "Thanh Hiểu Sư Thái ", "Chưởng môn"},	-- 峨嵋
	[5] = {"<link=image[0,9]:\\spr\\npcres\\enemy\\enemy098\\enemy098_pst.spr>", "Doãn Hàm Yên", "Chưởng môn"},		-- 翠烟
	[6] = {"<link=image[0,19]:\\spr\\npcres\\enemy\\enemy071\\enemy071_pst.spr>", "Hà Nhân Ngã ", "Bang chủ "},	-- 丐帮
	[7] = {"<link=image[0,9]:\\spr\\npcres\\enemy\\enemy103\\enemy103_pst.spr>", "Hoàn Nhan Hoành Liệt", "Giáo chủ"},	-- 天忍
	[8] = {"<link=image[0,13]:\\spr\\npcres\\enemy\\enemy046\\enemy046_pst.spr>", "Đạo Nhất Chân Nhân", "Chưởng môn"},	-- 武当
	[9] = {"<link=image[0,22]:\\spr\\npcres\\enemy\\enemy065\\enemy065_pst.spr>", "Tuyền Cơ Tử ", "Chưởng môn"},	-- 昆仑
}

FACTION_BOOK =			-- 门派技能书
{
	[0] = {{6, 1, 56}, {6, 1, 57}, {6, 1, 58}},				-- 少林
	[1] = {{6, 1, 37}, {6, 1, 38}, {6, 1, 39}},				-- 天王
	[2] = {{6, 1, 27}, {6, 1, 28}, {6, 1, 45}, {6, 1, 46}},	-- 唐门
	[3] = {{6, 1, 47}, {6, 1, 48}, {6, 1, 49}},				-- 五毒
	[4] = {{6, 1, 42}, {6, 1, 43}, {6, 1, 59}},				-- 峨嵋
	[5] = {{6, 1, 40}, {6, 1, 41}},							-- 翠烟
	[6] = {{6, 1, 54}, {6, 1, 55}},							-- 丐帮
	[7] = {{6, 1, 35}, {6, 1, 36}, {6, 1, 53}},				-- 天忍
	[8] = {{6, 1, 33}, {6, 1, 34}},							-- 武当
	[9] = {{6, 1, 50}, {6, 1, 51}, {6, 1, 52}},				-- 昆仑
}

DIALOG_UI_TEXT =			-- 对话UI显示
{
	{"<link=image[0,10]:\\spr\\npcres\\enemy\\enemy111\\enemy111_pst.spr>", "Độc Cô Kiếm"},			-- 1 独孤剑
	{"<link=image[0,9]:\\spr\\npcres\\passerby\\passerby040\\passerby040s2.spr>", "Xa phu Biện Kinh"},	-- 2 汴京车夫
	{"<link=image[0,9]:\\spr\\npcres\\passerby\\passerby072\\passerby072s1.spr>", "Gi?Thần Toán"},	-- 3 贾神算
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\task_wulin.spr>", "Võ Lâm Mật Tịch"},						-- 4 不寻常的武林秘籍
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\bianjing_southeast.spr>", "Bản đồ nơi phát sinh sự việc xa phu Biện Kinh"},	-- 5 汴京东部事发点地图
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\task_coffin.spr>", "Quan tài thần bí"},					-- 6 神秘棺木
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\task_lockinfo.spr>", "Bản đồ giải tỏa quan tài"},				-- 7 棺木解锁图
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\task_corpse.spr>", "Cương Thi"},					-- 8 奇异死尸（运功前）
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\task_corpse1.spr>", "Cương Thi"},					-- 9 奇异死尸（运功后）
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\task_stunt.spr>", "Kỹ năng cấp 120"},				-- 10 120级技能决要
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ1-01.spr>", "Mảnh 1 bản đồ giải tỏa quan tài"},			-- 11-16 棺木解锁图一 碎片
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ1-02.spr>", "Mảnh 1 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ1-03.spr>", "Mảnh 1 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ1-04.spr>", "Mảnh 1 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ1-05.spr>", "Mảnh 1 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ1-06.spr>", "Mảnh 1 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ2-01.spr>", "Mảnh 2 bản đồ giải tỏa quan tài"},			-- 17-22 棺木解锁图二 碎片
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ2-02.spr>", "Mảnh 2 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ2-03.spr>", "Mảnh 2 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ2-04.spr>", "Mảnh 2 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ2-05.spr>", "Mảnh 2 bản đồ giải tỏa quan tài"},
	{"<link=image:\\spr\\Ui3\\120ẳảẳẳÄĩẩẻẻủ\\ằỳạỉậứ2-06.spr>", "Mảnh 2 bản đồ giải tỏa quan tài"},
}

LV120SKILL_LIST =			-- 120级技能列表
{
	[0] = {709, 1, 0, 120, "Kỹ năng cấp 120", "Đại Thừa Như Lai Chú"},	-- 少林
	[1] = {708, 1, 1, 120, "Kỹ năng cấp 120",	"Đảo Hư Thiên"},		-- 天王
	[2] = {710, 1, 2, 120, "Kỹ năng cấp 120",	"Mê ảnh Tung"},		-- 唐门
	[3] = {711, 1, 3, 120, "Kỹ năng cấp 120",	"Hấp Tinh Yểm"},		-- 五毒
	[4] = {712, 1, 4, 120, "Kỹ năng cấp 120",	"Bế Nguyệt Phất Trần"},	-- 峨嵋
	[5] = {713, 1, 5, 120, "Kỹ năng cấp 120",	"Ngự Tuyết ẩn"},		-- 翠烟
	[6] = {714, 1, 6, 120, "Kỹ năng cấp 120",	"Hỗn Thiên Khí Công"},	-- 丐帮
	[7] = {715, 1, 7, 120, "Kỹ năng cấp 120",	"Ma Âm Phệ Phách"},	-- 天忍
	[8] = {716, 1, 8, 120, "Kỹ năng cấp 120",	"Xuất ứ Bất Nhiễm"},	-- 武当
	[9] = {717, 1, 9, 120, "Kỹ năng cấp 120",	"Lưỡng Nghi Chân Khí"},	-- 昆仑
}

g_DescTable = {}		-- 全局临时对话字符串数组

function init_lv120skill()					-- 初始化任务
	if (GetTask(LV120_SKILL_STATE) == 0) then
		SetTask(LV120_SKILL_STATE, 1)
	end
	SyncTaskValue(LV120_SKILL_STATE)
	SyncTaskValue(LV120_SKILL_ID);
	lv120skill_debug()	-- 自动处理异常
end

function describe_talk(tDialog, szCall)		-- 对话函数
	local i = 0
	if (getn(tDialog) == 0) then return end
	repeat
		i = i + 1
	until (g_DescTable[i] == nil)
	g_DescTable[i] = tDialog
	if (szCall == nil) then szCall = "" end
	describe_basic(1, i, szCall)	
end

function describe_basic(nSeq, idxTable, szCallback)		-- 对话递归函数（内部）
	local tDialog = g_DescTable[idxTable]
	if (nSeq == getn(tDialog)) then
		if (szCallback == "") then
			Describe(tDialog[nSeq], 1, "Kết thúc đối thoại/quit")
		else
			Describe(tDialog[nSeq], 1, "Tiếp tục đối thoại /"..szCallback)
		end
		g_DescTable[idxTable] = nil
		return
	end
	Describe(tDialog[nSeq], 1, "Tiếp tục đối thoại /#describe_basic("..(nSeq + 1)..", "..idxTable..", [["..szCallback.."]])")
end

function npc_string(nNpc, szDisplay, bFaction)			-- 获得NPC对玩家说话的字符串
	local tab = DIALOG_UI_TEXT[nNpc]
	if (bFaction ~= nil) then
		tab = FACTION_TEXT[nNpc]
	end
	return tab[1]..tab[2].."<link>:"..szDisplay
end

function speak_string(nNpc, szDisplay, bFaction)		-- 获得玩家对NPC所说话的字符串
	local tab = DIALOG_UI_TEXT[nNpc]
	if (bFaction ~= nil) then
		tab = FACTION_TEXT[nNpc]
	end
	return tab[1]..GetName().."<link>:"..szDisplay
end

function self_string(nNpc, szDisplay, bFaction)			-- 获得玩家自白字符串
	if (nNpc == 0) then		-- 0表示无图示
		return "<color=orange>"..szDisplay.."<color>"
	end
	local tab = DIALOG_UI_TEXT[nNpc]
	if (bFaction ~= nil) then
		tab = FACTION_TEXT[nNpc]
	end
	return tab[1].."<link><color=orange>"..szDisplay.."<color>"
end

function add_lv120skillnpc()			-- 添加任务NPC
	for i = 1, getn(LV120SKILL_NEW_NPC) do
		local Tab = LV120SKILL_NEW_NPC[i]
		local idxMap = SubWorldID2Idx(Tab[2]);
		if (idxMap >= 0) then
			local idxNpc = AddNpc(Tab[1], 1, idxMap, Tab[3] * 32, Tab[4] * 32, 1, Tab[5])
			SetNpcScript(idxNpc, Tab[6])
		end
	end
end

function generate_sequence(tab)			-- 生成随机序列

	local nCount = getn(tab)
	local temp, nSeq, bAct = {}, 0, 0

	for i = 1, nCount do
		tinsert(temp, i)
		if (GetTask(tab[i]) < 1) or (GetTask(tab[i]) > getn(tab)) then bAct = 1 end	-- 如果有不合法编码则全部重建
	end

	if (bAct == 1) then
		for i = 1, nCount do
			nSeq = random(1, getn(temp))
			SetTask(tab[i], temp[nSeq])
			SyncTaskValue(tab[i])
			tremove(temp, nSeq)
		end
	end

end

function add_item(tab)							-- 添加道具
	return AddItem(tab[1], tab[2], tab[3], 1, 0, 0)
end

function display_clip(nLockMap, nSeq, szCall)	-- 显示一张碎片
	local nIndex = 10 + 6 * (nLockMap - 1) + GetTask(LOCK_MAP_SEQUENCE[nLockMap][nSeq])
	Describe(DIALOG_UI_TEXT[nIndex][1]..DIALOG_UI_TEXT[nIndex][2].."<link>", 2, "Trở lại/"..szCall, "Đóng/quit")
end

function lv120skill_report()					-- 向掌门报告情况
	local tDialog
	local nFaction = GetLastFactionNumber()
	local szCall = FACTION_TEXT[nFaction][3]
	if (nFaction == 0) or (nFaction == 8) or (nFaction == 6) or (nFaction == 4) then	-- 正派
		tDialog =
		{
			npc_string(nFaction, "ái chà, thì ra ngươi cũng đã biết được căn cơ câu chuyện rồi! Gần đây giang hồ đột nhiên biến đổi, trong Tống quốc từ đầu đến cuối đều bao trùm một đám mây u ám, ta cũng đã nghi sớm điều này, nhưng vì thân là"..szCall.."  không tiện tổ chức điều tra việc này. Sau đó một số vị ẩn sỹ giang hồ của bổn môn lần lượt tái xuất giang hồ, ngấm ngầm điều tra sự việc này. Bọn họ phát hiện manh mối càng ngày càng lộ rõ hơn, các manh mối này đều ngấm ngầm ám chỉ chủ mưu là: Thiên Nhẫn Giáo!", 1),
			speak_string(nFaction, "Xem ra chân tướng đã lộ rõ hoàn toàn, đích thị đây là Thiên Nhẫn chủ mưu! Chỉ có điều các loại động vật phát điên và các vết đánh trên xác chết chưa xuất hiện trên giang hồ lần nào, ngoài ra xuất hiện rất nhiều con dơi dị thường, phải chăng đây là loại tà thuật mới của Thiên Nhẫn?", 1),
			npc_string(nFaction, "Để bảo vệ Đại Tống và bảo vệ chính nghĩa ta đã chuẩn bị đối sách cho việc này. Ta và một số cao thủ bế quan sáng chế ra một chiêu thức tuyệt học thượng thừa. Ngươi thân thế 1 mình mà tìm ra được một đầu mối rất quan trọng, thật đáng khen thưởng. Nay ta quyết định truyền ngươi món võ công thượng thừa này, hi vọng sau này ngươi lấy nhiệm vụ của thiên hạ sẽ là nhiệm vụ của mình.", 1),
			speak_string(nFaction, "Đa tạ "..szCall.."Tuân theo"..szCall.."giáo huấn.", 1),
			npc_string(nFaction, "Do thời gian gấp gáp, nên công lực của món võ công này chỉ truyền cho ngươi một phần, sau này dựa vào cần cù siêng năng của ngươi mà phát triển món võ công này lên.  Chiêu võ công này chỉ truyền cho ngươi, những đệ tử và các môn phái khác vẫn còn chưa được biết đâu. Để tránh tai vách mạch dừng,  ta đã viết tất cả những khẩu quyết cần thiết rồi, ngươi tự nghiên cứu nhé. Dưa vào tố chất hiện tại của ngươi sẽ rất dễ dàng lĩnh ngộ. à đúng rồi,   ngươi đi chuẩn bị <color=white> tất cả kỹ năng của bổn môn thành 1 quyển<color>.", 1),
			speak_string(nFaction, "Nghe"..szCall.." dặn dò, đệ tử liền tức tốc đến đây phục mệnh.", 1),
		}
	elseif (nFaction == 2) or (nFaction == 1) or (nFaction == 5) then					-- 中立
		tDialog =
		{
			npc_string(nFaction, "ái chà, thì ra ngươi cũng đã biết được căn cơ câu chuyện rồi! Gần đây giang hồ đột nhiên biến đổi một cách bất thường, sự sinh tồn của bổn môn bao trùm một đám mây u ám, vấn đề này ta cũng đã liệu trước, nhưng vì thân là"..szCall.."  không tiện tổ chức điều tra việc này. Sau đó một số vị ẩn sỹ giang hồ của bổn môn lần lượt tái xuất giang hồ, ngấm ngầm điều tra sự việc này. Bọn họ phát hiện manh mối càng ngày càng lộ rõ hơn, các manh mối này đều ngấm ngầm ám chỉ chủ mưu là: Thiên Nhẫn Giáo!", 1),
			speak_string(nFaction, "Xem ra chân tướng đã lộ rõ hoàn toàn, đích thị đây là Thiên Nhẫn chủ mưu! Chỉ có điều các loại động vật phát điên và các vết đánh trên xác chết chưa xuất hiện trên giang hồ lần nào, ngoài ra xuất hiện rất nhiều con dơi dị thường, phải chăng đây là loại tà thuật mới của Thiên Nhẫn?", 1),
			npc_string(nFaction, "Để tránh Thiên Nhẫn gây bất lợi cho ta, ta đã tiến hành tích cực âm thầm điều tra. Ta và một số cao thủ bế quan sáng chế ra một chiêu thức tuyệt học thượng thừa. Ngươi thân thế 1 mình mà tìm ra được một đầu mối rất quan trọng, thật đáng khen thưởng. Nay ta quyết định truyền ngươi món võ công thượng thừa này, hi vọng sau này ngươi giúp bổn môn vinh danh thiên hạ.", 1),
			speak_string(nFaction, "Đa tạ "..szCall.."Tuân theo"..szCall.."giáo huấn.", 1),
			npc_string(nFaction, "Do thời gian gấp gáp, nên công lực của món võ công này chỉ truyền cho ngươi một phần, sau này dựa vào cần cù siêng năng của ngươi mà phát triển món võ công này lên.  Chiêu võ công này chỉ truyền cho ngươi, những đệ tử và các môn phái khác vẫn còn chưa được biết đâu. Để tránh tai vách mạch dừng,  ta đã viết tất cả những khẩu quyết cần thiết rồi, ngươi tự nghiên cứu nhé. Dưa vào tố chất hiện tại của ngươi sẽ rất dễ dàng lĩnh ngộ. à đúng rồi,   ngươi đi chuẩn bị <color=white> tất cả kỹ năng của bổn môn thành 1 quyển<color>.", 1),
			speak_string(nFaction, "Nghe"..szCall.." dặn dò, đệ tử liền tức tốc đến đây phục mệnh.", 1),
		}
	elseif (nFaction == 3) or (nFaction == 9) then										-- 邪派
		tDialog =
		{
			npc_string(nFaction, "ái chà, thì ra ngươi cũng đã biết được căn cơ câu chuyện rồi! Gần đây giang hồ đột nhiên biến đổi một cách bất thường, cơ hội để bổn môn vang danh lúc thời loạn này,  nhưng vì thân là"..szCall.."  không tiện tổ chức điều tra việc này. Sau đó một số vị ẩn sỹ giang hồ của bổn môn lần lượt tái xuất giang hồ, ngấm ngầm điều tra sự việc này. Bọn họ phát hiện manh mối càng ngày càng lộ rõ hơn, các manh mối này đều ngấm ngầm ám chỉ chủ mưu là: Thiên Nhẫn Giáo!", 1),
			speak_string(nFaction, "Xem ra chân tướng đã lộ rõ hoàn toàn, đích thị đây là Thiên Nhẫn chủ mưu! Chỉ có điều các loại động vật phát điên và các vết đánh trên xác chết chưa xuất hiện trên giang hồ lần nào, ngoài ra xuất hiện rất nhiều con dơi dị thường, phải chăng đây là loại tà thuật mới của Thiên Nhẫn?", 1),
			npc_string(nFaction, "Bổn môn lẽ nào lại là người đến sau? Vì vây ta đã ngấm ngầm điều tra, đồng thời có dự định : không để cho Thiên Nhẫn gây bất lợi với ta, lợi dụng thời thế hỗn loạn nổi danh thiên hạ, và làm anh hùng thời loạn, ha ha ha. Ta và một số cao thủ bế quan sáng chế ra một chiêu thức tuyệt học thượng thừa. Ngươi đơn thương độc mã mà điều tra được ngọn nghành như vậy, rất đáng khen"..szCall.."Năm đó rất nhiều anh hùng gan dạ mới có thể đảm đương, nhưng ngươi chỉ một thân một mình điều tra được manh mối quan trọng như vạy, thật đáng khen thưởng. Ta quyết định truyền món võ công tuyệt học lại cho ngươi, sau này giúp ta vang danh thiên hạ nhé.", 1),
			speak_string(nFaction, "Đa tạ "..szCall.."Tuân theo"..szCall.."giáo huấn.", 1),
			npc_string(nFaction, "Do thời gian gấp gáp, nên công lực của món võ công này chỉ truyền cho ngươi một phần, sau này dựa vào cần cù siêng năng của ngươi mà phát triển món võ công này lên.  Chiêu võ công này chỉ truyền cho ngươi, những đệ tử và các môn phái khác vẫn còn chưa được biết đâu. Để tránh tai vách mạch dừng,  ta đã viết tất cả những khẩu quyết cần thiết rồi, ngươi tự nghiên cứu nhé. Dưa vào tố chất hiện tại của ngươi sẽ rất dễ dàng lĩnh ngộ. à đúng rồi,   ngươi đi chuẩn bị <color=white> tất cả kỹ năng của bổn môn thành 1 quyển<color>.", 1),
			speak_string(nFaction, "Nghe"..szCall.." dặn dò, đệ tử liền tức tốc đến đây phục mệnh.", 1),
		}
	elseif (nFaction == 7) then															-- 天忍
		tDialog =
		{
			npc_string(nFaction, "Thật không hổ danh đệ tử của Thiên Nhẫn Giáo, không có cái gì qua được mắt ngươi! Thời gian gần đây giang hồ bỗng nhiên đại loạn, thật không nghĩ tới  đây là những hành vi này của Thiên Nhẫn Giáo ta gây ra, ha ha. Ngươi đã đoán được thì ta cũng không giấu ngươi làm gì.  Gần đây Thiên Nhẫn Giáo đã lôi kéo không ít võ lâm cao thủ đã ẩn danh, luyện thành 1 thuật âm tà cực mạnh.  Những động vật phát cuồng và những thi thể dị thường nằm trong q uan tài là thành quả của ta, và cũng tỏ rõ đại Kim quốc của chúng ta sẽ tiến hành một cuộc chinh phạt.", 1),
			speak_string(nFaction, "Giáo chủ anh minh, ta sẽ vì đại nghiệp của kim quốc tận tâm tận lực thống nhất thiên hạ.", 1),
			npc_string(nFaction, "Lần hoạt động này vô cùng kín đáo, tin tức này cũng không lan truyền trong môn phái, có người vừa mới hé lộ thông tin liền tức thì chết luôn. Những xác chết đó là những gián điệp phái từ Tống quốc, vừa vặn để ta dùng làm vật thí nghiệm. Ta làm cẩn thận như vậy nhưng cũng không chỉ ngươi vạch trần sự việc, may mà ngươi là người của bổn môn. Nhưng mà ngươi hữu dũng hữu mưu gan dạ hơn người có thể giao được nhiệm vụ lớn, ha ha. Nay ta truyền cho ngươi món tuyệt học này, và đừng nên phụ sự tín nhiệm của Kim Quốc!", 1),
			speak_string(nFaction, "Đa tạ "..szCall.."Tuân theo"..szCall.."giáo huấn.", 1),
			npc_string(nFaction, "Do thời gian gấp gáp, nên công lực của món võ công này chỉ truyền cho ngươi một phần, sau này dựa vào cần cù siêng năng của ngươi mà phát triển món võ công này lên.  Chiêu võ công này chỉ truyền cho ngươi, những đệ tử và các môn phái khác vẫn còn chưa được biết đâu. Để tránh tai vách mạch dừng,  ta đã viết tất cả những khẩu quyết cần thiết rồi, ngươi tự nghiên cứu nhé. Dưa vào tố chất hiện tại của ngươi sẽ rất dễ dàng lĩnh ngộ. à đúng rồi,   ngươi đi chuẩn bị <color=white> tất cả kỹ năng của bổn môn thành 1 quyển<color>.", 1),
			speak_string(nFaction, "Nghe"..szCall.." dặn dò, đệ tử liền tức tốc đến đây phục mệnh.", 1),
		}
	end
	describe_talk(tDialog)
	SetTask(LV120_SKILL_STATE, 18)
	SyncTaskValue(LV120_SKILL_STATE)
end

function lv120skill_submit()				-- 提交本派全部技能书UI
	GiveItemUI("Giao toàn bộ sách kỹ năng của bổn môn", "Bỏ tất cả sách kỹ năng của bổn môn vào thì thu được bí quyết kỹ năng cấp 120.", "submit_skillbook", "quit")
end

function submit_skillbook(nCount)			-- 提交本派全部技能书

	local nFaction = GetLastFactionNumber()
	local szCall = FACTION_TEXT[nFaction][3]
	local idxBook, g, d, p = 0, 0, 0, 0
	local book, temp = {}, {}

	if (nCount == 0) then
		lv120skill_submit()
		return
	end

	for i = 1, getn(FACTION_BOOK[nFaction]) do
		tinsert(temp, FACTION_BOOK[nFaction][i])
	end

	for i = 1, nCount do
		idxBook = GetGiveItemUnit(i)
		g, d, p = GetItemProp(idxBook)
		for j = 1, getn(temp) do
			if (g == temp[j][1]) and (d == temp[j][2]) and (p == temp[j][3]) then
				tremove(temp, j)
				tinsert(book, idxBook)
				break
			end
		end
	end

	if (getn(temp) == 0) then
		local tDialog =
		{
			npc_string(nFaction, "Thật không hổ danh nhân tài khó gặp, hành sự thật là lanh lẹ..  Ta đã đưa cho ngươi bí quyết rồi ngươi tự đi nghiên cứu 1 lúc là có thể lĩnh ngộ 1 trong số tuyệt chiêu.", 1),
			speak_string(nFaction, "Đa tạ "..szCall.."Cám ơn đã chỉ dạy, bây giờ ta đi tu luyện đây.", 1),
			self_string(10, "Sau một hồi quanh co, đại hiệp đã đạt được một tuyệt kỹ thượng thừa trong võ lâm"),
		}
		describe_talk(tDialog)
		for i = 1, getn(book) do
			if (RemoveItemByIndex(book[i]) ~= 1) then		-- 取走玩家身上的技能书
				WriteLog("Nhiệm vụ kỹ năng cấp 120 - Gửi cho bổn môn phái tất cả sách kỹ năng -- Xóa bỏ các sách kỹ năng dị thường.  Player ="..GetName().." Time = "..date("%y.%m.%d"))
				Msg2Player("Hệ thống phát sinh lỗi, xin mời liên hệ với nhà phát hành để giải quyết vấn đề này!")
				return
			end
		end
		idxBook = add_item(LV120SKILLBOOK)	-- 获得120级技能书
		Msg2Player("Ngươi thu được 1"..GetItemName(idxBook))
		SetTask(LV120_SKILL_STATE, 19)
		SyncTaskValue(LV120_SKILL_STATE)
	else
		Describe("Cần phải bỏ vào 1 cuốn có tất cả kỹ năng, để cho"..szCall.." để làm thành sách tuyệt kỹ thượng thừa cấp 120.", 2, "Làm lại/lv120skill_submit", "Đóng/quit")
	end

end

function calc_item(tab)
	return	CalcItemCount(-1, tab[1], tab[2], tab[3], -1)
end

-- 解决任务异常
function lv120skill_debug()
	local state = GetTask(LV120_SKILL_STATE)
	if (state <= 1) or (state >= 19) then return end
	if (state == 5) then debug_item(DGJ_WULINMIJI) return end
	if (state == 9) then debug_item(COFFIN_MAP) return end
	if (state >= 10) and (state <= 15) then debug_item(COFFIN) return end
	if (state == 16) then debug_item(CADAVER) return end
end

function debug_item(Item)
	if (calc_item(Item) < 1) then
		if (CalcFreeItemCellCount() < 1) then
			Msg2Player("Trong nhiệm vụ kỹ năng cấp 120 xuất hiện lỗi, xin mời dọn dẹp lại hành trang, xuất hiện một ô trống đồng thời xin mời đăng nhập trở lại để hệ thống trả lại đồ đã mất cho đại hiệp.")
			return
		end
		local idxItem = add_item(Item)
		Msg2Player("Đại hiệp đã thu được đồ vừa mời bị mất"..GetItemName(idxItem)..", bây giờ có thể tiếp tục nhiệm vụ kỹ năng 120.")
	end
end

function quit()
end


-- 120级技能书兑换
function lvl120skill_learn()
	Describe("Có điều gì nan giải không?",4,
		"Ta muốn đổi sách kỹ năng cấp 120/lvl120skill_getbook",
		"Làm sao để học được kỹ năng cấp 120/lvl120skill_learninfo",
		"Cách luyện kỹ năng cấp 120/lvl120skill_skillinfo",
		"Để ta suy nghĩ kỹ lại xem/no");
end;

function lvl120skill_skillinfo()
	local szInfo = format("%s%s%s%s%s%s%s%s%s%s",
			"<enter><color=green>1. Đánh quái nhận được <color>",
			"<enter>Quái tại các khu vực luyện cấp: đánh quái thường, boss xanh, boss Hoàng Kim;",
			"<enter>Quái trong hoạt động: đánh quái trong các hoạt động 'Vượt ải thứ nhất', 'Boss sát thủ';",
			"<enter>Quái trong nhiệm vụ: đánh quái trong các nhiệm vụ Hoàng Kim;",
			"<enter>Chiến trường Tống Kim: sử dụng điểm tích lũy để đổi điểm kinh nghiệm, tuy nhiên không thể vượt qua giới hạn qui định mỗi ngày.", 
			"<enter><color=green>2. Chức năng ủy thác<color>",
			"<enter>Sử dụng Bạch Câu Hoàn kỹ năng, Đại Bạch Câu Hoàn kỹ năng, Đại Bạch Câu Hoàn kỹ năng đặc biệt.",
			"<enter>Bạch Câu Hoàn kỹ năng: sau khi sử dụng sẽ nâng cao độ rèn luyện kỹ năng 120, mỗi 5 phút thì độ rèn luyện sẽ tăng một lần;",
			"<enter>Đại Bạch Câu Hoàn kỹ năng: hiệu quả gấp rưỡi Bạch Câu Hoàn kỹ năng thường, mỗi 5 phút thì độ rèn luyện sẽ tăng một lần;",
			"<enter>Đại Bạch Câu hoàn kỹ năng đặc biệt: hiệu quả gấp đôi Bạch Câu Hoàn kỹ năng thường, mỗi 5 phút thì độ rèn luyện sẽ tăng một lần;"
			);
	Describe(szInfo,
		2,
		"Trở về/lvl120skill_learn",
		"Kết thúc đối thoại/no")
end;

function lvl120skill_learninfo()
	Describe("Những cao thủ đạt cấp 120 có thể đến môn phái của mình để đổi sách kỹ năng cấp 120. Sau khi sử dụng sách sẽ học được kỹ năng cấp 120, mỗi nhân vật chỉ có thể đổi một lần. <enter>Để đổi lấy sách cần phải thu thập đủ: 1 quyển Bàn Nhược Tâm Kinh, 1 bộ sách kỹ năng 90 của môn phái mình, 1 viên Tinh Hồng Bảo Thạch và 1 viên Thủy Tinh.", 
		2,
		"Trở về/lvl120skill_learn",
		"Kết thúc đối thoại/no")
end;

function lvl120skill_getbook()
	-- 原任务进行到19结束，保持原值，兑换技能书成功，直接设为19
	local nstate = GetTask(LV120_SKILL_STATE);
	local nlevel = GetLevel();
	local nfact = GetLastFactionNumber();
	if (nstate == 19) then
		Describe("Thật đáng tiếc, ngươi đã đổi sách kỹ năng 120 rồi.",1 , "Kết thúc đối thoại/no");
	elseif (nlevel < 120) then
		Describe("Đẳng cấp chưa đủ 120, không đủ điều kiện đổi sách.",1 , "Kết thúc đối thoại/no");
	elseif (nfact < 0 or nfact > 9) then
		Describe("Ngươi chưa gia nhập môn phái, không đủ điều kiện đổi sách.",1 , "Kết thúc đối thoại/no");
	else
		if (lvl120skill_delallitem() == 1) then
			SetTask(LV120_SKILL_STATE, 19);
			add_item(LV120SKILLBOOK);
			Msg2Player("Đổi sách kỹ năng cấp 120 thành công!")
			WriteLog(format("[LvL120Skill]\t%s\tName:%s\tAccount:%s\tget a lvl120skillbook",
				GetLocalDate("%Y-%m-%d %X"),GetName(), GetAccount()))
		else
			Describe("Thật đáng tiếc, vật phẩm mang đến không đúng yêu cầu, hãy kiểm tra lại!", 1,"Kết thúc đối thoại/no");
			Msg2Player("Vật phẩm cần thu thập: 1 quyển Bàn Nhược Tâm Kinh, 1 bộ sách kỹ năng 90 của môn phái mình, 1 viên Tinh Hồng Bảo Thạch và 1 viên Thủy Tinh.");
		end;
	end;
end;
-- 120级技能书兑换

function lvl120skill_delallitem()
	if (lvl120skill_calccount(BANRUOXINJING) < 1) then
		return 0;
	end;
	local nfact = GetLastFactionNumber();
	for i = 1, getn(FACTION_BOOK[nfact]) do
		if (lvl120skill_calccount(FACTION_BOOK[nfact][i]) < 1) then
			return 0;
		end;
	end;

	if (lvl120skill_calccount(XINGHONGBAOSHI) < 1) then
		return 0;
	end;
	
	if (lvl120skill_calccrystal() < 1) then
		return 0;
	end;
	
	lvl120skill_delitem(BANRUOXINJING, 1);
	for i = 1, getn(FACTION_BOOK[nfact]) do
		lvl120skill_delitem(FACTION_BOOK[nfact][i], 1);
	end;
	lvl120skill_delitem(XINGHONGBAOSHI, 1);
	lvl120skill_delscrystal(1);
	return 1;
end;

function lvl120skill_calccount(tb_item)
	return CalcEquiproomItemCount(tb_item[1], tb_item[2], tb_item[3], -1);
end;
function lvl120skill_delitem(tb_item, ncount)
	if (ncount <= 0) then
		return 0;
	end;
	local np = ConsumeEquiproomItem(ncount, tb_item[1], tb_item[2], tb_item[3], -1);
	if (np == 1) then
		WriteLog(format("[LvL120Skill]\t%s\tName:%s\tAccount:%s\tDeleteItem Count=%d,G=%d,D=%d,P=%d,L=%d",
					GetLocalDate("%Y-%m-%d %X"),GetName(), GetAccount(),
					ncount, tb_item[1], tb_item[2], tb_item[3], -1));
	else
		print(format("Error!!!! DeleteItem Fail!!! Count=%d,G=%d,D=%d,P=%d,L=%d",
				ncount, tb_item[1], tb_item[2], tb_item[3], -1));
	end;
end;
function lvl120skill_calccrystal()
	local nsum = 0;
	for i = 1, getn(CRYSTAL) do
		nsum = nsum + lvl120skill_calccount(CRYSTAL[i]);
	end;
	return nsum;
end;
function lvl120skill_delscrystal(ncount)
	for i = 1, getn(CRYSTAL) do
		local ncrst = lvl120skill_calccount(CRYSTAL[i]);
		if (ncrst > ncount) then
			ncrst = ncount;
		end;
		lvl120skill_delitem(CRYSTAL[i], ncrst);
		ncount = ncount - ncrst;
		if (ncount <= 0) then
			break
		end;
	end;
end;



-- //越南版不处理上线时任务变量初始化
if (GetProductRegion() ~= "vn") then
	login_add(init_lv120skill, 2)
end
