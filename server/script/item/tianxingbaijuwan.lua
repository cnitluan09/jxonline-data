--使用特效大白驹丸脚本
--2006.08.29
--80小时离线托管时间
--经验为原白驹的2倍

Include("\\script\\global\\baijuwanhead.lua")

function main(itemindex)
	SetTaskTemp(AEXP_TEMPOFFLINETASKID, itemindex)
	str=
	{	"<#>Thiên tinh bạch câu hoàn, sau khi sử dụng thu được <color=red>8 tiếng<color> ủy thác rời mạng. Nhận được kinh nghiệm gấp 5 lần bạch câu hoàn thường.",
		"<#>Sử dụng thiên tinh bạch câu hoàn/confirmlevel",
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
	{	"<#>Đẳng cấp của bạn thấp hơn <color=red>50<color>. Vì thế, ở trạng thái ủy thác trên mạng, bạn có thể tiến hành bày bán giao dịch và nhận điểm phúc duyên, nhưng không thể nhận được <color=red>điểm kinh nghiệm<color>. Bạn thật sự muốn sử dụng Bạch Câu Hoàn đặc biệt không#¿",
		"<#> Sử dụng/use",
		"<#> Để ta suy nghĩ lại!/cancel",
		"<#> Vì bạn không phải là khách hàng nạp thẻ, nên không thể sử dụng chức năng rời mạng. Vui lòng nạp thẻ rồi sử dụng vật phẩm này!",
		"<#>Người chơi phải cấp 50 trở lên và đã chuyển sinh mới có thể sử dụng vật phẩm này."
	};

    -- 充卡用户才能使用大白驹丸
	if (IsCharged()~=1) then
	    Talk(1, "", str[4]);
	    return
	end

	nLevel = GetLevel();

	if (nLevel < AEXP_NEEDLEVEL or ST_IsTransLife() ~= 1) then
		Talk(1, "", str[5]);
		return 
	end
	if (nLevel < AEXP_NEEDLEVEL) then
		Say(str[1], 2,str[2],str[3]);	
	else
		use();
	end
end

--选择使用天星白驹丸
function use()
	local sparetime = GetTask(AEXP_TIANXING_TIME_TASKID);
	if (sparetime == nil) then
		sparetime = 0;	
	end

	--showtime = floor(sparetime / (FRAME2TIME * 60));		--给用户提示显示到分钟
	if ((sparetime + AEXP_BIGCHANGE) > AEXP_MAXTIME) then
		local hours, minutes = getFrame2MinAndSec(sparetime);
		Say("Thời gian ủy thác còn lại của thiên tinh bạch câu hoàn là  <color=red>"..hours.."<color>giờ<color=red>"..minutes.."<color> phút. Thời gian ủy thác kinh nghiệm tích lũy không được vượt quá <color=red>10000 giờ<color>.", 0);
	else	
		itemindex = GetTaskTemp(AEXP_TEMPOFFLINETASKID);
		if (IsMyItem(itemindex) ~= 1) then
			return
		end
		
		local g, d, p = GetItemProp(itemindex);
		
		if ( g ~= 6
			or d ~= 1
			or p ~= 2183) then
			return --不是特效大白驹
		end 
		
		nresult = RemoveItemByIndex(itemindex);

		if (nresult == 1) then 
			ntotaltime = sparetime + AEXP_BIGCHANGE;
			SetTask(AEXP_TIANXING_TIME_TASKID, ntotaltime);
			local hours, minutes = getFrame2MinAndSec(ntotaltime);
			Say("Sử dụng thành công, thời gian ủy thác của thiên tinh bạch câu hoàn là <color=red>"..hours.."<color>giờ<color=red>"..minutes.."<color> phút",0);
			writeUseBaiJulog("offlineitem_special", hours, minutes);
		else
			Say("Không có thiên tinh bạch câu hoàn có thể sử dụng", 0);	
		end
	end
end

--选择再考虑考虑
function cancel()
	return 0
end