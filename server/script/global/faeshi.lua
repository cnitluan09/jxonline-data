--罚恶使
--hehongpeng 2004-12-27
Include("\\script\\global\\shangchenghead.lua")
--定义全局变量记录玩家要惩罚那个城市
nGlobalCityIndex = 0

CityData = {0, 0, 0, 0, 0, 0, 0};

function main()
	if (nil) then
		Say("Chức năng vẫn chưa Mở ra", 0)
	return end
	--读取存盘文件，保证只读取一次
	loadsavevalue()
	
	local aryszContent = 
	{
		"Ta là người trừng phạt kẻ ác, có thể giúp gì cho hịêp khách?",
		"Tìm hiểu công trạng các thành thị /onchecknum",
		"Trừng phạt bang hội chiếm lĩnh Phượng Tường /onpunish_fengxiang",
		"Trừng phạt bang hội chiếm lĩnh Thành Đô/onpunish_chengdu",
		"Trừng phạt bang hội chiếm lĩnh Đại Lý /onpunish_dali",
		"Trừng phạt bang hội chiếm lĩnh Biện Kinh/onpunish_bianjing",
		"Trừng phạt bang hội chiếm lĩnh Tương Dương/onpunish_xiangyang",	
		"Trừng phạt bang hội chiếm lĩnh Dương Châu/onpunish_yangzhou",
		"Trừng phạt bang hội chiếm lĩnh Lâm An/onpunish_linan",		
		"Nhân tiện ghé qua thôi/oncancel",
	}
	
	--可以不可以用数组来实现
	local aryCallBackFun = {
		"/onpunish_fengxiang",
		"/onpunish_chengdu",
		"/onpunish_dali",
		"/onpunish_bianjing",
		"/onpunish_xiangyang",
		"/onpunish_yangzhou",
		"/onpunish_linan"
	}
	local nNum
	for nCityIndex=1, 7 do
		strTongName = GetCityOwner(nCityIndex)
		if (strTongName == nil or strTongName == "") then
			aryszContent[nCityIndex + 2] = ""..arraycityindextoname[nCityIndex].." Không có bang hội chiếm lĩnh, không thể tiến hành trừng phạt/oncancel"
		else
			nNum = GetGlbValue(arraycitytoglobalvalue[nCityIndex])
			aryszContent[nCityIndex + 2] = "Trừng phạt bang hội "..strTongName.." chiếm lĩnh thành thị "..arraycityindextoname[nCityIndex].." (Công trạng thành thị: "..nNum..") "..aryCallBackFun[nCityIndex]
		end
	end	
	
	Say(aryszContent[1], 9,	aryszContent[2],aryszContent[3],aryszContent[4],aryszContent[5],aryszContent[6],aryszContent[7],aryszContent[8],aryszContent[9], aryszContent[10]);
end 

function onpunish()
	--根据地图索引惩罚
	if (nGlobalCityIndex < 1) then
		Say("Không có thành thị nào cần trừng phạt", 0)
	return end

	local strCityTongName = GetCityOwner(nGlobalCityIndex)
	if (strCityTongName == nil or strCityTongName == "" ) then
		Say("bang hội chiếm lĩnh <color=red>"..arraycityindextoname[nIndex].."<color> không ai chiếm lĩnh, không thể tiến hành trừng phạt", 0)
	return end

	local strCityTongName = GetCityOwner(nGlobalCityIndex)
	local nNum = GetGlbValue(arraycitytoglobalvalue[nGlobalCityIndex])
	--打开给与界面
	GiveItemUI( "Giao nộp Phạt ác Lệnh", "Trừng phạt thành thị "..arraycityindextoname[nGlobalCityIndex]..", bang hội chiếm lĩnh thành thị "..strCityTongName..", hiện tại công trạng của thành đó là: "..nNum, "onsubmitconfirm", "oncancel" )
end

function onconfirm(nIndex)
	local strCityTongName = GetCityOwner(nIndex)
	if (strCityTongName == nil or strCityTongName == "" ) then
		Say("bang hội chiếm lĩnh <color=red>"..arraycityindextoname[nIndex].."<color> không ai chiếm lĩnh, không thể tiến hành trừng phạt", 0)
		return
	end

	--给全局变量赋值
	nGlobalCityIndex = nIndex	
	strMsg={	
		"Bang hội chiếm lĩnh <color=red>"..arraycityindextoname[nIndex].."<color> là: <color=red>"..strCityTongName.."<color>, bạn xác định sử dụng Phạt ác Lệnh?",
		"Sử dụng/onpunish",
		"Để ta suy nghĩ lại!/oncancel"		
	};
	
	Say(strMsg[1], 2, strMsg[2], strMsg[3]);
end

function onpunish_fengxiang()
	onconfirm(1)
end

function onpunish_chengdu()
	onconfirm(2)
end

function onpunish_dali()
	onconfirm(3)
end

function onpunish_bianjing()
	onconfirm(4)
end

function onpunish_xiangyang()
	onconfirm(5)
end

function onpunish_yangzhou()
	onconfirm(6)
end

function onpunish_linan()
	onconfirm(7)
end
		
function oncancel()
	return
end

