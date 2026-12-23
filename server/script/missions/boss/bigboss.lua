Include("\\script\\lib\\objbuffer_head.lua")
Include("\\script\\lib\\sharedata.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
--Fix bug missing lib - modified by DinhHQ - 20110425
Include("\\script\\lib\\droptemplet.lua")
IncludeLib("LEAGUE")

BigBoss = {}

BigBoss.TSK_PLAYER_BOSSKILLED = 2598; -- 玩家击杀BOSS数量统计
BigBoss.TSK_BIGBOSS_REWARD = 2661; -- 记录玩家当天是否领奖和领奖类型 日期 | 获得闯关翻倍 | 获得宋金翻倍 |获得经验翻倍奖励 | 是否领奖
BigBoss.CAN_GET_REWARD_BIT = 1;
BigBoss.EXP_REWARD_BIT = 2;
BigBoss.SONGJIN_REWARD_BIT = 3;
BigBoss.CHUANGGUAN_REWARD_BIT = 4;

BigBoss.tbKillRecord = {};
BigBoss.IsBigBossDead = 0;
BigBoss.CallBackParam = {}

BigBoss.tbGlobalReward = 
{
	{szName="Hôm nay trận Tống Kim 21:00, điểm tích lũy sẽ được nhân đôi", nRate=25, pFun=function() PlayerFunLib:SetTaskBit(BigBoss.TSK_BIGBOSS_REWARD, BigBoss.SONGJIN_REWARD_BIT, 1); Msg2Player(format("Đại hiệp nhận được phần thưởng <color=yellow>%s<color>","Hôm nay trận Tống Kim 21:00, điểm tích lũy sẽ được nhân đôi"))end},
	{szName="Hôm nay vượt ải đợt 21:00, điểm kinh nghiệm sẽ được nhân đôi", nRate=25, pFun=function() PlayerFunLib:SetTaskBit(BigBoss.TSK_BIGBOSS_REWARD, BigBoss.CHUANGGUAN_REWARD_BIT, 1); Msg2Player(format("Đại hiệp nhận được phần thưởng <color=yellow>%s<color>","Hôm nay vượt ải đợt 21:00, điểm kinh nghiệm sẽ được nhân đôi"))end},
	{szName="Nhân đôi kinh nghiệm khi đánh quái trong 1 giờ", nRate=25, pFun=function() AddSkillState(967, 1, 1, 64800); PlayerFunLib:SetTaskBit(BigBoss.TSK_BIGBOSS_REWARD, BigBoss.EXP_REWARD_BIT, 1); Msg2Player(format("Đại hiệp nhận được phần thưởng <color=yellow>%s<color>","Nhân đôi kinh nghiệm khi đánh quái trong 1 giờ"))end},
	{nExp = 10000000, nRate=25},
}

BigBoss.tbKillerReward = 
{
	{tbProp = {6,1,2127,1,0,0}, nCount=1, nExpiredTime=43200},
	{tbProp = {4,239,1,1,0,0}, nCount=10},
	{tbProp = {4,238,1,1,0,0}, nCount=10},
	{tbProp = {4,240,1,1,0,0}, nCount=10},
	{tbProp = {4,353,1,1,0,0}, nCount=20},
	{tbProp = {0,11,450,1,0,0}, nCount=1, nExpiredTime=10080},
	{tbProp = {6,1,907,1,0,0}, nCount=8, nExpiredTime=10080},
	{tbProp = {6,1,1075,1,0,0}, nCount=8},
	{tbProp = {6,1,2126,1,0,0}, nCount=1, nExpiredTime=10080},
}

BigBoss.tbNormalDrop = 
{
	{tbProp={6,1,2566,1,0,0}, nCount=200 },
	-- {tbProp = {6,1,1075,1,0,0}, nCount=3},
	-- {tbProp = {4,239,1,1,0,0}, nCount=20},
	-- {tbProp = {4,238,1,1,0,0}, nCount=20},
	-- {tbProp = {4,240,1,1,0,0}, nCount=20},
	-- {tbProp = {4,353,1,1,0,0}, nCount=20},
	-- {tbProp = {6,1,1672,1,0,0}, nCount=10},
	-- {tbProp = {0,11,450,1,0,0}, nCount=1, nExpiredTime=10080},
	-- {tbProp = {6,1,2115,1,0,0}, nCount=10},
	-- {tbProp = {6,1,2117,1,0,0}, nCount=10},
	-- {tbProp = {6,0,6,1,0,0}, nCount=20},
	-- {tbProp = {6,0,3,1,0,0}, nCount=20},
	-- {tbProp = {6,1,71,1,0,0}, nCount=20},
	-- {tbProp = {6,1,1765,1,0,0}, nCount=10},
	-- {tbProp = {6,1,26,1,0,0}, nCount=10},
	-- {tbProp = {6,1,22,1,0,0}, nCount=10},
}

--DC phần thưởng boss Độc Cô - Modified By DinhHQ - 20111010
BigBoss.tbVngNewDropItem = {
	[1] = {
		[1]={{szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=1,nRate=13},},
		[2]={{szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=1,nRate=13},},
		[3]={{szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=1,nRate=13},},
		[4]={{szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=1,nRate=13},},
		[5]={{szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=1,nRate=13},},
		[6]={{szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=1,nRate=13},},
		[7]={{szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=1,nRate=13},},
		[8]={{szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nCount=1,nRate=8},},
		[9]={{szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nCount=1,nRate=8},},
		[10]={{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,nRate=8},},
		[11]={{szName="Tử Mãng Lệnh",tbProp={6,1,4871,1,0,0},nCount=1,nRate=10},},
		[12]={{szName="Chìa Khóa Như ý",tbProp={6,1,2744,1,0,0},nCount=1,nRate=30},},
		[13]={{szName="Phi tốc hoàn lễ bao",tbProp={6,1,2520,1,0,0},nCount=1,nRate=60},},
		[14]={{szName="Đại lực hoàn lễ bao",tbProp={6,1,2517,1,0,0},nCount=1,nRate=60},},
		[15]={{szName="Thanh Câu Lệnh",tbProp={6,1,4867,1,0,0},nCount=1,nRate=15},},
		[16]={{szName="Vân Lộc Lệnh",tbProp={6,1,4868,1,0,0},nCount=1,nRate=20},},
		[17]={{szName="Tử Thủy Tinh",tbProp={4,239,1,1,0,0},nCount=1,nRate=80},},
		[18]={{szName="Lam Thủy Tinh",tbProp={4,238,1,1,0,0},nCount=1,nRate=80},},
		[19]={{szName="Lục Thủy Tinh",tbProp={4,240,1,1,0,0},nCount=1,nRate=80},},
		[20]={{szName="Tinh Hồng Bảo Thạch",tbProp={4,353,1,1,0,0},nCount=1,nRate=80},},
		[21]={{szName="Thiết La Hán",tbProp={6,1,23,1,0,0},nCount=2,nRate=80},},
		[22]={{szName="Tiên Thảo Lộ đặc biệt",tbProp={6,1,1181,1,0,0},nCount=1,nRate=30},},
		[23]={{szName="Hỗn Nguyên Linh Lộ",tbProp={6,1,2312,1,0,0},nCount=1,nRate=25},},
		[24]={{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3209},nCount=1,nRate=20,nQuality = 1,nExpiredTime=20160,},},
		[25]={{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3219},nCount=1,nRate=20,nQuality = 1,nExpiredTime=20160,},},
	},
	[2] = {
		{szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=1,nRate=12},
		{szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=1,nRate=13},
		{szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=1,nRate=14},
		{szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=1,nRate=12},		
		{szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=1,nRate=12},		
		{szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=1,nRate=13},
		{szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=1,nRate=11},
		{szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nCount=1,nRate=5},
		{szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nCount=1,nRate=5},
		{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,nRate=3},
	},	
	[3] = {
		{szName="Thiên Linh Đơn",tbProp={6,1,3022,1,0,0},nCount = 30, nExpiredTime = 7 * 24 * 60},
	},
}

