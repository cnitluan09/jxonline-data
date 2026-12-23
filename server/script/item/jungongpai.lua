--zero 2007-07-30
IncludeLib("SETTING");
JUNGONGPAI_exp={
	100000,
	{2000000,30},
	{3000000,40},
	{5000000,30}}
function main(nItem)	
	local nEndYear= GetItemParam(nItem, 1);
	local nMonthDay= GetItemParam(nItem, 2);
	
	if( nEndYear < tonumber(GetLocalDate("%Y")) or nMonthDay < tonumber(GetLocalDate("%m%d")) ) then
		Say("Huân công bài Tống Kim phải được sử dụng trước 24:00 ngày hôm sau, Huân công bài này đã quá hạn.",0)
		return 0;
	end
		
	
	
	local prob = JUNGONGPAI_exp[1];
	local sum = 0;
	local num = random(1,prob);
	for i = 2,getn(JUNGONGPAI_exp) do
		local odds = JUNGONGPAI_exp[i][2];
		sum = sum + odds * prob/100;
		if num < sum then
			AddOwnExp(JUNGONGPAI_exp[i][1])
			Msg2Player(format("Sử dụng Huân công bài Tống Kim nhận được %d điểm kinh nghiệm.",JUNGONGPAI_exp[i][1]))
			WriteLog(format("[Huân công bài Tống Kim]\t date:%s \t Account:%s \t Name:%s \t Sử dụng Huân công bài Tống Kim nhận được %d điểm kinh nghiệm \t	",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),JUNGONGPAI_exp[i][1]));
			break;
		end
	end
end

function GetDesc(nItem)
	local nEndYear= GetItemParam(nItem, 1);
	local nMonthDay= GetItemParam(nItem, 2);
	local nEndMonth=floor(nMonthDay/100);
	local nEndDay=mod(nMonthDay,100);
	return "Thời hạn sử dụng:"..nEndYear.."năm"..nEndMonth.."nguyệt "..nEndDay.."nhật ";
end