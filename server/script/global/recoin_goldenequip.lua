IncludeLib("ITEM");
IncludeLib( "FILESYS" );
Include( "\\script\\item\\item_header.lua" );
Include( "\\script\\task\\system\\task_string.lua" );
Include("\\script\\lib\\log.lua")

FILE_Recoin_COMPOUND = "recoin_goldenequip.txt";
--非生铸相关的头文件转移
-- 黄金装备碎品对应表

function initRecoinConfig()
	g_aryRecoinConfig = {};
	
	local nLatestItemVer = ITEM_GetLatestItemVersion();
	for i = 0, nLatestItemVer do
		local strFullPath = makeItemFilePath( i, FILE_Recoin_COMPOUND );
		TabFile_Load( strFullPath, strFullPath );
		g_aryRecoinConfig[i+1] = {};
		local nRowCount = TabFile_GetRowCount( strFullPath );
		for j = 2, nRowCount do
			
			local szGoldName = TabFile_GetCell( strFullPath, j, "DES_GOLDNAME", "NoITEM" );
			local nGenre = tonumber( TabFile_GetCell( strFullPath, j, "DES_GENRE", -1 ) );
			local nDetailtype = tonumber( TabFile_GetCell( strFullPath, j, "DES_DETAILTYPE", -1 ) );
			local nFirstPieceDetail = tonumber( TabFile_GetCell( strFullPath, j, "MAR_FIRST_DETAIL", -1 ) );
			local nPieceSum = tonumber( TabFile_GetCell( strFullPath, j, "MAR_COUNT", -1 ) );
			local nBadValues = tonumber( TabFile_GetCell( strFullPath, j, "DES_BADVALUES", 0 ) );
			local nStandardValues = tonumber( TabFile_GetCell( strFullPath, j, "DES_STANDARDVALUES", 0 ) );
		
		
			local szgoldkey = format("[%d,%d]",nGenre,nDetailtype)
			if g_aryRecoinConfig[i+1][szgoldkey] == nil then
				g_aryRecoinConfig[i+1][szgoldkey] = {}
			end
			g_aryRecoinConfig[i+1][szgoldkey].m_szGoldName = szGoldName
			g_aryRecoinConfig[i+1][szgoldkey].m_nFirstPieceDetail = nFirstPieceDetail
			g_aryRecoinConfig[i+1][szgoldkey].m_nPieceSum = nPieceSum
			g_aryRecoinConfig[i+1][szgoldkey].m_nBadValues = nBadValues
			g_aryRecoinConfig[i+1][szgoldkey].m_nStandardValues = nStandardValues
			local nNo = 1
			for k = nFirstPieceDetail,nFirstPieceDetail+nPieceSum-1 do 
				local szgoldpiecekey = format("[%d]",k)
				if g_aryRecoinConfig[i+1][szgoldpiecekey] == nil then
					g_aryRecoinConfig[i+1][szgoldpiecekey] = {}
				end
				g_aryRecoinConfig[i+1][szgoldpiecekey].m_szGoldName = szGoldName
				g_aryRecoinConfig[i+1][szgoldpiecekey].m_nGenre = nGenre
				g_aryRecoinConfig[i+1][szgoldpiecekey].m_nDetailtype = nDetailtype
				g_aryRecoinConfig[i+1][szgoldpiecekey].m_nPieceSum = nPieceSum
				g_aryRecoinConfig[i+1][szgoldpiecekey].m_nPieceNo = nNo
				nNo = nNo + 1
				--g_aryRecoinConfig[i+1][szgoldpiecekey].m_nBadValues = nBadValues
				--g_aryRecoinConfig[i+1][szgoldpiecekey].m_nStandardValues = nStandardValues
			end
		end
	end
end

initRecoinConfig();

-- 黄金装备包含碎品数量和所需信物数量对应表
TB_MARK_ITEM_COUNT =
{
	{6, 1},	-- 黄金包含6个以上碎片需要至少1个信物
	{9,	2},	-- 黄金包含9个以上碎片需要至少2个信物
};

-- 黄金装备拆分附加物品的价值量
TB_ENHANCE_ITEM = {
		["6,1,398"] = 100000000,	-- 神秘矿石
		["6,1,122"] = 600000,		-- 福缘露（小）
		["6,1,123"] = 1200000,		-- 福缘露（中）
		["6,1,124"] = 3000000,		-- 福缘露（大）
		["4,238,1"] = 5000000,		-- 兰水晶
		["4,239,1"] = 5000000,		-- 紫水晶
		["4,240,1"] = 5000000,		-- 绿水晶
};

