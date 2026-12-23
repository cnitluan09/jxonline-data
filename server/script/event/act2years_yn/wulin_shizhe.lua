--2007年-越南情义江湖资料片
--——剑网2周年生日活动版
--从2007年06月11日至2007年07月01日
--by fmz
--武林使者,越南2007国庆活动
--modify by 小浪多多

--ACT2YEARS_YN_CELLPAPER_ID = 1436        --玻璃纸的ID
--ACT2YEARS_YN_BOWKNOT_ID = 1437          --蝴蝶结的ID
--ACT2YEARS_YN_ROSE_ID =  1438            --玫瑰花的ID
--ACT2YEARS_YN_WHITEBOX_ID =  1439        --白色礼盒
--ACT2YEARS_YN_BLUEBOX_ID =   1441        --蓝色礼盒
--ACT2YEARS_YN_YELLOWBOX_ID = 1440        --黄色礼盒
--ACT2YEARS_YN_NORMALCAKE_ID =1442        --月饼
--ACT2YEARS_YN_MIDCAKE_ID = 1443          --中型月饼
--ACT2YEARS_YN_SPECIALCAKE_ID = 1444      --特殊月饼
ACT2YEARS_YN_BEGINTIME = 070825     --活动开始日期
ACT2YEARS_YN_ENDTIME = 120909       --活动结束日期
--
--2007越南国庆活动
GUOQING_YN_TASK_DATE = 1831					--记录领取时期,1.时间(年%y),2.时间(月)，3.时间(日),4.领取次数
GUOQING_YN_TASK_COUNT = 0 				--记录领取次数
GUOQING_YN_WUJIAOXING_ID = 1494			--胜利五角星
GUOQING_YN_LiHe_ID = 1495						--国庆礼盒ID
--
function Act2Years2007_CheckInTime()
    local nDate = tonumber(GetLocalDate("%y%m%d"))
    if nDate > ACT2YEARS_YN_ENDTIME or nDate < ACT2YEARS_YN_BEGINTIME then
        return 0
    else
        return 1
    end
end
--
function main()
    --if Act2Years2007_CheckInTime() == 1 then
        --Say("热烈祝贺武林传奇两周年的生日。<enter>从2007年06月11日至2007年07月11日期间将会在江湖上出现最美丽和芬芳的玫瑰花，如果你能收集到一些，我将有厚礼相赠。",
        --5,"兑换白色礼品盒/WLSZ_ExcWhiteBox","兑换蓝色礼品盒/WLSZ_ExcBlueBox","兑换黄色礼品盒/WLSZ_ExcYellowBox",
        --"详细说明/WLSZ_ExcDetail","结束对话/WLSZ_End")
    if Act2Years2007_CheckInTime() == 1 then
    		Describe("Sứ giả võ lâm: Nhiệt liệt chúc mừng ngày Quốc Khánh. Trong khoảng thời gian từ <color=red>25-08-2007<color> đến <color=red>09-09-2007<color>, người chơi có thể đem 10 <color=yellow>Ngôi sao chiến thắng<color> và <color=yellow>15 vạn lượng<color> để đổi lấy  <color=yellow>Hộp quà Quốc Khánh<color>.<color=yellow>Bên trong hộp quà Quốc Khánh<color> có chứa Huy chương Quốc Khánh và các mảnh bản đồ. Nếu thu thập đủ 12 mảnh bản đồ khác nhau sẽ có cơ hội <color=yellow>mở rộng rương thứ 3<color>.",3,
    				"Ta muốn đổi hộp quà Quốc Khánh/GuoQing_Give",
    				"Cách đổi hộp quà Quốc Khánh/guoQing_About",
    				"Biết rồi/no"
    			)
    else		
        Say("Ta chính là sứ giả võ lâm.",0)
    end
end
--
function WLSZ_End()    
end
--
function WLSZ_ExcWhiteBox()
    local nRoseNumber = CalcEquiproomItemCount( 6,1,ACT2YEARS_YN_ROSE_ID, -1 )
    if nRoseNumber < 10 then
        return Say("Cần 10 hoa hồng đỏ",0)
    end
    ConsumeEquiproomItem( 10,6,1,ACT2YEARS_YN_ROSE_ID,-1 )
    AddItem(6,1,ACT2YEARS_YN_WHITEBOX_ID,1,0,0 )
    Msg2Player("Đổi 10 hoa hồng đỏ lấy hộp quà trắng")
    Say("Bạn nhân được 1 <color=red>Hộp quà trắng<color>, bên trong có những món quà bất ngờ.",2,"Trở lại/main","Kết thúc đối thoại/WLSZ_End")
end
--
function WLSZ_ExcBlueBox()
    local nRoseNumber = CalcEquiproomItemCount( 6,1,ACT2YEARS_YN_ROSE_ID, -1 )
    local nBOWKNOTNumber = CalcEquiproomItemCount( 6,1,ACT2YEARS_YN_BOWKNOT_ID, -1 )
    if nRoseNumber < 10 or nBOWKNOTNumber < 1 then
        return Say("Cần 10 hoa hồng đỏ và 1 nơ đỏ.",0)
    end
    ConsumeEquiproomItem( 10,6,1,ACT2YEARS_YN_ROSE_ID,-1 )
    ConsumeEquiproomItem( 1,6,1,ACT2YEARS_YN_BOWKNOT_ID,-1 )
    AddItem(6,1,ACT2YEARS_YN_BLUEBOX_ID,1,0,0 )
    Msg2Player("Đổi 10 hoa hồng đỏ và 1 nơ đỏ lấy hộp quà xanh.")
    Say("Bạn nhân được 1 <color=red>Hộp quà xanh<color>, bên trong có những món quà bất ngờ.",2,"Trở lại/main","Kết thúc đối thoại/WLSZ_End")
