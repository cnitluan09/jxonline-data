Include("\\script\\tong\\workshop\\workshop_head.lua")
--铜钱价值量=200W
aLevelOutputCoef = {}
aLevelScale = {}
aLevelContributionCoef = {}
aLevelCoinShop = {}
aLevelContributionShop = {}
WEIZHUANG_LEVEL = 5	--伪装面具等级要求
TEAMMASK_LEVEL = 3	--队伍面具制作等级要求
TONGMASK_LEVEL = 7	--帮会面具制作等级要求
aPriceTeamMask = {}	--队伍面具样子对应的价格
aPriceTongMask = {} --帮会面具样子对应的价格
PRICEMASK_WEIZHUANG = 1000
function LoadLevelData()
	local b1 = TabFile_Load("\\settings\\tong\\workshop\\mianju_level_data.txt", "mianjuLevelData")
	if b1~=1 then
		print("Đọc tệp config về tác phường mặt nạ thất bại!")
		return
	end
	local nRowCount = TabFile_GetRowCount("mianjuLevelData")
	for y = 2, nRowCount do
		local nLevel = tonumber(TabFile_GetCell("mianjuLevelData", y, "LEVEL"))
		aLevelCoinShop[nLevel] = tonumber(TabFile_GetCell("mianjuLevelData", y, "COIN_SHOP"))
		aLevelContributionShop[nLevel] = tonumber(TabFile_GetCell("mianjuLevelData", y, "CONTRIBUTION_SHOP"))		
		aLevelScale[nLevel] = tonumber(TabFile_GetCell("mianjuLevelData", y, "SCALE"))
		aLevelOutputCoef[nLevel] = tonumber(TabFile_GetCell("mianjuLevelData", y, "OUTPUT_COEF"))
		aLevelContributionCoef[nLevel] = tonumber(TabFile_GetCell("mianjuLevelData", y, "CONTRIBUTION_COEF"))
	end
	--TabFile_UnLoad("mianjuLevelData")
	--非Relay端加载Feature配置文件
	if MODEL_RELAY ~= 1 then
		b1 = TabFile_Load("\\settings\\item\\feature_data.txt", "FeatureData")
		if b1~=1 then
			print("Đọc tệp config feature_data thất bại!")
			return
		end
		nRowCount = TabFile_GetRowCount("FeatureData")
		for y = 2, nRowCount do
			local nFeature = tonumber(TabFile_GetCell("FeatureData", y, "FEATURE"))
			aPriceTeamMask[nFeature] = tonumber(TabFile_GetCell("FeatureData", y, "TEAM_MASK_PRICE"))		
			aPriceTongMask[nFeature] = tonumber(TabFile_GetCell("FeatureData", y, "TONG_MASK_PRICE"))		
		end
	end
end
LoadLevelData()

if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
--------------------如果非客户端---------------------------
function ws_main(nTongID, nWorkshopID)
	if SVR_CheckUse(nTongID, nWorkshopID, "Tổng quản Dị dung phường") ~= 1 then
		return 0
	end
	Say("<#>Tổng quản Dị dung phường: Xem 72 phép biến hóa của ta! Chỉ có nghĩ không tới chứ không có việc biến không thành. \n các loại mặt nạ, loại gì cũng có, xem thử cho biết!", 3, "Ta muốn xem thử /#use_g_1_ok("..nTongID..","..nWorkshopID..")", 
		"Mặt nạ đặc biệt/#SpecialMask("..nTongID..","..nWorkshopID..")", "Không cần đâu/cancel");
	return 1;
end

