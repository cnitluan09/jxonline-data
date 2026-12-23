--赏善使
--hehongpeng 2004-12-27
Include("\\script\\global\\shangchenghead.lua")

CityData = {0, 0, 0, 0, 0, 0, 0};

function main()
	if (nil) then
		Say("Chức năng vẫn chưa Mở ra", 0)
		return
	end
	--读取存盘文件，保证只读取一次
	loadsavevalue()
	
	local aryszContent = 
	{
		"<#> Thưởng Thiện Sứ: Ta là sứ giả phụ trách Thưởng Thiện Lệnh, có thể giúp gì cho ngươi?",
		"<#> Giao Thưởng Thiện Lệnh/onsubmit",
		"<#> Nhận phần thưởng/ontakeprize",
		"<#> Tìm hiểu công trạng các thành bang hội mình chiếm lĩnh được/onchecknum",
		"<#> Tìm hiểu hoạt động lần này/onhelp",
		"<#> Nhân tiện ghé qua thôi/oncancel",
	}
	
	Say(aryszContent[1], 5, aryszContent[2], aryszContent[3], aryszContent[4], aryszContent[5], aryszContent[6]);
end 

--得到一个玩家所在帮会占领的城市,返回索引值
function gettongownercity()
	--得到玩家帮会名称
	local strTongName = GetTongName()
	if (strTongName == nil or strTongName == "") then
		return 0
	end

	--分别得到七大城市的帮会名称与玩家帮会名称对比
	local strCityTongName

	for nCityID=1, 7 do
		strCityTongName = GetCityOwner(nCityID)
		if (strCityTongName ~= "") then 
			if (strCityTongName == strTongName) then
				return nCityID
			end
		end
	end
	
	--表示玩家所在的帮会没有占领城市
	return 0
end

--某一城市的赏善令增加到开始奖赏的数量
function beginadward(nCityIndex)
	--首先清空所有城市累计的赏善令
	for i=1, 7 do
		SetGlbValue(arraycitytoglobalvalue[i], 0)
	end
	
	--清空所有累计数据
	for i=1, 7 do
		CityData[i] = 0
	end
	
	local strTongName = GetCityOwner(nCityIndex)
	--存储要奖励的城市索引
	SetGlbValue(AEXP_GLOBAL_ADWARD_CITY, nCityIndex)

	--设置奖励的最后期限
	--存储时间变量(系统的时间)
	local nEnddate = GetCurrentTime() + AEXP_ADWARD_HOURNUM * 60 * 60
	SetGlbValue(AEXP_GLOBAL_ENDDATE, nEnddate)
	
	--进行存盘
	savevalue()
		
	--增加世界显示消息
	AddGlobalCountNews("Bang hội"..strTongName.."Đạt được công trạng chiếm lĩnh thành sẽ nhận được phần thưởng, mời các bang chúng trong bang đến Dương Châu gặp Thưởng Thiện Sứ để nhận phần thưởng, kỳ hạn lãnh thưởng là "..AEXP_ADWARD_HOURNUM.."giờ, qua giờ thì không còn công hiệu. Tất cả công trạng các thành thị đều biến mất", 1)
end

function onsubmit()
	--判断占领城市的帮会
	local nCityIndex = gettongownercity()
	if (nCityIndex < 1) then
		Say("<#> Bạn chưa gia nhập bang hội hoặc bang hội của bạn chưa chiếm lĩnh được thành thị, không thể nhận Thưởng Thiện Lệnh.", 0)
		return
	end
	
	--打开给与界面
	local nNum = GetGlbValue(arraycitytoglobalvalue[nCityIndex])
	GiveItemUI( "Giao Thưởng Thiện Lệnh", "Thưởng Thiện Lệnh có thể gia tăng công trạng chiếm lĩnh thành của bang hội, khi điểm tích lũy công trạng đến một mức nào đó, tất cả bang chúng trong bang hội đều nhận được phần thưởng, bang phái của  bạn đang chiếm lĩnh thành thị là<color=read>"..arraycityindextoname[nCityIndex].."<color>, công trạng là:<color=read>"..nNum.."<color>", "onsubmitconfirm", "oncancel" );
end

-- 获取可获得奖励的令牌数目
function GetMaxCardCount()
	local count = GetTongMemberCount()
	if (count == 0) then
		return 999999999
	end
	if (count > 1500) then	-- (1500, +Ăị)
		return 49999
	elseif (count > 900) then	-- (900, 1500]
		return 39999
	elseif (count > 600) then	-- (600, 900]
		return 29999
	elseif (count > 300) then	-- (300, 600]
		return 19999
	else 						-- (0, 300]
		return 9999
	end
end