MARK_ITEM_ID = "4,979,1";								-- 黄金装备拆分信物（金犀）
GLBID_SPLIT_LAST_DATE = 919;							-- 全局变量ID of 最后一次装备拆分的日期
GLBID_SPLIT_DAILY_COUNT = 920;							-- 全局变量ID of 当天执行装备拆分的次数
SPLIT_COUNT_DAILY_THRESHOLD = 500;						-- 一台GameSvr一天内可执行装备拆分的次数上限
SPLIT_AVAILABLE_DATE_RANGE = { 20080113, 20080401 };	-- 装备拆分功能开放的开始、结束时间

FRAME_EXCHANGE_COIN = 2;			-- 交换装备碎片所需支付的铜钱个数
TASKTMP_EXCHANGE_FRAME = 194;		-- 要交换的装备碎片的索引

-- 黄金装备拆分
-- Fanghao_Wu	2006-06-21
function split_entry()
	local aryDescribe = {};
	local nTodayString = tonumber(GetLocalDate("%Y%m%d"));
	
	aryDescribe =
		{
		"<dec><npc>Ta có thể phân mảnh trang bị Hoàng Kim. Đây cũng là tâm huyết cả đời của sư phụ ta.",
			"Trang bị Hoàng Kim này có thể chia thành mấy mảnh?/want_split_preview",
			"Có thể giúp ta phân mảnh trang bị Hoàng Kim này được không?/#want_split(0)",
			"Cách phân mảnh trang bị Hoàng Kim./about_split",
			"Đừng quan tâm, ta chỉ thuận miệng nói ra thôi./cancel",
		};
	CreateTaskSay(aryDescribe);
end

function want_split_preview()
	GiveItemUI("Xem thử phân mảnh trang bị.", "Đặt vào trang bị Hoàng Kim, Kim Tê, Khoáng thạch thần bí, Phúc Duyên Lộ ta sẽ cho ngươi biết số lượng mảnh trang bị có thể phân ra.", "do_split_preview", "cancel", 1);
end

function want_split(bNoConfirm)
	if (_is_split_available() ~= 1) then
		return
	end
	if (bNoConfirm ~= 1 and CalcFreeItemCellCount() < 9) then
		CreateTaskSay(	{	"<dec><npc>Hành trang không đủ khoảng trống, hãy sắp xếp sao cho còn dư 9 ô trống. Nếu không, mảnh trang bị rớt ra sẽ bị người khác lấy mất, lúc đó đừng trách ta không nhắc nhở.",
							"Hành trang đã đủ chỗ trống rồi, xin hãy tiếp tục!/#want_split(1)",
							"Vậy để ta sắp xếp lại hành trang đã!/cancel"	}	);
	else
		GiveItemUI("Phân mảnh trang bị", "Đặt trang bị Hoàng Kim, Kim Tê, Khoáng thạch thần bí, Thủy Tinh, Phúc Duyên Lộ vào ta mới có thể giúp ngươi phân mảnh, Nếu trang bị đặt vào trong trạng thái bị khóa thì mảnh trang bị phân ra cũng sẽ ở trạng thái này!", "do_split", "cancel");
	end
end

function about_split()
	local aryDescribe =
	{
		"<dec><npc>Muốn phân mảnh trang bị thì đưa nó cho ta là được, nhưng ta cần một thứ gọi là <color=yellow>Kim Tê<color>. Chú ý trang bị Hoàng Kim có thể phân thành 4, 6, 9 mảnh tùy theo trang bị. Phân 4 mảnh thường không cần dùng <color=yellow>Kim Tê<color> cũng được. Muốn phân 6 mảnh thì yêu cầu phải có ít nhất 1 <color=yellow>Kim Tê<color>, muốn phân 9 mảnh thì cần 2 <color=yellow>Kim Tê<color>, ngoài ra nếu đưa ta nhiều <color=yellow>Kim Tê<color>, <color=yellow>Khoáng thạch thần bí<color>, <color=yellow>Thủy Tinh<color> và <color=yellow>Phúc Duyên Lộ<color> thì mảnh trang bị phân thành có thể được nhiều hơn. Ta nhớ <color=yellow>Kim Tê<color> có bán trong <color=blue>Kỳ Trân Các<color>.",
		"Ta biết rồi!/split_entry",
	};
	CreateTaskSay(aryDescribe);
end

function do_split(nItemCount)
	_do_split_process(nItemCount, 0);
