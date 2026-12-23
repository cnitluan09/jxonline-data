-- 文件名　：zhizuochuangongwan.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-02-22 17:16:36
--制作传功丸的脚本
IncludeLib("SETTING");
Include("\\script\\event\\BeiDouChuanGong\\lib\\compose.lua");
Include("\\script\\event\\BeiDouChuanGong\\lib\\addaward.lua");
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\event\\BeiDouChuanGong\\head.lua")
function BeiDouChuanGong_main(nStep)
	local tbSay 
	if nStep == 1 then
		tbSay = 
		{
			"<dec><npc>Đến tìm ta để luyện các loại Truyền công tiên đơn có phải không?",
			"Ta đến luyện các loại tiên đan/#BeiDouChuanGong_main(2)",
			"Về Bắc Đẩu truyền công thuật/#BeiDouChuanGong_main(3)",
			"Thông tin thời gian sử dụng/#BeiDouChuanGong_main(4)",
			"Kết thúc đối thoại/OnCancel",
		}
	elseif nStep == 2 then
		tbSay = 
		{
			"<dec><npc>Ngươi muốn luyện loại tiên đơn nào?",
			"Bạch Chân Đơn/#BeiDouChuanGong_zuodan([[bai]])",
			"Huyết Chân Đơn/#BeiDouChuanGong_zuodan([[xue]])",
			"Huyền Chân Đơn/#BeiDouChuanGong_zuodan([[xuan]])",
			"Tử Kim Chân Đơn/#BeiDouChuanGong_zuodan([[zijin]])",
			"Kết thúc đối thoại/OnCancel",
		}
	elseif nStep == 3 then
		tbSay = 
		{
			format("<dec><npc>Điều kiện của tiên đơn: lúc truyền công cho các loại tiên đơn trên người phải có đủ 1 triệu kinh nghiệm. Tiên đơn cần nguyên liệu như sau.<enter>Bạch Chân Đơn: 1 bắc đẩu truyền công thuật, 1 thất tinh thảo<enter>Huyết Chân Đơn: 1 bắc đẩu truyền công thuật, 1 bách niên thất tinh thảo <enter>Huyền Chân Đơn: 1 bắc đẩu truyền công thuật, 1 thiên niên thất tinh thảo<enter>Tử Kim Chân Đơn: 1 bắc đẩu truyền công thuật, 1 vạn niên ngũ thái hoa<enter>Hoàng Chân Đơn:  bí truyền<enter>3 loại tiên đơn đầu, chỉ cần đủ cấp 50 và đã nạp thẻ mới có thể sử dụng và chỉ nhận được tổng kinh nghiệm là 3 tỷ, đạt đến kinh nghiệm cao nhất phải đợi %d ngày mới có thể sử dụng lại. Chỉ có người chơi chuyển sinh mới có thể sử dụng Tử Kim Chân Đơn. Tử Kim Chân Đơn và Hoàng Kim Chân Đơn nhận điểm kinh nghiệm có thể cộng dồn và sử dụng xong thì phải đợi 60 ngày mới có thể sử dụng tiếp",floor( TSKV_BeiDouChuanGong_UseLimit/(60*60*24) ) ),
			"Kết thúc đối thoại/OnCancel",
		}
	elseif nStep == 4 then
		
		local nCurTime			= GetCurServerTime()
		local nTSKVExp			= GetBeiDouChuanGongExp();
		local nTSKVTime			= GetTask(TSK_BeiDouChuanGong_NIANYUE);
		local nTSKVTime_ZiJin	= GetTask(TSK_BeiDouChuanGong_USEDTIME_ZIJIN);
		local nTSKVTime_Huang	= GetTask(TSK_BeiDouChuanGong_USEDTIME_HUANG);
		
		local szMsg_Common = "Với công lực hiện tại, đại hiệp có thể sử dụng phổ thông truyền công tiên đơn.";
		local szMsg_ZiJin  = "Với công lực hiện tại, đại hiệp có thể sử dụng Tử Kim Chân Đơn.";
		local szMsg_Huang  = "Với công lực hiện tại, đại hiệp có thể sử dụng Hoàng Chân Đơn.";
		
		-- 普通真丹
		if nTSKVExp >= 30e8 and nTSKVTime + TSKV_BeiDouChuanGong_UseLimit >= nCurTime then
			
			local nTime = (nTSKVTime + TSKV_BeiDouChuanGong_UseLimit - nCurTime);
			local nDay	= floor(nTime  / (24*60*60) );
				  nTime	= mod( nTime, 24*60*60);
			local nHour	= floor( nTime / (60*60) );
				  nTime	= mod(nTime, 60*60);
			local nMin	= floor(nTime / 60 );
			local nSec	= mod(nTime, 60);
			
			szMsg_Common = format("Hiện tại các hạ cần đợi thêm <color=yellow>%d ngày %d giờ %d phút %d giây<color> mới có thể sử dụng phổ thông truyền công tiên đơn.",nDay,nHour,nMin,nSec);
		end
		
		-- 紫金真丹
		if nTSKVTime_ZiJin + TSKV_BeiDouChuanGong_UseLimit >= nCurTime then
			
			local nTime = (nTSKVTime_ZiJin + TSKV_BeiDouChuanGong_UseLimit - nCurTime);
			local nDay	= floor(nTime  / (24*60*60) );
				  nTime	= mod( nTime, 24*60*60);
			local nHour	= floor( nTime / (60*60) );
				  nTime	= mod(nTime, 60*60);
			local nMin	= floor(nTime / 60 );
			local nSec	= mod(nTime, 60);
			
			szMsg_ZiJin = format("Hiện tại các hạ cần đợi thêm <color=yellow>%d ngày %d giờ %d phút %d giây<color> mới có thể sử dụng Tử Kim Chân Đơn.",nDay,nHour,nMin,nSec);
		end
		
		-- 黄真丹
		if nTSKVTime_Huang + TSKV_BeiDouChuanGong_UseLimit >= nCurTime then
			
			local nTime = (nTSKVTime_Huang + TSKV_BeiDouChuanGong_UseLimit - nCurTime);
			local nDay	= floor(nTime  / (24*60*60) );
				  nTime	= mod( nTime, 24*60*60);
			local nHour	= floor( nTime / (60*60) );
				  nTime	= mod(nTime, 60*60);
			local nMin	= floor(nTime / 60 );
			local nSec	= mod(nTime, 60);
			
			szMsg_Huang = format("Hiện tại các hạ cần đợi thêm <color=yellow>%d ngày %d giờ %d phút %d giây<color> mới có thể sử dụng Hoàng Chân Đơn.",nDay,nHour,nMin,nSec);
		end		
		
		tbSay = 
		{
			format("<dec><npc>%s<enter>%s<enter>%s", szMsg_Common, szMsg_ZiJin, szMsg_Huang),
			"Kết thúc đối thoại/OnCancel",
		}
	end
	CreateTaskSay(tbSay)