function onsubmitconfirm(nCount)
	if (nCount < 1) then
		Msg2Player("Ngươi chưa giao Thưởng Thiện Lệnh")
		return
	end
	
	--判断本帮会占领的城市
	local nCityIndex = gettongownercity();
	if (nCityIndex < 1) then
		Say("Bạn chưa gia nhập bang hội hoặc bang hội của bạn chưa chiếm lĩnh được thành thị, không thể nhận Thưởng Thiện Lệnh.", 0)
		return
	end
		
	--判断物品是否为赏善令
	for i = 1, nCount do
		local nItemIndex = GetGiveItemUnit(i)
		ItemGenre, DetailType, ParticularType = GetItemProp(nItemIndex)

		if (ItemGenre ~= AEXP_AWARDMEDIAL_NGENTYPE or
			DetailType ~= AEXP_AWARDMEDIAL_DETAILTYPE or
			ParticularType ~= AEXP_AWARDMEDIAL_PARTYPE) then
				Msg2Player("Hình như ngươi trên người ngươi có thứ không phải Thưởng Thiện Lệnh!")
				return 0			
		end
	end
	local nTotalNum = 0;
	--删除所有赏善令
	for i = 1, nCount do
		nItemIndex = GetGiveItemUnit( i )
		nTotalNum = nTotalNum + GetItemStackCount(nItemIndex)
		RemoveItemByIndex( nItemIndex )
	end
	
	local nNum = GetGlbValue(arraycitytoglobalvalue[nCityIndex])
	--if (nNum < 0) then
		--nNum = 0
	--end
	nNum = nNum + nTotalNum;
	SetGlbValue(arraycitytoglobalvalue[nCityIndex], nNum)
	SetTask(1074,1);
	
	local strTongName = GetCityOwner(nCityIndex)	
	if (nNum >= GetMaxCardCount()) then
		Msg2Player("Bang phái của các bạn chiếm lĩnh thành thị "..arraycityindextoname[nCityIndex].."nhận được phần thưởng,   mau nhanh lãnh thưởng đi!")
		WriteLog( "["..date("%Y-%m-%d %X").."] Bang hội:"..strTongName.."Thành thị "..arraycityindextoname[nCityIndex].."Nhận được phần thưởng."..GetAccount().."("..GetName()..") đã giao"..nTotalNum.."một Thưởng Thiện Lệnh (Current OnlineTime: "..GetGameTime().." sec)" );
		beginadward(nCityIndex)
	else
		CityData[nCityIndex] = CityData[nCityIndex] + nTotalNum
		if (CityData[nCityIndex] > AEXP_ADDMAX_SAVE) then
			CityData[nCityIndex] = 0			
			WriteLog( "["..date("%Y-%m-%d %X").."] Bang hội"..strTongName.."Thành thị "..arraycityindextoname[nCityIndex].."Vì "..GetAccount().."("..GetName()..") đã giao"..nTotalNum.."một Thưởng Thiện Lệnh,  số lượng là "..nNum.."(Current OnlineTime: "..GetGameTime().." sec)" );
			savevalue()			
		end
		Msg2Player("Công trạng bang hội của các bạn đã tăng lên"..nTotalNum..", trước mắt là:"..nNum);
	end 	
end

function ontakeprize()
	
	-- 判断玩家帮会所占城市的索引
	local nCityIndex = gettongownercity()	
	if (nCityIndex < 1 ) then
		Say("<#> Bạn chưa gia nhập bang hội hoặc bang hội bạn chưa chiếm lĩnh được thành thị, không thể nhận phần thưởng.", 0);
	 	return 0
	end
	 
	--判断玩家帮会所占城市是否获的奖励
	local nAdwardCityIndex = GetGlbValue(AEXP_GLOBAL_ADWARD_CITY)
	if (nAdwardCityIndex < 1) then
		Say("<#> Hiện tại không có thành thị nhận được phần thưởng, không thể nhận.", 0);
		return 0
	end
	
	if (nAdwardCityIndex ~= nCityIndex) then
		Say("<#> Bạn đang ở trong bang hội có công trạng chiếm lĩnh thành thị không đủ, không nhận được phần thưởng.", 0);
		return 0
	end
	 
	local nNow = GetCurrentTime()
	local nLastdate = GetGlbValue(AEXP_GLOBAL_ENDDATE);
	if (nNow > nLastdate) then
		Say("<#> Thời gian lãnh thưởng đã hết, không thể nhận được phần thưởng công trạng thành thị kỳ này.", 0);
		SetTask(1074,0);
		return 0
	end
	
	--判断玩家的入帮时间
	if (GetJoinTongTime() < AEXP_PLAYERTONG_LIMIT * 24 * 60) then
		Say("<#> Thời gian gia nhập bang phái của bạn chưa đủ<color=red>"..AEXP_PLAYERTONG_LIMIT.."<color>ngày, không thể nhận phần thưởng.", 0);
		return 0
	end
	
	--判断玩家最后一次的领奖日期
	local today = tonumber(date("%Y%m%d"))
	local nLastAdward = GetTask(AEXP_TASK_ADWARDDATE)
	if (today == nLastAdward) then
		Say("<#> Phần thưởng hôm nay bạn đã nhận, không thể nhận thêm một lần nữa!", 0);
		return 0
	end
	
	--如果所有条件都满足那么给与奖励
	if(GetTask(1074) ~= 1) then
		Say("<#> Bạn không giao nộp Thưởng Thiện Lệnh cho bang hội, không thể nhận được phần thưởng.",0);
		return 0
	end
	giveprize();
	return 1