end

function do_split_preview(nItemCount)
	_do_split_process(nItemCount, 1);
end

function _do_split_process(nItemCount, bPreview)
	local nComposeEntryIdx = 0;
	local nMarkItemCount = 0;
	local nSrcItemValueSum = 0;
	local szContinueFunc = "";
	local szItemInfo = "";
	if (bPreview ~= 1) then
		if (_is_split_available() ~= 1) then
			return
		end
		szContinueFunc = "#want_split(0)";
	else
		szContinueFunc = "#want_split_preview()";
	end
	
	local nItemBindState;	--原料黄金的绑定状态
	local tb_enhanceitem_count = {};
	for szkey, tb_item in TB_ENHANCE_ITEM do
		tb_enhanceitem_count[szkey] = {};
		tb_enhanceitem_count[szkey][1] = 0;
	end;
	local nversion,nFirstPiece,nPieceSum,nBadVaules,nStandardValues,szgoldName;
	-- 校验物品是否匹配
	for i = 1, nItemCount do
		local nCurItemIdx = GetGiveItemUnit(i);
		local nCurItemName = GetItemName(nCurItemIdx);
		local nCurItemQuality = GetItemQuality(nCurItemIdx);
		local tbCurItemProp = pack(GetItemProp(nCurItemIdx));
		local nExpiredTime = ITEM_GetExpiredTime(nCurItemIdx);
		local nCurItemValue = 0;
		if (nCurItemQuality == 1) then
			--如果不是装备(可能是损坏装备)
			if (tbCurItemProp[1] ~= 0) then
				CreateTaskSay(	{	"<dec><npc>Ngoài <color=yellow>trang bị Hoàng Kim<color> và <color=yellow>Kim Tê<color> ra, chỉ có <color=yellow>Khoáng thạch thần bí<color>, <color=yellow>Thủy Tinh<color> và <color=yellow>Phúc Duyên Lộ<color> là nguyên liệu ta cần, những thứ khác hãy cất lại đi.",
					format("Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./%s",szContinueFunc),
					"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
				return
			end
			
			
			if (nExpiredTime > 0) then -- 有保质期的装备，不能拆！
				CreateTaskSay(	{	"<dec><npc>Trang bị có <color=fire>thời hạn sử dụng<color> thì không thể rèn được.",
									"Thật là thứ lỗi, ta lại bỏ nhầm nữa rồi. Một lúc sau quay lại nhé/cancel"	}	);
				return
			end
			
			
			nversion = ITEM_GetItemVersion( nCurItemIdx ) + 1;
			
			local szgoldkey = format("[0,%d]",GetGlodEqIndex(nCurItemIdx))
			if nFirstPiece == nil then
				if (g_aryRecoinConfig[nversion][szgoldkey])~= nil then
							szgoldName = g_aryRecoinConfig[nversion][szgoldkey].m_szGoldName
							nFirstPiece = g_aryRecoinConfig[nversion][szgoldkey].m_nFirstPieceDetail
							nPieceSum = g_aryRecoinConfig[nversion][szgoldkey].m_nPieceSum
							nBadVaules = g_aryRecoinConfig[nversion][szgoldkey].m_nBadValues
							nStandardValues = g_aryRecoinConfig[nversion][szgoldkey].m_nStandardValues
				end
			else
				CreateTaskSay(	{	"<dec><npc>Khách quan muốn phân mảnh trang bị Hoàng Kim nào? Ta không hoa mắt chứ?",
									format("Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./%s",szContinueFunc),
									"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
				return
			end
			
			if (nFirstPiece == nil) then
				CreateTaskSay(	{	format("<dec><npc>Thật đáng tiếc, với khả năng hiện thời của ta, không thể giúp ngươi phân mảnh trang bị Hoàng Kim <color=yellow>%s<color> này.",GetItemName(nCurItemIdx)),
									format("Chế tạo trang bị Hoàng Kim khác./%s",szContinueFunc),
									"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
				return
			end
			nCurItemValue = nBadVaules;
			nItemBindState = GetItemBindState(nCurItemIdx)	--获取绑定状态
			szItemInfo = getItemInfo(nCurItemIdx);
			writeRecoinLog("[Nguyên liệu chính phân mảnh Hoàng Kim]", szItemInfo);
		else
			local szItemKey = format("%s,%s,%s",tbCurItemProp[1],tbCurItemProp[2],tbCurItemProp[3])
			if (szItemKey == MARK_ITEM_ID) then
				nMarkItemCount = nMarkItemCount + 1;
				nCurItemValue = ITEM_CalcItemValue(nCurItemIdx);
			else
				if (TB_ENHANCE_ITEM[szItemKey] == nil) then
					CreateTaskSay(	{	"<dec><npc>Ngoài <color=yellow>trang bị Hoàng Kim<color> và <color=yellow>Kim Tê<color> ra, chỉ có <color=yellow>Khoáng thạch thần bí<color>, <color=yellow>Thủy Tinh<color> và <color=yellow>Phúc Duyên Lộ<color> là nguyên liệu ta cần, những thứ khác hãy cất lại đi.",
										format("Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./%s",szContinueFunc),
										"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
					return
				end
				nCurItemValue = TB_ENHANCE_ITEM[szItemKey];
				tb_enhanceitem_count[szItemKey][1] = tb_enhanceitem_count[szItemKey][1] + 1;
				tb_enhanceitem_count[szItemKey][2] = nCurItemName;
			end
		end
		nSrcItemValueSum = nSrcItemValueSum + nCurItemValue;
	end
	if (szgoldName == nil) then
		CreateTaskSay(	{	"<dec><npc>Nếu muốn ta giúp phân mảnh trang bị thì hãy đem trang bị đó đến đây, không có trang bị ta không thể giúp ngươi.",
							format("Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./%s",szContinueFunc),
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return
	end
	for i = getn(TB_MARK_ITEM_COUNT), 1, -1 do
		if (nPieceSum >= TB_MARK_ITEM_COUNT[i][1]) then
			if (nMarkItemCount < TB_MARK_ITEM_COUNT[i][2]) then
				CreateTaskSay(	{	format("<dec><npc>Phân mảnh trang bị này cần ít nhất <color=yellow>%s Kim Tê<color>, nếu không phải trang bị Hoàng Kim thì có thể sẽ bị hỏng. Đi tìm đủ <color=yellow>Kim Tê<color> rồi hãy quay lại. Ta nhớ vật này có bán ở <color=blue>Kỳ Trân Các<color>.",TB_MARK_ITEM_COUNT[i][2]),
									format("Đã đủ rồi, để ta thử lại xem!/%s",szContinueFunc),
									"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
				return
			end
			break;
		end
	end
	
	-- 校验物品匹配成功，计算碎片数量及概率
	local aryProb = { { 0, 0 }, { 0, 0 } };
	local dFrameCount = nSrcItemValueSum / nStandardValues * nPieceSum;
	if (dFrameCount >= nPieceSum) then
		-- 投入大于最多碎片的总价值量，百分百出最多碎片
		aryProb[1][1] = nPieceSum;
		aryProb[1][2] = 1;
	else
		aryProb[1][1] = ceil(dFrameCount);
		aryProb[1][2] = 1 - (ceil(dFrameCount) - dFrameCount);
		aryProb[2][1] = aryProb[1][1] - 1;
		aryProb[2][2] = 1 - aryProb[1][2];
	end
	
	if (bPreview == 1) then
		local szPrompt = "<dec><npc>"
		for i = 1, 2 do
			if (aryProb[i][2] > 0) then
				if (aryProb[i][1] > 0) then
					szPrompt = szPrompt..format("trang bị Hoàng Kim này có xác suất \n<color=yellow>%5.2f%%<color> có thể phân thành <color=yellow>%d<color> mảnh\n", aryProb[i][2] * 100, aryProb[i][1]);
				else
					szPrompt = szPrompt..format("trang bị này có \n<color=yellow>%5.2f%%<color> khả năng phân mảnh thất bại\n", aryProb[i][2] * 100);
				end
			end
		end
		CreateTaskSay(	{	szPrompt,
							"Hãy giúp ta xem trang bị khác có thể phân thành bao nhiêu mảnh./want_split_preview",
							"Có thể giúp ta phân mảnh trang bị Hoàng Kim này được không?/#want_split(0)",
							"Ta biết rồi, xin đa tạ./cancel"	}	);
		return
	else
		-- 删原料
		for i = 1, nItemCount do
			if (RemoveItemByIndex(GetGiveItemUnit(i)) ~= 1) then
				WriteLog(format("[Phân mảnh trang bị Hoàng Kim] %s\t%s\t%s\t xóa vật phẩm thất bại \t%s",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(GetGiveItemUnit(i))));
				return
			end
		end
		-- 给碎片
		if (random() <= aryProb[1][2]) then
			dFrameCount = aryProb[1][1];
		else
			dFrameCount = aryProb[2][1];
		end
		local aryFrameDetailType = {};
		local szExpendableLog = "";
		local szFrameNameLog = "";
		for i = 1, nPieceSum do
			aryFrameDetailType[i] = nFirstPiece + i - 1;
		end
		for i = 1, dFrameCount do
			local nRandNum = random(getn(aryFrameDetailType));
			local nIdx = NewItemEx(4, 0, 0, 4, aryFrameDetailType[nRandNum], 1, 0, 0, 0);
			if nItemBindState ~= 0 then 
				--把碎片设置为源黄金装备的绑定状态值
				SetItemBindState(nIdx, nItemBindState)
			end
			AddItemByIndex(nIdx);
			szFrameNameLog = szFrameNameLog..szgoldName..format("Mảnh [%s]\t",aryFrameDetailType[nRandNum]);
			tremove(aryFrameDetailType, nRandNum);
		end
		if (dFrameCount > 0) then
			CreateTaskSay(	{	format("<dec><npc> Trang bị <color=yellow>%s<color> phân mảnh xong rồi, hãy mang <color=yellow>%s<color> mảnh này đi. Nếu ngày nào muốn hợp thành chúng lại thì hãy mang các mảnh này đến gặp ta.",szgoldName,dFrameCount),
								"Xin đa tạ!/cancel"	}	);
		else
			CreateTaskSay(	{	format("<dec><npc>Phân mảnh <color=yellow>%s<color> thất bại, lần sau hãy dùng nhiều nguyên liệu hơn.",szgoldName),
								"Ta biết rồi!/cancel"	}	);
		end
		-- 记录每日装备拆分执行次数
		SetGlbValue(GLBID_SPLIT_DAILY_COUNT, GetGlbValue(GLBID_SPLIT_DAILY_COUNT) + 1);
		-- 记录Log
		for szkey, tb_item in tb_enhanceitem_count do
			if (tb_enhanceitem_count[szkey][1] > 0) then
			szExpendableLog = szExpendableLog..tb_enhanceitem_count[szkey][2]..format("[%s](%s#)\t",szkey,tb_enhanceitem_count[szkey][1]);
			end;
		end;
	WriteLog(format("[Phân mảnh Hoàng Kim] %s\t%s\t%s\t%s\t tiêu hao: Kim Tê (%s)\t%s phân thành %s mảnh:",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),szgoldName,nMarkItemCount,szExpendableLog,dFrameCount,szFrameNameLog));
		writeRecoinLog("[Phân mảnh trang bị Hoàng Kim]", szItemInfo);
		return
	end
end

-- 判断是否可以进行装备拆分，即在开放日期内，并且还没到达当日装备拆分次数上限
function _is_split_available()
	local nTodayString = tonumber(GetLocalDate("%Y%m%d"));
	--reloadRecoinGoldenDate();
	
	local nLastDate = GetGlbValue(GLBID_SPLIT_LAST_DATE);
	if (nLastDate ~= nTodayString) then
		SetGlbValue(GLBID_SPLIT_LAST_DATE, nTodayString);
		SetGlbValue(GLBID_SPLIT_DAILY_COUNT, 0);
	else
		local nDailySplitCount = GetGlbValue(GLBID_SPLIT_DAILY_COUNT);
		if (nDailySplitCount >= SPLIT_COUNT_DAILY_THRESHOLD) then
			CreateTaskSay(	{	"<dec><npc>Xin thứ lỗi, hôm nay ta đã quá mệt, ngày mai hãy quay lại nhé!",
								"Vậy ta sẽ quay lại sau!/cancel"	}	);
			return 0;
		end
	end
	return 1;
end

-- 黄金装备碎片合成
-- 小浪多多
function compose_entry()
	local aryDescribe =
	{
		"<dec><npc>Chỉ cần đưa ta toàn bộ mảnh trang bị, không dư không thiếu hoặc có 2 mảnh trang bị giống nhau, ta sẽ giúp ngươi hợp thành.",
		"Ta có đủ bộ mảnh trang bị muốn nhờ ông hợp thành./want_compose",
		"Ta chỉ ghé xem cho biết./cancel",
	};
	CreateTaskSay(aryDescribe);
end

function want_compose(bNoConfirm)
--	if (bNoConfirm ~= 1 and CalcFreeItemCellCount() < 6) then
--		CreateTaskSay(	{	"<dec><npc>你背包的剩余空间不多了，最好整理一下留出6格空间来，否则合成好的黄金装备掉地上被别人捡走可别怪我没提醒你哦。",
--							"背包空间够了，没关系，继续吧/#want_compose(1)",
--							"那我先整理一下背包吧/cancel"	}	);
--	else
		GiveItemUI("Hợp thành trang bị", "Muốn hợp thành trang bị phải có đủ bộ các mảnh của trang bị đó. Nếu mảnh trang bị đang trong trạng thái bị khóa thì trang bị hợp thành vẫn sẽ trong trạng thái khóa.", "do_compose", "cancel", 1);
--	end
end

function do_compose(n_count)
	if (n_count <= 0) then
		CreateTaskSay(	{	"<dec><npc>Nếu muốn hợp thành trang bị thì hãy đem các mảnh trang bị cho ta, nếu không đủ bộ ta không giúp người được.",
							"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_compose",
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return
	end

	--看看是不是所有物品都是同一种类
	local n_goldgenre,n_golddetail,nversion,szgoldname,nPieceSum,nFirstPiece
	local tb_tgot = {}
	for i = 1, n_count do 
		local n_itemidx = GetGiveItemUnit(i)
		
		nversion = ITEM_GetItemVersion( n_itemidx ) + 1;

		local tb_p
		tb_p = pack(GetItemProp(n_itemidx))
		local szgoldkey = format("[%d]",tb_p[2])

--		print(GetItemProp(n_itemidx))
		if (tb_p[1] ~= 4 or g_aryRecoinConfig[nversion][szgoldkey] == nil ) then
			CreateTaskSay(	{	"<dec><npc>Hợp thành trang bị chỉ cần có mảnh trang bị tương ứng là được, những thứ khác ngươi hãy cất lại đi.",
								"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_compose",
								"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
			return
		elseif (GetItemStackCount(n_itemidx) ~= 1) then
			CreateTaskSay(	{	"<dec><npc>mảnh trang bị không thể xếp chồng. Ngươi không nghe ta dặn rồi!",
								"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_compose",
								"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
			return
		elseif not n_golddetail then	--根据第一个物品找到要合成的是哪种碎片

				nPieceSum = g_aryRecoinConfig[nversion][szgoldkey].m_nPieceSum
				n_goldgenre = g_aryRecoinConfig[nversion][szgoldkey].m_nGenre
				n_golddetail = g_aryRecoinConfig[nversion][szgoldkey].m_nDetailtype
				szgoldname = g_aryRecoinConfig[nversion][szgoldkey].m_szGoldName
				
				if (n_count > nPieceSum) then
					CreateTaskSay(	{	format("<dec><npc>Khách quan muốn hợp thành <color=yellow]>%s<color>? Đưa ta nhiều đồ vậy để làm gì? Chỉ cần <color=yellow>%s<color> mảnh là được.",szgoldname,nPieceSum),
											"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_compose",
											"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
						return
				elseif (n_count < nPieceSum) then
					CreateTaskSay(	{	format("<dec><npc>Khách quan muốn hợp thành <color=yellow>%s<color>? Không có đủ mảnh trang bị, không thể hợp thành.",szgoldname),
											"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_compose",
											"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
						return
				end
					n_type = 1

		elseif (g_aryRecoinConfig[nversion][szgoldkey].m_nDetailtype ~= n_golddetail) then	--除第一个外，所有碎片都应是同一种类
			CreateTaskSay(	{	"<dec><npc>Hợp thành trang bị cần có mảnh trang bị, ngươi đưa ta mảnh trang bị không đúng, không thể hợp thành.",
								"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_compose",
								"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
			return
		end

		local n_sid = tb_p[2]
		if tb_tgot[n_sid] then	--放了两张同样的碎片进来
			CreateTaskSay(	{	format("<dec><npc>Ta không cần 2 mảnh trang bị giống nhau, hợp thành <color=yellow>%s<color> cần <color=yellow>%s<color>  <color=yellow>mảnh %s<color>, hãy nhớ kỹ!",szgoldname,nPieceSum,szgoldname),
								"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./want_compose",
								"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
			return
		end
		tb_tgot[n_sid] = 1	--已有碎片标记
	end
	--安全检查，发布后可以删掉（如果有信心的话）
	local szkey = format("[0,%d]",n_golddetail)
	if g_aryRecoinConfig[nversion][szkey] == nil then
			CreateTaskSay(	{	"<dec><npc>Phát sinh lỗi hệ thống?", "Choáng.../cancel"	}	);
			local str = "do_compose ERROR!!! not tb_tgot "..i;
			WriteLog(format("[Hợp thành mảnh trang bị Hoàng Kim] %s\t%s\t%s\t%s",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),str));		
	end
	for i = g_aryRecoinConfig[nversion][szkey].m_nFirstPieceDetail,g_aryRecoinConfig[nversion][szkey].m_nPieceSum-1 do
		if not tb_tgot[i] then
			CreateTaskSay(	{	"<dec><npc>Phát sinh lỗi hệ thống?", "Choáng.../cancel"	}	);
			local str = "do_compose ERROR!!! not tb_tgot "..i;
			WriteLog(format("[Hợp thành mảnh trang bị Hoàng Kim] %s\t%s\t%s\t%s",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),str));
			return
		end
	end
	--删原料
	local bBind = nil
	for i=1, n_count do
		local nIdx = GetGiveItemUnit(i)
		if (GetItemBindState(nIdx) ~= 0) then
			bBind = 1
		end
		if (RemoveItemByIndex(nIdx) ~= 1) then
			WriteLog(format("<Hợp thành mảnh Hoàng Kim> %s\t%s\t%s\t xóa vật phẩm thất bại \t%s",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(GetGiveItemUnit(i))));
			return
		end
	end
	--给物品
	
	local str = format("Hợp thành <color=yellow>%s<color> thành công!",szgoldname)
	Msg2Player(str)
	local nItem = AddGoldItem(n_goldgenre,n_golddetail)
	local szItemInfo = getItemInfo(nItem);
	--只要原料中有绑定或解绑状态，合出的黄金为绑定
	if (bBind) then
		BindItem(nItem)
	end
	--AddGlobalNews("据传闻 "..GetName().." 用装备碎片成功合成了"..szgoldname.."。")
	WriteLog(format("[Hợp thành mảnh trang bị Hoàng Kim] %s\t%s\t%s\t%s",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),str));
	writeRecoinLog("[Mảnh Hoàng Kim hợp thành Hoàng Kim]", szItemInfo);
end

-- 黄金装备碎片交换
--
function exchange_entry()
	local aryDescribe =
	{
		format("<dec><npc>Chỉ cần đưa <color=yellow>%s tiền đồng<color> ta sẽ giúp ngươi đổi mảnh trang bị tương ứng.",FRAME_EXCHANGE_COIN),
		"Đừng quan tâm, ta chỉ thuận miệng nói ra thôi./cancel",
	};
	for i = 9, 1, -1 do
		tinsert(aryDescribe, 2, format("Mảnh thứ %d/#want_exchange(%d)",i,i));
	end
	CreateTaskSay(aryDescribe);
end

function want_exchange(nFrameIdx)
	if (CalcItemCount(3, 4, 417, 1, -1) < FRAME_EXCHANGE_COIN) then
		CreateTaskSay(	{	format("<dec><npc>Không có tiền đồng làm sao đổi mảnh trang bị. Hãy tìm đủ <color=yellow>%s tiền đồng<color> rồi hãy quay lại gặp ta.",FRAME_EXCHANGE_COIN),
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return
	end
	SetTaskTemp(TASKTMP_EXCHANGE_FRAME, nFrameIdx);
	GiveItemUI("Đổi mảnh trang bị", "Đặt vào 1 mảnh trang bị muốn đổi. Tiền đồng sẽ tự động bị khấu trừ.", "do_exchange", "cancel", 1);
end

function do_exchange(nItemCount)
	if (nItemCount ~= 1) then
		CreateTaskSay(	{	"<dec><npc>Một lần chỉ có thể đổi 1 mảnh.",
							"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./exchange_entry",
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return
	end
	local nItemIdx = GetGiveItemUnit(1);
	local tbItemProp = pack(GetItemProp(nItemIdx));
	local nFirstPiece,nPieceSum,nPieceNo,nFirstPiece
	if GetItemStackCount(nItemIdx) ~= 1 then
		CreateTaskSay(	{	"<dec><npc> Mảnh trang bị không thể xếp chồng, mỗi lần chỉ có thể đổi 1 mảnh.",
							"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./exchange_entry",
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return		
	end
	if (tbItemProp[1] == 4) then
		local szgoldkey = format("[%d]",tbItemProp[2])
		local nversion = ITEM_GetItemVersion( nItemIdx ) + 1;
		
		if g_aryRecoinConfig[nversion][szgoldkey] ~= nil then
			--nFirstPiece = g_aryRecoinConfig[nversion][szgoldkey].m_nFirstPieceDetail
			nPieceSum = g_aryRecoinConfig[nversion][szgoldkey].m_nPieceSum
			szGoldName = g_aryRecoinConfig[nversion][szgoldkey].m_szGoldName
			nPieceNo = g_aryRecoinConfig[nversion][szgoldkey].m_nPieceNo
			nFirstPiece = tbItemProp[2] - (nPieceNo - 1)
		end
	end
	if nPieceSum == nil then
		CreateTaskSay(	{	"<dec><npc>Ta chỉ có thể giúp ngươi đổi mảnh trang bị Hoàng Kim, ngươi đưa ta cái gì vậy?",
							"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./exchange_entry",
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return
	end
	local nExchangeFrameIdx = GetTaskTemp(TASKTMP_EXCHANGE_FRAME);
	if (nExchangeFrameIdx < 1 or nExchangeFrameIdx > nPieceSum) then
		CreateTaskSay(	{	format("<dec><npc>Mảnh <color=yellow>%s<color> muốn đổi tổng cộng có <color=yellow>%s<color> mảnh, không có mảnh thứ <color=yellow>%s<color>.",szGoldName,nPieceSum,nExchangeFrameIdx),
							"Ha ha, đại hiệp cũng có lúc bất cẩn, để ta đặt vào lại./exchange_entry",
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return
	end
	if (CalcItemCount(3, 4, 417, 1, -1) < FRAME_EXCHANGE_COIN) then
		CreateTaskSay(	{	format("<dec><npc>Không có tiền đồng làm sao đổi mảnh trang bị. Hãy tìm đủ <color=yellow>%s tiền đồng<color> rồi hãy quay lại gặp ta.",FRAME_EXCHANGE_COIN),
							"Thật ngại quá, ta sẽ quay lại sau./cancel"	}	);
		return
	end
	if (ConsumeItem(3, FRAME_EXCHANGE_COIN, 4, 417, 1, -1) ~= 1) then
		WriteLog(format("[Đổi mảnh Hoàng Kim] %s\t%s\t%s\t Xóa tiền đồng thất bại.",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName()));
		return
	end
	if (RemoveItemByIndex(nItemIdx) ~= 1) then
		WriteLog(format("[Đổi mảnh Hoàng Kim] %s\t%s\t%s\t Xóa vật phẩm thất bại \t%s",GetLocalDate("%Y-%m-%d %H:%M:%S",GetAccount(),GetName(),GetItemName(nItemIdx))));
	end
	AddItem(4, nFirstPiece + nExchangeFrameIdx - 1, 1, 0, 0, 0);
	CreateTaskSay(	{	format("<dec><npc>Tìm thấy mảnh thứ  <color=yellow>%s<color> của  <color=yellow>%s<color>, hãy cầm lấy đi!",nExchangeFrameIdx,szGoldName),
						"Xin đa tạ!/cancel"	}	);
	WriteLog(format("[Đổi mảnh Hoàng Kim] %s\t%s\t%s\t%s mảnh(%s) đổi thành (%s)",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),szGoldName,tbItemProp[2],(nFirstPiece + nExchangeFrameIdx - 1)));
end

function pack(...)
	return arg
end

function cancel()
end

--{randseed,q,g,d,P,level,series,lucky,<magic1,magic2,magic3,magic4,magic5,magic6>}(gentime)(platinalvl)

--[时间]	[黄金拆分]	Account	Name
--[时间]	主要材料：

function writeRecoinLog(szTitle, szLog)
	WriteLog(format("  %s\t%s\tNAME:%s\tACCOUNT:%s",GetLocalDate("%Y-%m-%d %H:%M:%S"), szTitle,GetName(),GetAccount()));
	WriteLog(format("  %s\t%s", GetLocalDate("%Y-%m-%d %H:%M:%S"), szLog));
end;

function reloadRecoinGoldenDate()
	local tb_NewAvailableDate = {gb_GetTask("RECOIN_GOLDENEQUIP",1), gb_GetTask("RECOIN_GOLDENEQUIP",2)};
	if (tb_NewAvailableDate[1] ~= 0 and tb_NewAvailableDate[2] ~= 0 and tb_NewAvailableDate[2] ~= SPLIT_AVAILABLE_DATE_RANGE[2]) then
		SPLIT_AVAILABLE_DATE_RANGE[1] = tb_NewAvailableDate[1];
		SPLIT_AVAILABLE_DATE_RANGE[2] = tb_NewAvailableDate[2];
	end;
end;