end

BeiDouChuanGong_tbItem = 
{
	[1] = {szName="Bắc Đẩu truyền công thuật", tbProp={6, 1, 1672}, nCount = 1},      
	[2] = {szName="Thất tinh thảo", tbProp={6, 1, 1673}, nCount = 1},          
	[3] = {szName="Bách niên thất tinh thảo", tbProp={6, 1, 1674}, nCount = 1},      
	[4] = {szName="Thiên niên thất tinh thảo", tbProp={6, 1, 1675}, nCount = 1},      
	[5] = {szName="Bạch Chân Đơn", tbProp={6, 1, 1676, 1, 0, 0}, nCount = 1},          
	[6] = {szName="Huyết Chân Đơn", tbProp={6, 1, 1677, 1, 0, 0}, nCount = 1},          
	[7] = {szName="Huyền Chân Đơn", tbProp={6, 1, 1678, 1, 0, 0}, nCount = 1},
	[8] = {szName="Vạn Niên Ngũ Thái Hoa", tbProp={6, 1, 2265, 1, 0, 0}, nCount = 1},
	[9] = {szName="Tử Kim Chân Đơn", tbProp={6, 1, 2263, 1, 0, 0}, nCount = 1},
}
BeiDouChuanGong_tbRecipe = 
{
	bai		= {tbItemList = {1,2}, nExp = 5e8, tbAwardItem = 5},
	xue		= {tbItemList = {1,3}, nExp = 10e8, tbAwardItem = 6},
	xuan	= {tbItemList = {1,4}, nExp = 15e8, tbAwardItem = 7},
	zijin	= {tbItemList = {1,8}, nExp = 20e8,tbAwardItem = 9},
}
function BeiDouChuanGong_zuodan(szDanType,nStep)
	local tbRecipe = BeiDouChuanGong_tbRecipe[szDanType]
	local tbAwardItem = BeiDouChuanGong_tbItem[tbRecipe.tbAwardItem]
	if nStep ~= 1 then
		local szTitle = format("Các hạ có đồng ý luyện <color=yellow>%s<color> không? Nếu chấp nhận kinh nghiệm hiện tại của các hạ sẽ bị tổn hao.", tbAwardItem.szName)
		local tbOpt = {}
		tbOpt[1] = format("Đồng ý!/#BeiDouChuanGong_zuodan([[%s]],1)", szDanType)
		tbOpt[2] = "Hủy bỏ /OnCancel"
		return Say(szTitle,getn(tbOpt),tbOpt);
	end
	
	if GetExp() < 1000000 then
		return Say("Xin lỗi, kinh nghiệm hiện tại vẫn chưa đủ 1 triệu, không thể luyện đan.", 0)
	end
	
	local tbMaterial = {};
	for i=1, getn(tbRecipe.tbItemList) do
		tinsert(tbMaterial, i, BeiDouChuanGong_tbItem[tbRecipe.tbItemList[i]]);
	end
	BeiDouChuanGong_ComposeClass:Compose(tbMaterial,0,BeiDouChuanGong_zuodan_complished, tbRecipe.nExp, tbAwardItem)
	
end

function BeiDouChuanGong_zuodan_complished(nMaxExp, tbAwardItem)
	local nPlayerCurExp = GetExp();
	local nExp = nMaxExp;
	if nPlayerCurExp < nMaxExp then
		nExp = nPlayerCurExp
	end
	ReduceOwnExp(nExp);
	local nItemIndex = BeiDouChuanGong_lib_AddAward(tbAwardItem, "Bắc Đẩu truyền công")
	SetSpecItemParam(nItemIndex, 1, mod(nExp, 1e8));	--设置物品能得到的经验
	SetSpecItemParam(nItemIndex, 2, nExp / 1e8);		--设置物品能得到的经验
	SyncItem(nItemIndex);
end