end

--如果都成功那么，给玩家奖励
function giveprize()
	--奖励(仙草露的奖励)
	--随即形成奖励
	local iRand = random(1,1)
	if (iRand == 1) then
		local nExpRate = 0--GetNpcExpRate()
		if (nExpRate == nil) then
			nExpRate = 1
		end
		if (nExpRate <= 100) then
			AddSkillState(440, 1, 1, AEXP_ADWARD_TIME * FRAME2TIME * 60 * 60);
			SetTask(1074,0);
			Say("Chúc mừng! Bạn nhận được "..AEXP_ADWARD_TIME.."Phần thưởng tăng gấp đôi điểm kinh nghiệm trong một giờ ", 0)
		else
			Say("<#> Xin lỗi! Hiện tại không thể cho bạn điểm kinh nghiệm gấp bội.", 0)
			return 1
		end
	else
		--在这里添加别的奖励吧 	
	end
	
	--这段话放置到这里还是前面？
	--设置玩家最后领奖日期
	WriteLog( "["..date("%Y-%m-%d %X").."] công trạng thành thị được tính tới một giới hạn nào đó. Người chơi"..GetAccount().."("..GetName()..") đã nhận được phần thưởng (Current OnlineTime: "..GetGameTime().." sec)" );	
	
	-- 设置上次领奖的日期
	local today = tonumber(date("%Y%m%d"))
	SetTask(AEXP_TASK_ADWARDDATE, today)
end

function onchecknum()
	--得到玩家所在帮会占领城市的索引
	--如果小于1那么表示玩家的帮会没有占领城市
	local nCityIndex = gettongownercity()
	if (nCityIndex < 1 ) then
		Say("<#> Bạn chưa gia nhập bang hội hoặc bang hội bạn  chưa chiếm lĩnh được thành thị, không có điểm tích lũy công trạng thành thị.", 0);
		return 
	end
	
	--得到玩家帮会占领城市的赏善领数量
	local nNum = GetGlbValue(arraycitytoglobalvalue[nCityIndex])
	Say("<#> Bang hội các bạn chiếm lĩnh thành thị là<color=red>"..arraycityindextoname[nCityIndex].."<color>, công trạng thành thị là:<color=red>"..nNum.."<color>", 0);
end

function oncancel()
	return
end

function onhelp()
	Talk(2, "continuefun_help","<#> Hệ thống giới thiệu Thưởng Thiện Phạt ác: Nhân vật trên cấp 50 có thể đánh quái để nhận được Thưởng Thiện Lệnh và Phạt ác Lệnh. Thành viên của các bang phái chiếm lãnh các thành thị lớn có thể đến Dương Châu chỗ Thưởng Thiện Sứ [nữ] giao Thưởng Thiện Lệnh, giúp bang phái tính lũy công trạng tương ứng có được.", "Tất cả người chơi có thể đến Dương Châu chỗ Phạt ác Sứ [nam] sử dụng Phạt ác Lệnh trừng phạt 7 thành thị lớn. Mỗi khi người chơi giao một Phạt ác Lệnh cho bất cứ thành thị nào thì số lượng tích lũy Thưởng Thiện Lệnh thành thị đó giảm đi một cái.");
end

function continuefun_help()
	Talk(3, "", "Khi một thành thị nào đó mà có công trạng tích lũy tới một mức nào đó, bất cứ thành viên nào gia nhập hơn một ngày có giao nộp Thưởng Thiện Lệnh đều có thể trong thời gian quy định nhận được phần thưởng 4 giờ nhân đôi điểm kinh nghiệm, đồng thời số lượng Thưởng Thiện Lệnh của các thành thị khác trở về 0.","Chú ý: <color=red>Trong thời gian này không được sử dụng Tiên Thảo lộ, đồng thời một khi đã chết thì sẽ mất công hiệu nhân đôi điểm kinh nghiệm.<color> Trong thời gian lãnh thưởng nếu một thành thị nào có công trạng đạt đến điều kiện phát thưởng, thì bang phái mới nhất đó sẽ được nhận thưởng, những bang chúng trước trong bang cũ không thể nhận được bất cứ phần thưởng nào.", "Quan hệ quy mô bang hội và công trạng thành thị cần thiết: Nhân số<=300, công trạng 9999;300<nhân số<=600, công trạng 19999;600<nhân số<=900, công trạng 29999;900<nhân số<=1500, công trạng 39999;1500<nhân số, công trạng 49999.");
end