function use_g_1_ok(nTongID, nWorkshopID)
	if (TWS_GetDayOutput(nTongID, nWorkshopID) < 100) then
		Say("<#>Tổng quản Dị dung phường: Thật đáng tiếc, hôm nay mặt nạ đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return 0;
	end
	TWS_ApplyUse(nTongID, nWorkshopID);
end

function SpecialMask(nTongID, nWorkshopID)
	Say("<#>Tổng quản Dị dung phường: Ngươi muốn làm loại mặt nạ nào?", 4, "Mặt nạ ngụy trang/#Mask_WeiZhuang("..nTongID..","..nWorkshopID..")",
		"Mặt nạ Tổ đội/#Mask_Team("..nTongID..","..nWorkshopID..")", "Mặt nạ Bang hội/#Mask_Tong("..nTongID..","..nWorkshopID..")",
		"Không cần đâu/cancel")
end

function Mask_WeiZhuang(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (nLevel < WEIZHUANG_LEVEL)then
		Say("Tổng quản Dị dung phường: Mặt nạ ngụy trang sẽ mang lại kỹ năng ngụy trang, giúp cho người đeo nó sẽ ngụy trang thành hình tượng dị dung của người chơi khác. Nhưng khi đẳng cấp của Dị dung phường đạt đến cấp <color=red>"..WEIZHUANG_LEVEL.."<color> mới có thể chế tác loại mặt nạ này, hiện tai vẫn chưa đủ cấp ",
			1, "Lúc khác ta quay lại vậy./cancel")
		return
	end
	Say("Tổng quản Dị dung phường: Mặt nạ ngụy trang sẽ mang lại kỹ năng ngụy trang, giúp cho người đeo nó sẽ ngụy trang thành hình tượng dị dung của người chơi khác. Chế tác mặt nạ ngụy trang cần sử dụng <color=yellow>"..PRICEMASK_WEIZHUANG.."<color> điểm cống hiến, có đồng ý không?",
			2, "Mọi sự nhờ tổng quản vậy/#GetMask1("..nTongID..","..nWorkshopID..")", "Ta chỉ hỏi qua cho biết/cancel")
end

function GetMask1(nTongID, nWorkshopID)
	if (GetContribution() < PRICEMASK_WEIZHUANG)then
		Say("Tổng quản Dị dung phường: Điểm cống hiến không đủ, hãy ra sức vì bang hội đã.",1,"Không đủ sao/cancel")
		return
	end	
	AddContribution(-PRICEMASK_WEIZHUANG)
	Say("Tổng quản Dị dung phường: Mặt nạ ngụy trang có thời gian sử dụng là 24 giờ, có thể ngụy trang được 10 lần.",1,
			"Xin đa tạ, ta đi thử ngay đây/cancel")
	AddItem(0,11,366,1,0,0)		
	Msg2Player("Bạn nhận được một mặt nạ ngụy trang")
end

function Mask_Team(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (nLevel < TEAMMASK_LEVEL)then
		Say("Tổng quản Dị dung phường: Mặt nạ đội trưởng có thể do đội trưởng hoặc thành viên trong đội sử dụng. Sau khi sử dụng thì tất cả các thành viên sẽ giống hệt nhau trong một khoảng thời gian. Có điều đẳng cấp Dị dung phường đạt cấp <color=red>"..TEAMMASK_LEVEL.."<color> mới có thể chế tác loại mặt nạ này, hiện vẫn chưa đủ cấp",
			1, "Lúc khác ta quay lại vậy./cancel")
		return
	end
	Say("Tổng quản Dị dung phường: Mặt nạ đội trưởng có thể do đội trưởng hoặc thành viên trong đội sử dụng. Sau khi sử dụng thì tất cả các thành viên sẽ giống hệt nhau trong một khoảng thời gian. Chế tác loại mặt nạ này cần sử dụng một ít điểm cống hiến và 1 loại mặt nạ bang hội để làm mẫu, có đồng ý không?",
			2, "Mọi sự nhờ tổng quản vậy/#GetMask2("..nTongID..","..nWorkshopID..")", "Ta chỉ hỏi qua cho biết/cancel")
end

function Mask_Tong(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if (nLevel < TONGMASK_LEVEL)then
		Say("Tổng quản Dị dung phường: Mặt nạ bang hội có thể do bang chủ hoặc trưởng lão sử dụng. Sau khi sử dụng thì tất cả các thành viên sẽ giống hệt nhau trong một khoảng thời gian. Có điều đẳng cấp Dị dung phường đạt cấp <color=red> "..TONGMASK_LEVEL.."<color>mới có thể chế tác loại mặt nạ này, hiện vẫn chưa đủ cấp.",
			1, "Lúc khác ta quay lại vậy./cancel")
		return
	end
	local nFigure = TONGM_GetFigure(nTongID, GetName())
	if (nFigure ~= TONG_MASTER and nFigure ~= TONG_ELDER)then
		Say("Tổng quản Dị dung phường: Bang qui chỉ cho phép bang chủ và trưởng lão để ta chế tác loại mặt nạ này, ngươi thì không thể", 1, 
			"Thật là tiếc quá/cancel")
		return
	end
	Say("Tổng quản Dị dung phường: Mặt nạ bang hội có thể do bang chủ hoặc trưởng lão sử dụng. Sau khi sử dụng thì tất cả các thành viên sẽ giống hệt nhau trong một khoảng thời gian.  Chế tác loại mặt nạ này cần sử dụng một ít điểm cống hiến và 1 loại mặt nạ bang hội để làm mẫu, có đồng ý không?",
			2, "Mọi sự nhờ tổng quản vậy/#GetMask3("..nTongID..","..nWorkshopID..")", "Ta chỉ hỏi qua cho biết/cancel")
end

--队伍面具
function GetMask2(nTongID, nWorkshopID)
	GiveItemUI("Chế tạo mặt nạ đội ngũ","Tổng quản Dị dung phường: Hãy bỏ vào một loại mặt nạ thường để làm mẫu, chế tạo thành công sẽ mất đi vật mẫu này.", "MakeMask2", "onCancel" );
end

--帮会面具
function GetMask3(nTongID, nWorkshopID)
	GiveItemUI("Chế tạo mặt nạ bang hội","Tổng quản Dị dung phường: Hãy bỏ vào một loại mặt nạ thường để làm mẫu, chế tạo thành công sẽ mất đi vật mẫu này.", "MakeMask3", "onCancel" );
end

--队伍面具
function MakeMask2(nCount)		
	if(nCount <= 0) then
		Say("<#>Tổng quản Dị dung phường: Không có nguyên liệu không thể chế tác!", 1, "Ha ha, đột nhiên ta quên mất./cancel")
		return
	end	
	if(nCount > 1) then
		Say("<#>Tổng quản Dị dung phường: Ngươi chỉ cần bỏ vào 1 mặt nạ là được rồi, bỏ vào nhiều thế để làm gì?", 1, "ừm, ta biết rồi/cancel")
		return
	end		
	local itemIdx = GetGiveItemUnit( 1 )
	local g,d,_ = GetItemProp(itemIdx)
	if(g ~= 0 or d ~= 11) then --错误道具
		Say("<#>Tổng quản Dị dung phường: Đây là mặt nạ đó sao, ta không hoa mắt chứ?",1,"Ôi, ta đưa nhầm rồi, trả lại cho ta./cancel")
		return nil
	end
	local nFeature = GetMaskFeature(itemIdx)
	if (not nFeature) then
		Say("Tổng quản Dị dung phường: Không được rồi, mặt nạ này không thể dùng được.", 1, "Ta đổi một cái vậy./cancel")
		return
	end
	local nPrice = aPriceTeamMask[nFeature]
	if (not nPrice)then
		Say("Tổng quản Dị dung phường: Không được rồi, không thể dùng mặt nạ này làm mẫu để chế tạo mặt nạ đội ngũ.", 1, "Ta đổi một cái vậy./cancel")
		return
	end	
	Say("Tổng quản Dị dung phường: Dùng mặt nạ mẫu này để chế tạo mặt nạ đội ngũ cần tiêu phí <color=yellow>"..nPrice.."<color> điểm cống hiến, nếu ngươi đồng ý thì ta sẽ động thủ vậy.",
		2, "Làm phiền tổng quản rồi./#TeamMaskMake("..nFeature..","..nPrice..","..itemIdx..")", "Để ta suy nghĩ lại./cancel")
end

--帮会面具
function MakeMask3(nCount)		
	if(nCount <= 0) then
		Say("<#>Tổng quản Dị dung phường: Không có nguyên liệu không thể chế tác!",1, "Ha ha, đột nhiên ta quên mất./cancel")
		return
	end	
	if(nCount > 1) then
		Say("<#>Tổng quản Dị dung phường: Ngươi chỉ cần bỏ vào 1 mặt nạ là được rồi, bỏ vào nhiều thế để làm gì?",1, "ừm, ta biết rồi/cancel")
		return
	end		
	local itemIdx = GetGiveItemUnit( 1 )
	local g,d,_ = GetItemProp(itemIdx)
	if(g ~= 0 or d ~= 11) then --错误道具
		Say("<#>Tổng quản Dị dung phường: Đây là mặt nạ đó sao, ta không hoa mắt chứ?",1,"Ôi, ta đưa nhầm rồi, trả lại cho ta./cancel")
		return nil
	end
	local nFeature = GetMaskFeature(itemIdx)
	if (not nFeature) then
		Say("Tổng quản Dị dung phường: Không được rồi, mặt nạ này không thể dùng được.", 1, "Ta đổi một cái vậy./cancel")
		return
	end
	local nPrice = aPriceTongMask[nFeature]
	if (not nPrice)then
		Say("Tổng quản Dị dung phường: Không được rồi, không thể dùng mặt nạ này làm mẫu để chế tạo mặt nạ bang hội.", 1, "Ta đổi một cái vậy./cancel")
		return
	end	
	Say("Tổng quản Dị dung phường: Dùng mặt nạ mẫu này để chế tạo mặt nạ đội ngũ sẽ tiêu phí ngân sách kiến thiết<color=yellow> "..nPrice.."<color> điểm cống hiến, nếu ngươi đồng ý thì ta sẽ động thủ vậy.",
		2, "Làm phiền tổng quản rồi./#TongMaskMake("..nFeature..","..nPrice..","..itemIdx..")", "Để ta suy nghĩ lại./cancel")
end

function TeamMaskMake(nFeature, nPrice, nItemIdx)
	if (GetContribution() < nPrice)then
		Say("Tổng quản Dị dung phường: Dùng mặt nạ này làm mẫu cho mặt nạ đội ngũ cần sử dụng <color=yellow>"..nPrice.."<color> điểm cống hiến. Điểm cống hiến của ngươi không đủ, hãy góp sức cho bang hội trước đã.",
			1,"Không đủ sao/cancel")
		return
	end
	--再次检查item
	local g,d,_ = GetItemProp(nItemIdx)
	if(g ~= 0 or d ~= 11) then --错误道具
		Msg2Player("Mặt nạ mẫu của ngươi đâu?:W")
		return
	end
	--删除原料
	if (RemoveItemByIndex(nItemIdx) ~= 1)then
		Msg2Player("Mặt nạ mẫu của ngươi đâu?:W")
		return
	end	
	Say("Tổng quản Dị dung phường: Mặt nạ đội ngũ có thể giúp cho tất cả thành viên trong đội giống nhau trong vòng 2 giờ.",
		1, "Xin đa tạ, ta đi thử ngay đây/cancel")		
	local nIdx = AddItem(6,1,1108,1,0,0)
	SetSpecItemParam(nIdx, 1, nFeature)
	SyncItem(nIdx)
	AddContribution(-nPrice)
	Msg2Player("Nhận được một mặt nạ đội ngũ")
end

function TongMaskMake(nFeature, nPrice, nItemIdx)
	local _,nTongID = GetTongName()
	if (nTongID == 0)then
		return
	end
	if (TONG_GetBuildFund(nTongID) < nPrice)then
		Say("Tổng quản Dị dung phường: Dùng mặt nạ này làm mẫu cho mặt nạ bang hội cần sử dụng <color=yellow><color=yellow>"..nPrice.."<color> điểm ngân sách kiến thiết. Ngân sách kiến thiết không đủ!",
			1,"Không đủ sao/cancel")
		return
	end
	--再次检查item
	local g,d,_ = GetItemProp(nItemIdx)
	if(g ~= 0 or d ~= 11) then --错误道具
		Msg2Player("Mặt nạ mẫu của ngươi đâu?:W")
		return
	end
	--删除原料
	if (RemoveItemByIndex(nItemIdx) ~= 1)then
		Msg2Player("Mặt nạ mẫu của ngươi đâu?:W")
		return
	end		
	Say("Tổng quản Dị dung phường: Mặt nạ bang hội có thể giúp cho tất cả bang chúng giống nhau trong vòng 3 giờ.",
		1, "Xin đa tạ, ta đi thử ngay đây/cancel")
	local nIdx = AddItem(6,1,1109,1,0,0)
	if (nIdx <= 0) then return end
	SetSpecItemParam(nIdx, 1, nFeature)
	SyncItem(nIdx)
	TONG_ApplyAddBuildFund(nTongID, -nPrice)
	local szMsg = GetName().." tiêu hao "..nPrice.." vạn ngân sách kiến thiết bang để chế tạo mặt nạ bang hôi."
	Msg2Tong(nTongID, szMsg)
	TONG_ApplyAddEventRecord(nTongID, szMsg)
end
----------------------------------------------------------------------------------------------------
function MAINTAIN_R(nTongID, nWorkshopID) --日常活动
	if nWorkshopID <= 0 then
		return 0
	end	
	local eType = TWS_GetType(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nTotal = floor(aLevelOutputCoef[nLevel]*(TONG_GetMemberCount(nTongID)) * 100)
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, nTotal)
	return 1
end

function USE_R(nTongID, nWorkshopID)
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	if nLevel < 1 then
		return 0
	end
	local nLeft = TWS_GetDayOutput(nTongID, nWorkshopID);
	if (TWS_IsOpen(nTongID, nWorkshopID) ~= 1 or nLeft < 100) then
		return 0
	end
	return 1;
end

function USE_G_1(nTongID, nWorkshopID)
	ws_main(nTongID, nWorkshopID)
end

function use_buy_1(nTongID, nWorkshopID)
	if (TWS_GetDayOutput(nTongID, nWorkshopID) <= 0) then
		Say("<#>Tổng quản Dị dung phường: Thật đáng tiếc, hôm nay mặt nạ đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nScale = aLevelScale[nLevel]	
	Sale(aLevelCoinShop[nLevel], CURRENCYTYPE_COIN, nScale, "BuyCallBack1(%d,%d,"..nTongID..","..nWorkshopID..")")
end

function use_buy_2(nTongID, nWorkshopID)
	if (TWS_GetDayOutput(nTongID, nWorkshopID) <= 0) then
		Say("<#>Tổng quản Dị dung phường: Thật đáng tiếc, hôm nay mặt nạ đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	local nScale = aLevelContributionCoef[nLevel] --直接用贡献度等级系数作打折系数
	Sale(aLevelContributionShop[nLevel], CURRENCYTYPE_CONTRIBUTION, nScale, "BuyCallBack2(%d,%d,"..nTongID..","..nWorkshopID..")")
end

function BuyCallBack1(nItemIdx, nPrice, nTongID, nWorkshopID)
	local nValue = TWS_GetDayOutput(nTongID, nWorkshopID)
	_dbgMsg("Số nhập vào còn lại *100: "..nValue)
	if (nValue <= 0)then
		CloseShop()
		Say("<#>Tổng quản Dị dung phường: Thật đáng tiếc, hôm nay mặt nạ đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return 0
	end
	local nLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
	--铜钱打折花费贡献度=面具原价*(1-打折系数)*1铜钱的价值量/10000*贡献度等级系数
	local nContribution = (nPrice - floor(aLevelScale[nLevel]/100*nPrice))*200*aLevelContributionCoef[nLevel]/100
	if (GetContribution() < nContribution)then
		CloseShop()
		Msg2Player(format("Điểm cống hiến không đủ, cần phải có %d điểm cống hiến!", nContribution))
		return 0
	end
	AddContribution(-nContribution)
	Msg2Player(format("Được ưu đãi nên chỉ tiêu hao %d điểm cống hiến!", nContribution))
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -100)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, nContribution)
	return 1
end

function BuyCallBack2(nItemIdx, nPrice, nTongID, nWorkshopID)
	local nValue = TWS_GetDayOutput(nTongID, nWorkshopID)
	if (nValue <= 0)then
		CloseShop()
		Say("<#>Tổng quản Dị dung phường: Thật đáng tiếc, hôm nay mặt nạ đã phân phát hết rồi, ngày mai hãy đến vậy!", 0)
		return 0
	end
	TWS_ApplyAddDayOutput(nTongID, nWorkshopID, -100)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, nPrice)
	return 1
end

function USE_G_2(nTongID, nWorkshopID)
	Say("<#>Tổng quản Dị dung phường: Những mặt nạ phổ thông do bang ta chế tạo có thể dùng điểm cống hiến để đổi.", 2, 
		--"铜钱购买/#use_buy_1("..nTongID..","..nWorkshopID..")", 
		"Dùng điểm cống hiến để đổi/#use_buy_2("..nTongID..","..nWorkshopID..")", 
		"Không mua đâu/cancel");
end

function cancel()
end

else
-----------------如果是客户端---------------
function GET_DESC(nTongID, nWorkshopID, nType)
	if (nTongID == 0) then
		return "<color=water>Không có bang hội"
	end
	local bOpen	--是否开启
	local bPause --是否暂停
	local nCurLevel --当前等级
	local nUseLevel --当前使用等级
	local nOpenFund --当前开启消耗
	local nMaintainFund --当前维护消耗
	local szCoinMask = {"--","Mặt nạ phổ thông","Mặt nạ Boss sát thủ","Mặt nạ Boss đại Hoàng Kim","Mặt nạ Boss đại Hoàng Kim","Mặt nạ trung niên","Mặt nạ thanh niên","Mặt nạ thiếu niên","Mặt nạ anh hùng","Mặt nạ ngày xuân","Mặt nạ ngày xuân"} --à±ầ°ÍưầđÄĩÂũàÄÃổắòệệÀà
	local nContriMask --当前贡献度能买得面具种类
	local nScale  --当前购买面具优惠度
	local dMaskCount	--当前每日面具产出总量提高
	if (nWorkshopID ~= 0)then
		bOpen = TWS_IsOpen(nTongID, nWorkshopID) 
		bPause = TONG_GetPauseState(nTongID) 
		nCurLevel = TWS_GetLevel(nTongID, nWorkshopID) 
		nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		nOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel) 
		nMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel, bOpen) 
		if(nUseLevel > 0)then
			nContriMask = nUseLevel * 7
			nScale = format("%.1f",aLevelScale[nUseLevel] / 10)
			dMaskCount = format("%.2f", aLevelOutputCoef[nUseLevel] / aLevelOutputCoef[1])	
		else
			nContriMask ="--"
			nScale = "--"
			dMaskCount = "--"			
		end
	else	--作坊未建立时只显示下一级信息
		nCurLevel = 0
		bOpen = 1
		nUseLevel = 0
	end
	--下级信息
	local nUpgradeCostFund, nNextMaintainFund, nNextScale, nNextOpenFund, dNextMaskCount,szNextCoinMask,nNextContriMask
	if (nCurLevel < wsGetMaxLevel(nTongID, nType))then
		nUpgradeCostFund = wsGetUpgradeCostFund(nTongID, nType, nCurLevel)  --升级消耗
	else
		nUpgradeCostFund = "--"
	end
	if (nUseLevel < wsGetMaxLevel(nTongID, nType))then		
		nNextMaintainFund = wsGetMaintainCost(nTongID, nType, nUseLevel+1, bOpen)  --下级维护消耗
		nNextOpenFund = wsGetOpenCost(nTongID, nType, nUseLevel+1) 	--下级开启消耗
		szNextCoinMask = szCoinMask[nUseLevel + 2]	--下级铜钱能买的面具种类
		nNextContriMask = (nUseLevel + 1) * 7	--下级贡献度能买得面具种类
		nNextScale = format("%.1f",aLevelScale[nUseLevel + 1] / 10) --下级购买面具优惠度
		dNextMaskCount = format("%.2f", aLevelOutputCoef[nUseLevel + 1] / aLevelOutputCoef[1]) --下级每日面具产出总量提高
	else		
		nNextMaintainFund = "--"
		nNextOpenFund = "--"
		szNextCoinMask = "--"
		nNextContriMask = "--"
		nNextScale = "--"
		dNextMaskCount = "--"
	end	
	if (nWorkshopID ~= 0)then
		local state 
		if bPause == 1 then state="<color=yellow>Tạm ngừng" elseif bOpen == 1 then state="<color=green>Khai mở" else state="<color=red>Đóng cửa" end
		local szMsg = "Trạng thái tác phường: "..state.."<color>\n"..
			"Đẳng cấp tác phường: <color=gold>"..nCurLevel.."<color>\n"..
			"Đẳng cấp sử dụng hiện tại: <color=gold>"..nUseLevel.."<color>\n"..
			"Sản lượng mặt nạ sản xuất hàng ngày tăng lên: <color=gold>"..dMaskCount.."<color> lần\n"..		
			"Đổi điểm ưu đãi mặt nạ: <color=gold>"..nScale.."<color> phần trăm\n"..
			--"Tiền đồng mua mặt nạ tăng lên: <color=gold>"..szCoinMask[nUseLevel + 1].."<color>\n"..
			"Loại mặt nạ dùng điểm cống hiến đổi: <color=gold>"..nContriMask.."<color> loại\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=gold>"..nMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=gold>"..nOpenFund.." vạn<color>\n"..
			"Ngân sách kiến thiết để nâng cấp: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp sử dụng kế tiếp <color>\n"..
			"<color=water>Sản lượng mặt nạ hàng ngày tăng lên: <color=Violet>"..dNextMaskCount.."<color> lần\n"..		
			"Đổi điểm ưu đãi mặt nạ: <color=Violet>"..nNextScale.."<color> phần trăm\n"..
			--"Tiền đồng mua mặt nạ tăng lên: <color=Violet>"..szNextCoinMask.."<color>\n"..
			"Loại mặt nạ dùng điểm cống hiến đổi: <color=Violet>"..nNextContriMask.."<color> loại\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	else
		local szMsg = "Trạng thái tác phường: <color=water>Chưa thành lập<color>\n"..
			"Ngân sách kiến thết cần để xây dựng: <color=gold>"..nUpgradeCostFund.." vạn<color>\n"..
			"<color=green>Đẳng cấp kế tiếp <color>\n"..
			"<color=water>Sản lượng mặt nạ hàng ngày tăng lên: <color=Violet>"..dNextMaskCount.."<color> lần\n"..		
			"Đổi điểm ưu đãi mặt nạ: <color=Violet>"..nNextScale.."<color> phần trăm\n"..
			--"Tiền đồng mua mặt nạ tăng lên: <color=Violet>"..szNextCoinMask.."<color>\n"..
			"Loại mặt nạ dùng điểm cống hiến đổi: <color=Violet>"..nNextContriMask.."<color> loại\n"..
			"Ngân sách chiến bị chi cho phí bảo trì bang mỗi ngày: <color=Violet>"..nNextMaintainFund.." vạn<color>\n"..
			"Ngân sách kiến thiết ban đầu: <color=Violet>"..nNextOpenFund.." vạn<color>\n"
		return szMsg
	end
end

end