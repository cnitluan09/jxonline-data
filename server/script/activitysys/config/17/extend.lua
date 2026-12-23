Include("\\script\\activitysys\\config\\17\\config.lua")
Include("\\script\\activitysys\\config\\17\\head.lua")

function pActivity:Jiluxiaohao_yesou()
	AddStatData("baoxiangxiaohao_kaiyesouxiangzi", 1)	--数据埋点第一期
end

function pActivity:Jiluxiaohao_chengzhan()
	AddStatData("baoxiangxiaohao_kaichengzhanlibao", 1)	--数据埋点第一期
end

function pActivity:Jiluxiaohao_zhizun()
	AddStatData("baoxiangxiaohao_kaizhizunmibao", 1)	--数据埋点第一期
end

function pActivity:Jiluxiaohao_shuizexiangzi()
	AddStatData("baoxiangxiaohao_kaishuizeixiangzi", 1)	--数据埋点第一期
end

--Điều chỉnh phần thưởng rơi ra từ boss thuỷ tặc đại đầu lĩnh - Modified By DinhHQ - 20120523
function pActivity:VnFFBigBossDrop(nNpcIndex)
	tbVnFFBigBossDrop = {
		--[1]={{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=1},},
		--[2]={{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=1},},
		--[3]={{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=1},},
		--[4]={{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=1},},
		--[5]={{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=1},},
		--[6]={{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=1},},
		--[7]={{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=1},},
		--[8]={{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=1},},
		--[9]={{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=1},},
		--[10]={{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=0.5},},
		--[11]={{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=0.2},},
		--[12]={{szName="Bảo Rương Kim Ô Khôi",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={2,0,0,0,0,0}, nRate=0.5},},
		--[13]={{szName="Bảo Rương Kim Ô Thượng Giới",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={3,0,0,0,0,0},nRate=0.3},},
		--[14]={{szName="Bảo Rương Kim Ô Hài",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={8,0,0,0,0,0},nRate=0.5},},
		--[15]={{szName="Bảo Rương Kim Ô Yêu Đái",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={5,0,0,0,0,0},nRate=0.5},},
		--[16]={{szName="Bảo Rương Kim Ô Hộ Uyển",tbProp={6,1,30190,1,0,0},nCount=1,tbParam={4,0,0,0,0,0},nRate=0.5},},
		--[17]={{szName="Đồ Phổ Bạch Hổ Khôi",tbProp={6,1,3173,1,0,0},nCount=1,nRate=0.15},},
		--[18]={{szName="Đồ Phổ Bạch Hổ Y",tbProp={6,1,3174,1,0,0},nCount=1,nRate=0.15},},
		--[19]={{szName="Đồ Phổ Bạch Hổ Hài",tbProp={6,1,3175,1,0,0},nCount=1,nRate=0.15},},
		--[20]={{szName="Đồ Phổ Bạch Hổ Yêu Đái",tbProp={6,1,3176,1,0,0},nCount=1,nRate=0.15},},
		--[21]={{szName="Đồ Phổ Bạch Hổ Hộ Uyển",tbProp={6,1,3177,1,0,0},nCount=1,nRate=0.15},},
		--[22]={{szName="Đồ Phổ Bạch Hổ Hạng Liên",tbProp={6,1,3178,1,0,0},nCount=1,nRate=0.15},},
		--[23]={{szName="Đồ Phổ Bạch Hổ Bội",tbProp={6,1,3179,1,0,0},nCount=1,nRate=0.15},},
		--[24]={{szName="Đồ Phổ Bạch Hổ Thượng Giới",tbProp={6,1,3180,1,0,0},nCount=1,nRate=0.08},},
		--[25]={{szName="Bạch Hổ Đồ Phổ Hạ Giới",tbProp={6,1,3181,1,0,0},nCount=1,nRate=0.08},},
		--[26]={{szName="Đồ Phổ Bạch Hổ Vũ Khí",tbProp={6,1,3182,1,0,0},nCount=1,nRate=0.05},},
		--[27]={{szName="Bạch Hổ Lệnh",tbProp={6,1,2357,1,0,0},nCount=1,nRate=0.05},},
		--[28]={{szName="Long Huyết Hoàn",tbProp={6,1,2117,1,0,0},nCount=1,nRate=3,nExpiredTime=20160},},
		[1]={{szName="Sát Thủ Giản lễ hộp",tbProp={6,1,2339,1,0,0},nCount=1,nRate=5,nExpiredTime=10080},},
		[2]={{szName="Đại lực hoàn lễ bao",tbProp={6,1,2517,1,0,0},nCount=1,nRate=8,nExpiredTime=20160},},
		[3]={{szName="Tiên Thảo Lộ Đặc Biệt",tbProp={6,1,1181,1,0,0},nCount=1,nRate=1,nExpiredTime=10080},},
	}	
	tbDropTemplet:GiveAwardByList(nNpcIndex, PlayerIndex, tbVnFFBigBossDrop, "Phần thưởng tiêu diệt Thủy Tặc Đại Đầu Lĩnh", 1)
end

function pActivity:VnUsePirateBox(nItemIdx)
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\activitysys\\config\\17\\vnshuizeibaoxiang.lua", "VnPirateBox_main", nItemIdx)
	return nil
end