function onchecknum()
	--查询各帮会赏善令的数量
	local strTongName
	local nCityIndex
	local arr = {}
	local strInfo1 = ""
	local strInfo2 = ""
	for nCityIndex=1, 4 do
		strTongName = GetCityOwner(nCityIndex)
		local nNum = GetGlbValue(arraycitytoglobalvalue[nCityIndex])
		if (strTongName == nil or strTongName == "") then
			arr[nCityIndex] = "<color=red>"..arraycityindextoname[nCityIndex].."<color> Không ai chiếm lĩnh, công trạng là: <color=red>"..nNum.."<color>"
		else
			arr[nCityIndex] = "Bang hội chiếm lĩnh <color=red>"..arraycityindextoname[nCityIndex].."<color> là: <color=red>"..strTongName.."<color>, công trạng thành thị là: <color=red>"..nNum.."<color>"
		end
		if (nCityIndex == 1) then
		    strInfo = arr[nCityIndex]
		elseif (nCityIndex == 2) then
		    strInfo = strInfo.."<enter>"..arr[nCityIndex]
		elseif (nCityIndex == 3) then
		    strInfo1 = arr[nCityIndex]
		elseif (nCityIndex == 4) then
		    strInfo1 = strInfo1.."<enter>"..arr[nCityIndex]
		end
	end
	
	--Talk(4, "onchecknum1", arr[1], arr[2], arr[3], arr[4])
	Talk(2, "onchecknum1", strInfo, strInfo1)
end

function onchecknum1()
	--查询各帮会赏善令的数量
	local strTongName
	local nCityIndex
	local arr = {}
	local strInfo = ""
	local strInfo1 = ""
	for nCityIndex=5, 7 do
		strTongName = GetCityOwner(nCityIndex)
		local nNum = GetGlbValue(arraycitytoglobalvalue[nCityIndex])
		if (strTongName == nil or strTongName == "") then
			arr[nCityIndex] = "<color=red>"..arraycityindextoname[nCityIndex].."<color> không ai chiếm lĩnh, công trạng thành thị là: <color=red>"..nNum.."<color>"
		else
			arr[nCityIndex] = "Bang hội chiếm lĩnh <color=red>"..arraycityindextoname[nCityIndex].."<color> là: <color=red>"..strTongName.."<color>, công trạng thành thị là: <color=red>"..nNum.."<color>"
		end
		if (nCityIndex == 5) then
		    strInfo = arr[nCityIndex]
		elseif (nCityIndex == 6) then
		    strInfo = strInfo.."<enter>"..arr[nCityIndex]
		else
		    strInfo1 = arr[nCityIndex]
		end
	end
	
	--Talk(3, "", arr[5], arr[6], arr[7])
	Talk(2, "", strInfo, strInfo1)
end

function onsubmitconfirm(nCount)
	if (nCount < 1) then
		Msg2Player("Bạn không giao nộp Phạt ác Lệnh")
	return end
	
	--判断物品是否为罚恶令
	for i = 1, nCount do
		local nItemIndex = GetGiveItemUnit( i )
		ItemGenre, DetailType, ParticularType = GetItemProp(nItemIndex)

		if (ItemGenre ~= AEXP_PUNISHMEDIAL_NGENTYPE or
			DetailType ~= AEXP_PUNISHMEDIAL_DETAILTYPE or
			ParticularType ~= AEXP_PUNISHMEDIAL_PARTYPE) then
			Msg2Player("Hình như vật của ngươi không phải Phạt ác Lệnh đó!")
		return 0 end
	end
	
	local nTotalNum = 0
	for i = 1, nCount do
		nItemIndex = GetGiveItemUnit( i )
		nTotalNum = nTotalNum + GetItemStackCount(nItemIndex)
		RemoveItemByIndex( nItemIndex )
	end
	
	local nNum = GetGlbValue(arraycitytoglobalvalue[nGlobalCityIndex])
	--if (nNum < 0) then
	--	nNum = 0
	--end
	
	local nSpareNum = nNum - nTotalNum
	--if (nSpareNum < 0) then
	--	nSpareNum = 0
	--end
	
	SetGlbValue(arraycitytoglobalvalue[nGlobalCityIndex], nSpareNum)
	local strCityTongName = GetCityOwner(nGlobalCityIndex);	
	
	--对tab文件进行写
	CityData[nGlobalCityIndex] = CityData[nGlobalCityIndex] + nTotalNum
	if (CityData[nGlobalCityIndex] > AEXP_REDUCEMAX_SAVE) then
		CityData[nGlobalCityIndex] = 0		
		WriteLog("["..date("%Y-%m-%d %X").."] Bang hội:"..strCityTongName.." Thành thị:"..arraycityindextoname[nGlobalCityIndex].." Vì "..GetAccount().."("..GetName()..") đã giao"..nTotalNum.."Phạt ác Lệnh, vượt quá số lượng, hiện tại là "..nSpareNum.." (Current OnlineTime: "..GetGameTime().." sec)" );
		savevalue()
	end	
	
	Say("Bang hội chiếm lĩnh <color=red>"..arraycityindextoname[nGlobalCityIndex].."<color> là: <color=red>"..strCityTongName.."<color>, bạn giao nộp "..nTotalNum.." Phạt ác Lệnh để trừng phạt đối phương, công trạng hiện tại của thành thị là: <color=red>"..nSpareNum.."<color>",0)
end
