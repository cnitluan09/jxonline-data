IncludeLib("ITEM")
function main( nItemIdx )
	local nMon =  GetItemParam(nItemIdx,1)
	local nDay =  GetItemParam(nItemIdx,2)
	--Say("你的观众券的使用日期为<color=yellow>2005年"..nMon.."月"..nDay.."日<color>。观众券只能使用一次，使用后，即可在观众券的日期时段内登入武林大会总决赛服务器，观战。逾期无效。你确定要现在使用吗？", 2, "我要现在使用/#sure2usewatchcard("..nItemIdx..")", "还是稍等吧/OnCancel")
	Say("Xin lỗi! Vé của bạn sử đã quá hạn sử dụng!",0);
end

function sure2usewatchcard(nItemIdx)
	local count = CalcEquiproomItemCount( 6, 1, 443, 1 )
	if ( count == 0 ) then
		Say("Vé của bạn đâu? Không có thì không dùng được!", 0)
		return
	end
	local nMon =  GetItemParam(nItemIdx,1)
	local nDay =  GetItemParam(nItemIdx,2)
	local nDate = nMon * 100 + nDay
	AddExtPoint(1,nDate)
	Say("Vé theo dõi có hạn sử dụng là <color=yellow>2005-"..nMon.."nguyệt "..nDay.." ngày<color>, Xin đăng ký máy dịch vụ thi đấu Đại hội Võ lâm trong ngày có hiệu lực để xem thi đấu!", 0)
	DelCommonItem(6,1,443)
end

function GetDesc( nItem )
	local szDesc;
	local nIssueID, nIDCount;
	local nPayYear1, nPayMonth1, nPayDay1, nPayYear2, nPayMonth2, nPayDay2;
		
	nPayYear1 = 2005
	nPayMonth1 = GetItemParam( nItem, 1 )
	nPayDay1 = GetItemParam( nItem, 2 )

	szDesc = ""
	szDesc = szDesc..format( "\nVé tham quan võ lâm đại hội: <color=yellow>%04d-%02d-%02d<color=>, cả ngày", nPayYear1, nPayMonth1, nPayDay1 );
	return szDesc;
end