end
--
function WLSZ_ExcYellowBox()
    local nRoseNumber = CalcEquiproomItemCount( 6,1,ACT2YEARS_YN_ROSE_ID, -1 )
    local nCellPaperNumber = CalcEquiproomItemCount( 6,1,ACT2YEARS_YN_CELLPAPER_ID, -1 )
    if nRoseNumber < 10 or nCellPaperNumber < 1 then
        return Say("Cần 10 hoa hồng đỏ và 1 giấy gói hoa.",0)
    end
    ConsumeEquiproomItem( 10,6,1,ACT2YEARS_YN_ROSE_ID,-1 )
    ConsumeEquiproomItem( 1,6,1,ACT2YEARS_YN_CELLPAPER_ID,-1 )
    AddItem(6,1,ACT2YEARS_YN_YELLOWBOX_ID,1,0,0 )
    Msg2Player("Đổi 10 hoa hồng đỏ và 1 giấy gói hoa lấy Hộp quà vàng.")
    Say("Bạn nhân được 1 <color=red>Hộp quà vàng<color>, bên trong có những món quà bất ngờ.",2,"Trở lại/main","Kết thúc đối thoại/WLSZ_End")
end
--
function WLSZ_ExcDetail()
    Say("Nguyên tắc đổi hộp quà: <enter>Hộp quà trắng: 10 hoa hồng đỏ <enter>Hộp quà xanh: 10 hoa hồng đỏ và 1 nơ đỏ <enter> Hộp quà vàng: 10 hoa hồng đỏ và 1 giấy gói hoa.",2,"Trở lại/main","Kết thúc đối thoại/WLSZ_End")
end

--2007越南国庆活动..
function guoQing_About()
	Describe("Sứ giả võ lâm: Trong khoảng thời gian từ <color=red>25-08-2007<color> đến <color=red>09-09-2007<color>, người chơi có thể đem 10 <color=yellow>Ngôi sao chiến thắng<color> và <color=yellow>15 vạn lượng<color> để đổi lấy 1 <color=yellow>Hộp quà Quốc Khánh<color>. <color=yellow>Ngôi sao chiến thắng<color> sẽ rơi ra ở các khu vực cấp từ 50 trở lên. <color=yellow>Bên trong hộp quà Quốc Khánh<color> có chứa Huy chương Quốc Khánh và các mảnh bản đồ. Nếu thu thập đủ các mảnh bản đồ đánh số từ 1 đến 12  sẽ có cơ hội <color=yellow>mở rộng rương thứ 3<color>.",1,"Kết thúc đối thoại/WLSZ_End")
end

function GuoQing_Give()
	local nGuoqingLiHe = CalcEquiproomItemCount( 6,1,GUOQING_YN_WUJIAOXING_ID, -1 )

	local nDate = tonumber(tonumber(GetLocalDate("%y"))..tonumber(GetLocalDate("%m"))..tonumber(GetLocalDate("%d")));
	local nLibao = GetTask(GUOQING_YN_TASK_DATE);
	local nOlddate = tonumber(GetByte(nLibao,1)..GetByte(nLibao,2)..GetByte(nLibao,3));
	local nCount = GetByte(nLibao,4);
	

	if ( nOlddate == nDate and nCount >= 50) then
			Say("Sứ giả võ lâm: Thật đáng tiếc, mỗi nhân vật mỗi ngày chỉ có thể đổi được tối đa 50 <color=yellow>hộp quà Quốc Khánh<color>, ngày mai hãy đến đổi nhé.",0)
			return 1;
	end
	
	if nGuoqingLiHe < 10 then
		Say("Sứ giả võ lâm: Thật đáng tiếc, không đủ 10 Ngôi sao chiến thắng, không thể đổi hộp quà Quốc Khánh.",0)
		return 
	end
	
	if GetCash() < 150000 then
		Say("Sứ giả võ lâm: Thật đáng tiếc, không mang đủ 15 vạn lượng, không thể đổi hộp quà Quốc Khánh.",0)
		return
	end
	if ( CalcFreeItemCellCount() < 2 ) then
		Say("Không đủ chỗ trống, hãy sắp xếp lại hành trang.",0);
		return
	end
	if ( nOlddate ~= nDate ) then
			SetTask(GUOQING_YN_TASK_DATE,SetByte(GetTask(GUOQING_YN_TASK_DATE),1,tonumber(GetLocalDate("%y"))));
			SetTask(GUOQING_YN_TASK_DATE,SetByte(GetTask(GUOQING_YN_TASK_DATE),2,tonumber(GetLocalDate("%m"))));
			SetTask(GUOQING_YN_TASK_DATE,SetByte(GetTask(GUOQING_YN_TASK_DATE),3,tonumber(GetLocalDate("%d"))));
			SetTask(GUOQING_YN_TASK_DATE,SetByte(GetTask(GUOQING_YN_TASK_DATE),4,0));
	end
	Pay(150000)
	nCount = GetByte(GetTask(GUOQING_YN_TASK_DATE),4);
	SetTask(GUOQING_YN_TASK_DATE,SetByte(GetTask(GUOQING_YN_TASK_DATE),4,nCount+1))
	ConsumeEquiproomItem( 10,6,1,GUOQING_YN_WUJIAOXING_ID,-1 )
 	local nidx = AddItem(6,1,GUOQING_YN_LiHe_ID,1,0,0 )
	Msg2Player("Chúc mừng bạn nhận được 1 <color=yellow>Hộp quà Quốc Khánh<color>.")
	WriteLog(format("[WuLinShiZhe]Date:%s\t Account:%s\t Name:%s\t Effect:GetItem %s",GetLocalDate("%y-%m-%d %H:%M:%S"),GetAccount(),GetName(),GetItemName(nidx)))
end
