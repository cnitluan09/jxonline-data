--使用白驹丸脚本
--2004.11.24
Include("\\script\\global\\baijuwanhead.lua")

function main(itemindex)
	SetTaskTemp(AEXP_TEMPOFFLINETASKID, itemindex)
	str=
	{	"<#> Sử dụng sẽ nhận được <color=red>8 giờ<color> ủy thác.",
		"<#> Sử dụng Bạch Câu hoàn/confirmlevel",
		"<#> Để ta suy nghĩ lại!/cancel",
		"<#> Tra xem thời gian treo máy còn lại của ta/get_left_time",
		"<#> Giới thiệu chi tiết về cách chơi treo máy/help"
	};
	Say(str[1], 4,str[2],str[3],str[4],str[5]);
	return 1
end

--判断等级再次确认
function confirmlevel()
	str=
	{	"<#> Vì đẳng cấp của bạn thấp hơn <color=red>cấp 50<color>, nên trong trạng thái rời mạng, bạn có thể tiến hành giao dịch bày bán, và nhận được Phúc Duyên nhưng không thể nhận được <color=red>kinh nghiệm<color>. Bạn có thật sự muốn sử dụng Bạch Câu hoàn?",
		"<#> Sử dụng/use",
		"<#> Để ta suy nghĩ lại!/cancel",
		"<#> Vì bạn không phải là khách hàng nạp thẻ, nên không thể sử dụng chức năng rời mạng. Vui lòng nạp thẻ rồi sử dụng vật phẩm này!"
	};

    -- 充卡用户才能使用白驹丸
	if (IsCharged()~=1) then
	    Talk(1, "", str[4]);
	    return
	end
	
	nLevel = GetLevel();
	if (nLevel < AEXP_NEEDLEVEL) then
		Say(str[1], 2,str[2],str[3]);	
	else
		use();
	end
end

--选择使用白驹丸
function use()
	sparetime = GetTask(AEXP_SMALL_TIME_TASKID);
	if (sparetime == nil) then
		sparetime = 0;
	end

	--showtime = floor(sparetime /(FRAME2TIME * 60));		--给用户提示显示到分钟
	if ((sparetime + AEXP_SMALLCHANGE) > AEXP_MAXTIME) then
		local hours, minutes = getFrame2MinAndSec(sparetime);
		Say("Hiện thời gian rời mạng tăng điểm kinh nghiệm còn lại là<color=red>"..hours.."<color>giờ<color=red>"..minutes.."<color> phút, nhưng thời gian rời mạng tăng điểm kinh nghiệm của bạn tăng thêm không quá <color=red>10000giờ<color>, xin hãy chờ thêm 1 thời gian nữa mới tiếp tục sử dụng Bạch Câu hoàn.", 0);
	else
		itemindex = GetTaskTemp(AEXP_TEMPOFFLINETASKID);
		if (IsMyItem(itemindex) ~= 1) then
			return
		end
		
		smallgeneraltype,smalldetailtype,smallpartype = GetItemProp(itemindex);
		if ( smallgeneraltype ~= AEXP_SMALL_NGENTYPE
			or smalldetailtype ~= AEXP_SMALL_DETAILTYPE
			or smallpartype ~= AEXP_SMALL_PARTYPE) then
			return 
		end 
		
		nresult = RemoveItemByIndex(itemindex);
		
		if (nresult > 0) then 
			ntotaltime=sparetime + AEXP_SMALLCHANGE;
			SetTask(AEXP_SMALL_TIME_TASKID, ntotaltime);
			local hours, minutes = getFrame2MinAndSec(ntotaltime);
			Say("sử dụng thành công, thời gian treo máy của bạn còn lại là <color=red>"..hours.."<color>giờ<color=red>"..minutes.."<color> phút",0);
			writeUseBaiJulog("offlineitem_small", hours, minutes);
		else
			Say("Không có Bạch Câu hoàn có thể sử dụng ", 0);	
		end
	end
end

--选择再考虑考虑
function cancel()
	return 0
end