BigBoss.tbVngNewDropEquip = 
{
	{szName="Tử Mãng Vô Tương Châu Liên",tbProp={0,1825},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Tứ Không Phật Châu",tbProp={0,1835},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Thanh Tịnh Hạng Liên",tbProp={0,1845},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Sùng Minh Liên",tbProp={0,1855},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Định Hải Hạng Liên",tbProp={0,1865},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Tuyên Uy Hạng Liên",tbProp={0,1875},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Xuất Trần Châu Liên",tbProp={0,1885},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Mộc Tuyết Châu Liên",tbProp={0,1895},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Thanh Sương Châu Liên",tbProp={0,1905},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Thế Hương Châu Liên",tbProp={0,1915},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Thực Cốt Hạng Liên",tbProp={0,1925},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Xuyên Tâm Hạng Liên",tbProp={0,1935},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Lang Nha Hạng Liên",tbProp={0,1945},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Thanh Vụ Hạng Liên",tbProp={0,1955},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Phong Sương Hạng Liên",tbProp={0,1965},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Mật Vân Hạng Liên",tbProp={0,1975},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Hỏa Vân Hạng Liên",tbProp={0,1985},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Dung Kim Hạng Khuyên",tbProp={0,1995},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Liêu Nguyên Hạng Liên",tbProp={0,2005},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Chân Viên Phù",tbProp={0,2015},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Chân Vũ Phù",tbProp={0,2025},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Đoạn Thủy Hạng Liên",tbProp={0,2035},nCount=1,nRate=0.1,nQuality = 1,},
	{szName="Tử Mãng Trích Tinh Phù",tbProp={0,2045},nCount=1,nRate=0.09,nQuality = 1,},
	{szName="Tử Mãng Vô Tương Thượng Giới",tbProp={0,1827},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Tứ Không Thượng Giới",tbProp={0,1837},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thanh Tịnh Thượng Giới",tbProp={0,1847},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Sùng Minh Thượng Giới",tbProp={0,1857},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Định Hải Thượng Giới",tbProp={0,1867},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Tuyên Uy Thượng Giới",tbProp={0,1877},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Xuất Trần Thượng Giới",tbProp={0,1887},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Mộc Tuyết Thượng Giới",tbProp={0,1897},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thanh Sương Thượng Giới",tbProp={0,1907},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thế Hương Thượng Giới",tbProp={0,1917},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thực Cốt Thượng Giới",tbProp={0,1927},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Xuyên Tâm Thượng Giới",tbProp={0,1937},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Lang Nha Thượng Giới",tbProp={0,1947},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thanh Vụ Thượng Giới",tbProp={0,1957},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Phong Sương Thượng Giới",tbProp={0,1967},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Mật Vân Thượng Giới",tbProp={0,1977},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Hỏa Vân Thượng Giới",tbProp={0,1987},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Dung Kim Thượng Giới",tbProp={0,1997},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Liêu Nguyên Thượng Giới",tbProp={0,2007},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Chân Viên Thượng Giới",tbProp={0,2017},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Chân Vũ Thượng Giới",tbProp={0,2027},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Đoạn Thủy Thượng Giới",tbProp={0,2037},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Trích Tinh Thượng Giới",tbProp={0,2047},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Vô Tương Hạ Giới",tbProp={0,1834},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Tứ Không Hạ Giới",tbProp={0,1844},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thanh Tịnh Hạ Giới",tbProp={0,1854},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Sùng Minh Hạ Giới",tbProp={0,1864},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Định Hải Hạ Giới",tbProp={0,1874},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Tuyên Uy Hạ Giới",tbProp={0,1884},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Xuất Trần Hạ Giới",tbProp={0,1894},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Mộc Tuyết Hạ Giới",tbProp={0,1904},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thanh Sương Hạ Giới",tbProp={0,1914},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thế Hương Hạ Giới",tbProp={0,1924},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thực Cốt Hạ Giới",tbProp={0,1934},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Xuyên Tâm Hạ Giới",tbProp={0,1944},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Lang Nha Hạ Giới",tbProp={0,1954},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Thanh Vụ Hạ Giới",tbProp={0,1964},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Phong Sương Hạ Giới",tbProp={0,1974},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Mật Vân Hạ Giới",tbProp={0,1984},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Hỏa Vân Hạ Giới",tbProp={0,1994},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Dung Kim Hạ Giới",tbProp={0,2004},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Liêu Nguyên Hạ Giới",tbProp={0,2014},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Chân Viên Hạ Giới",tbProp={0,2024},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Chân Vũ Hạ Giới",tbProp={0,2034},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Đoạn Thủy Hạ Giới",tbProp={0,2044},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Trích Tinh Hạ Giới",tbProp={0,2054},nCount=1,nRate=0.075,nQuality = 1,},
	{szName="Tử Mãng Vô Tương Triền Thủ",tbProp={0,1831},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Tứ Không Tăng Côn",tbProp={0,1841},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Thanh Tịnh Giới Đao",tbProp={0,1851},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Sùng Minh Chùy",tbProp={0,1861},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Định Hải Thương",tbProp={0,1871},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Tuyên Uy Bảo Đao",tbProp={0,1881},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Xuất Trần Kiếm",tbProp={0,1891},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Mộc Tuyết Triền Thủ",tbProp={0,1901},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Thanh Sương Đao",tbProp={0,1911},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Thế Hương Uyên Ương Đao",tbProp={0,1921},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Thực Cốt Triền Thủ",tbProp={0,1931},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Xuyên Tâm Đao",tbProp={0,1941},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Lang Nha Phi Đao",tbProp={0,1951},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Thanh Vụ Tụ Tiễn",tbProp={0,1961},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Phong Sương Tiêu",tbProp={0,1971},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Mật Vân Triền Thủ",tbProp={0,1981},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Hỏa Vân Trượng",tbProp={0,1991},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Dung Kim Thương",tbProp={0,2001},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Liêu Nguyên Đao",tbProp={0,2011},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Chân Viên Kiếm",tbProp={0,2021},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Chân Vũ Kiếm",tbProp={0,2031},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Đoạn Thủy Đao",tbProp={0,2041},nCount=1,nRate=0.05,nQuality = 1,},
	{szName="Tử Mãng Trích Tinh Kiếm",tbProp={0,2051},nCount=1,nRate=0.05,nQuality = 1,},
}	


function AddKillRecord_CallBack(Param, ResultHandle)
	szName = BigBoss.CallBackParam[Param][1];
	nSecondes = BigBoss.CallBackParam[Param][2];
	BigBoss.CallBackParam[Param] = nil;
	if (OB_IsEmpty(ResultHandle) == 0) then
		BigBoss.tbKillRecord = ObjBuffer:PopObject(ResultHandle);
	end
	
	local nIdx = 0;
	
	local nIdx = 0;
	for i=1,getn(BigBoss.tbKillRecord) do
		if (BigBoss.tbKillRecord[i][2] > nSecondes) then
			nIdx = i;
			break;
		end
	end
	
	if (nIdx == 0) then
		nIdx = getn(BigBoss.tbKillRecord) + 1;
	end
	
	tinsert(BigBoss.tbKillRecord, nIdx, {szName, nSecondes});
	
	local nCount = 0;
	
	-- 保留最好成绩
	for i=1,getn(BigBoss.tbKillRecord) do
		if (BigBoss.tbKillRecord[i] and BigBoss.tbKillRecord[i][1] == szName) then
			nCount = nCount + 1;
			if (nCount > 1) then
				tremove(BigBoss.tbKillRecord, nIdx);
			end
		end
	end
	
	SaveShareData("FUNC_BIGBOSS_LADDER", 0, 0, BigBoss.tbKillRecord);
end

function BigBoss:AddKillRecord(szName, nSecondes)
	self.CallBackParam[getn(self.CallBackParam)+1] = {szName, nSecondes};
	
	LoadShareData("FUNC_BIGBOSS_LADDER", 0, 0, "AddKillRecord_CallBack", getn(self.CallBackParam));
end

function BigBoss:GetKillRecord(szCallBack, nParam)
	nParam = nParam or 0;
	LoadShareData("FUNC_BIGBOSS_LADDER", 0, 0, szCallBack, nParam);
end

function BigBoss:BigBossGlobalReward()
	self.CallBackParam[getn(self.CallBackParam) + 1] = PlayerIndex;
	RemoteExecute("\\script\\mission\\boss\\bigboss.lua", "IsBigBossDead", 0, "BigBossGlobalReward_CallBack", getn(self.CallBackParam));
end

function BigBossGlobalReward_CallBack(Param, ResultHandle)
	local Index = BigBoss.CallBackParam[Param]
	if (Index and Index > 0) then
		local OldPlayerIndex = PlayerIndex
		PlayerIndex = Index
		if (OB_IsEmpty(ResultHandle) == 0) then
			IsBigBossDead = ObjBuffer:PopObject(ResultHandle);
			if (IsBigBossDead == 1) then
				PlayerFunLib:AddTaskDaily(BigBoss.TSK_BIGBOSS_REWARD, 0);	-- 重置变量,以防意外
				if (PlayerFunLib:CheckTaskBit(BigBoss.TSK_BIGBOSS_REWARD, BigBoss.CAN_GET_REWARD_BIT, 1, "Hôm nay đại hiệp đã nhận thưởng rồi!") == 1) then
					PlayerFunLib:SetTaskBit(BigBoss.TSK_BIGBOSS_REWARD, BigBoss.CAN_GET_REWARD_BIT, 0);
					tbAwardTemplet:GiveAwardByList(BigBoss.tbGlobalReward, format("[%s] big boss global reward",date("%Y%m%d")));
				end
			else
				Talk(1, "", format("Hôm nay vẫn chưa đánh bại <color=red>%s<color>","Độc Cô Thiên Phong"));
			end
		end
		--
		PlayerIndex = OldPlayerIndex
		BigBoss.CallBackParam[Param] = nil
	end
end

function BigBoss:BigBossDeath(nNpcIndex)
	-- 记录时间
	local nTime = tonumber(GetLocalDate("%H%M%S"))-194500; -- 死亡时间 - 召唤时间
	
	-- 给最高伤害的人或队伍奖励
	local nTeamSize = GetTeamSize();
	local szName;
	
	if (nTeamSize > 1) then
		for i=1,nTeamSize do
			if(doFunByPlayer(GetTeamMember(i), IsCaptain)==1)then
				szName = doFunByPlayer(GetTeamMember(i), GetName);
			end
			doFunByPlayer(GetTeamMember(i), PlayerFunLib.AddExp, PlayerFunLib, 100000000, 0, format("%s phần thưởng","Phần thưởng kinh nghiệm cho người có công kích mạnh nhất vào Độc Cô Thiên Phong"));
		end
	else -- 一个人
		szName = GetName();
		PlayerFunLib:AddExp(100000000, 0, format("%s phần thưởng","Phần thưởng kinh nghiệm cho người có công kích mạnh nhất vào Độc Cô Thiên Phong"));
	end
	
	local tbRoundPlayer, nCount = GetNpcAroundPlayerList(nNpcIndex, 20);
	
	for i=1,nCount do
		doFunByPlayer(tbRoundPlayer[i], PlayerFunLib.AddExp, PlayerFunLib, 50000000, 0, format("%s phần thưởng","Phần thưởng kinh nghiệm cho người đứng gần khi đả bại Độc Cô Thiên Phong"));
	end
	
	--tbDropTemplet:GiveAwardByList(nNpcIndex, PlayerIndex, self.tbKillerReward, format("%s rớt","Độc Cô Thiên Phong"), 1);
	
	tbDropTemplet:GiveAwardByList(nNpcIndex, -1, self.tbNormalDrop, format("%s rớt","Độc Cô Thiên Phong"), 1);
	
	--DC Phần thưởng - Modified By DinhHQ - 20111010
	--item
	tbDropTemplet:GiveAwardByList(nNpcIndex, PlayerIndex, self.tbVngNewDropItem, format("%s rớt","Độc Cô Thiên Phong"), 1);
	--trang bị
	-- tbDropTemplet:GiveAwardByList(nNpcIndex, PlayerIndex, self.tbVngNewDropEquip, format("%s rớt","Độc Cô Thiên Phong"), 1);
	
	-- BOSS击杀统计
	local nCount = GetTask(self.TSK_PLAYER_BOSSKILLED);
	nCount = nCount + 1;
	SetTask(self.TSK_PLAYER_BOSSKILLED, nCount);
	
	-- BIGBOSS死亡
	local Handle = OB_Create()
	if (Handle > 0) then
		ObjBuffer:PushObject(Handle, 1)
		RemoteExecute("\\script\\mission\\boss\\bigboss.lua", "SetBigBossDead", Handle);
		OB_Release(Handle)
	end
	
	local szNews = format("Tổ đội <color=yellow>%s<color> đã tiêu diệt thành công  <color=yellow>Độc Cô Thiên Phong<color>, hãy nhanh chóng đến lễ quan nhận thưởng!",szName);
	AddGlobalNews(szNews);
	LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szNews , "", "");
	
	self:AddKillRecord(szName, nTime);
end

function BigBoss:RemoveSongJinBonus()
	PlayerFunLib:AddTaskDaily(self.TSK_BIGBOSS_REWARD, 0);	-- 重置变量,以防意外
	PlayerFunLib:SetTaskBit(self.TSK_BIGBOSS_REWARD, self.SONGJIN_REWARD_BIT, 0);
end

function BigBoss:RemoveChuangGuanBonus()
	PlayerFunLib:AddTaskDaily(self.TSK_BIGBOSS_REWARD, 0);	-- 重置变量,以防意外
	PlayerFunLib:SetTaskBit(self.TSK_BIGBOSS_REWARD, self.CHUANGGUAN_REWARD_BIT, 0);
end

function BigBoss:AddSongJinPoint(nBasePoint)
	PlayerFunLib:AddTaskDaily(self.TSK_BIGBOSS_REWARD, 0);	-- 重置变量,以防意外
	local nType = GetBit(PlayerFunLib:GetActivityTask(self.TSK_BIGBOSS_REWARD), self.SONGJIN_REWARD_BIT);
	if (nType == 1) then
		local nHour = tonumber(GetLocalDate("%H"));
		if (nHour <= 22) then -- 21点的宋金22:30结束
			nBasePoint = nBasePoint * 2;
		end
		
	end
	--Lunar new year 2011 - Bobus award - Modified By DinhHQ - 20120103
	local nNowDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	if nNowDate >= 201201200000 and nNowDate < 201201252400 and nType ~= 1 then
		nBasePoint = nBasePoint * 2;
	end
	return nBasePoint;
end

function BigBoss:AddChuangGuanPoint(nBasePoint)
	PlayerFunLib:AddTaskDaily(self.TSK_BIGBOSS_REWARD, 0);	-- 重置变量,以防意外
	local nType = GetBit(PlayerFunLib:GetActivityTask(self.TSK_BIGBOSS_REWARD), self.CHUANGGUAN_REWARD_BIT);
	if (nType == 1) then
		nBasePoint = nBasePoint * 2;
	end
	--Lunar new year 2011 - Bobus award - Modified By DinhHQ - 20120103
	local nNowDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	if nNowDate >= 201201200000 and nNowDate < 201201252400 and nType ~= 1 then
		nBasePoint = nBasePoint * 2;
	end
	return nBasePoint;
end

function BigBoss:MakeAllPlayerCanGetReward()
	local nIdx = GetFirstPlayerAtServer();
	while(nIdx > 0) do
		doFunByPlayer(nIdx, PlayerFunLib.AddTaskDaily, PlayerFunLib, self.TSK_BIGBOSS_REWARD, 0);
		doFunByPlayer(nIdx, PlayerFunLib.SetTaskBit, PlayerFunLib, self.TSK_BIGBOSS_REWARD, self.CAN_GET_REWARD_BIT, 1);
		nIdx = GetNextPlayerAtServer();
	end
end