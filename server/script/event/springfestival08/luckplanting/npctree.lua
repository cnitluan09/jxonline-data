-- 文件名　：npctree.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-01-16 14:27:13
--种树方法: 右健点击来种树
--条件: 
--- 树苗只可种在城市, 村镇
--成长时间: 120 秒
-- 1 秒至40秒: 树苗形状
--41秒至60秒: 树苗长大 
--61秒至90秒: 大树有花
--91秒至120秒: 待领取奖品
--领取礼物时间: 120 秒
--121秒至240秒: 右健点击大树可获得奖品
--241秒开始大树自动消失.

--可获得随机经验，有概率
--序号	经验	概率
--1	500,000	35%
--2	1,000,000	30%
--3	1,500,000	25%
--4	2,000,000	10%
--- 可获得奖励物品，有概率
--序号	物品	概率
--1	中福缘露	75%
--2	大福缘露	20%
--3	仙草露	5%

Include("\\script\\event\\springfestival08\\luckplanting\\treehead.lua")
--Include("\\script\\event\\springfestival08\\luckplanting\\head.lua")
--Include("\\script\\event\\springfestival08\\lib\\addaward.lua")
Include("\\script\\lib\\awardtemplet.lua")
function isTree0801Master(nNpcIdx, ntask)

	
	local nMaster = GetNpcParam(nNpcIdx, PRM_TREE_0801_PLAYID);
	local nGameTime = GetNpcParam(nNpcIdx, PRM_TREE_0801_GAMETIME);
	
	if (nMaster < 0) then
		nMaster = nMaster + 4294967296;	-- id+2^32
	end;
	if (FileName2Id(GetName()) == nMaster and GetRoleCreateTimeData() == nGameTime) then
		return 1;
	end;
	return nil
end;

function main()	--对话入口
	local nNpcIdx = GetLastDiagNpc();
	
	if (isTree0801Master(nNpcIdx)) then
		local nEvent = GetNpcParam(nNpcIdx, PRM_TREE_0801_EVENT);
		if nEvent == 1 then
			Msg2Player("Cây con đang lớn.")
		elseif nEvent == 2 then
			Msg2Player("Cây đang đâm chồi nảy lộc.")
		elseif nEvent == 3 then
			Msg2Player("Cây bắt đầu ra hoa.")
		elseif nEvent == 4 then
			Msg2Player("Thật hay quá,hoa thơm ngào ngạt, các vị đại hiệp đừng nóng lòng rất nhanh sẽ nhận được phần thưởng.")
		elseif nEvent == 5 then
			Msg2Player("Đáp tạ sự chăm chỉ vun trồng, xin nhận phần thưởng này.")
			SetNpcParam(nNpcIdx, PRM_TREE_0801_EVENT, 6);
			luckplanting_0801_GiveAward()
		elseif nEvent == 6 then
			Msg2Player("Cây này ta đã nhận phần thưởng, nhấp chọn không có tác dụng gì! Sau kỳ vậy kà?")
		end
	else
		Msg2Player("Cây này không phải bạn trồng.")
	end;
end;

function OnTimer(nNpcIdx, nTimeOut)
	if (nTimeOut == nil or nTimeOut > 0 ) then
		DelNpc(nNpcIdx)
		return 0;
	end;
	local nPlayerId = GetNpcParam(nNpcIdx, PRM_TREE_0801_PLAYID);
	if (nPlayerId < 0) then
		nPlayerId = nPlayerId + 4294967296;	-- id+2^32
	end;
	
	local nEvent = GetNpcParam(nNpcIdx, PRM_TREE_0801_EVENT);
	if nEvent >= 5 then		
		if nEvent == 5 then			
			local strOwnerName = gsub(GetNpcName(nNpcIdx), "Cây của ", "")
			local nOwnerIndex = SearchPlayer(strOwnerName)
			local nOldPlayer = PlayerIndex
			if nOwnerIndex > 0 then
				PlayerIndex = nOwnerIndex
			end
			local nPosX, nPosY = GetNpcPos(nNpcIdx)
			tbLog:PlayerActionLog("EventUomMamMayMan","CayBienMat", "ChuaThuHoach", SubWorld, nPosX, nPosY)
			PlayerIndex = nOldPlayer
		end
		DelNpc(nNpcIdx)
		return
	end
	
	
	local nGameTime = GetNpcParam(nNpcIdx, PRM_TREE_0801_GAMETIME);
	
	local nX, nY = GetNpcPos(nNpcIdx);	--树坐标
	local szName = GetNpcName(nNpcIdx);
	if plantTree_0801(nEvent+1, SubWorld, nX, nY, szName, nPlayerId, nGameTime) == 0 then
		SetNpcTimer(nNpcIdx, 18);
	else
		DelNpc(nNpcIdx)
	end
end;

function luckplanting_0801_GiveAward()
	local tbAward = 
		{
			{szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=1,nRate=0.4},
			{szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=1,nRate=0.4},
			{szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=1,nRate=0.4},
			{szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=1,nRate=0.4},
			{szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=1,nRate=0.4},
			{szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=1,nRate=0.4},
			{szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=1,nRate=0.4},
			{szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nCount=1,nRate=0.01},
			{szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nCount=1,nRate=0.01},
			{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,nRate=0.01},
			{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1,nRate=0.01},
			{szName="Huyền Viên Lệnh",tbProp={6,1,2351,1,0,0},nCount=1,nRate=1},
			{szName = "Điểm Kinh Nghiệm", nExp=6000000,nRate=31.86},
			{szName = "Điểm Kinh Nghiệm", nExp=8000000,nRate=25},
			{szName = "Điểm Kinh Nghiệm", nExp=10000000,nRate=10},
			{szName = "Điểm Kinh Nghiệm", nExp=15000000,nRate=5},
			{szName = "Điểm Kinh Nghiệm", nExp=20000000,nRate=3},
			{szName = "Điểm Kinh Nghiệm", nExp=30000000,nRate=2},
			{szName = "Điểm Kinh Nghiệm", nExp=50000000,nRate=1},
			{szName="Cẩm nang thay đổi trời đất",tbProp={6,1,1781,1,0,0},nCount=1,nRate=15,tbParam={60}},
			{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3209},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=10080,},
			{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3210},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=10080,},
			{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3211},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=10080,},
			{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3219},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=10080,},
			{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3220},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=10080,},
			{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3221},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=10080,},
			{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200},
			{szName="Bắc Đẩu truyền công thuật",tbProp={6,1,1672,1,0,0},nCount=1,nRate=1},
		}
	tbAwardTemplet:Give(tbAward, 1, {"EventUomMamMayMan", "ThuHoach"})
end