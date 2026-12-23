TEMP_QID = 122; 
TEMP_QCHOOSE = 123; 
GOLD_TIMESTEMP = 4001; 
GOLD_SERIES = 4000; 
GOLD_COUNT = 4002; 
FIRSTDAY = 816; 

GLBID_GOLD_LOTTERY_COUNT = 6; -- script viet hoa By tuanglit  toàn cục thay đổi lượng ID of phục vụ khí thượng đã phát ra hoàng kim vé số đếm 
-- script viet hoa By tuanglit  bảy đại thành thị bản đồ 
-- script viet hoa By tuanglit  1- phượng tường , 2- thành đô , 3- Đại Lý , 4- biện kinh , 5- tương dương , 6- Dương Châu , 7- trước khi an 
arynCityMapID = { 1, 11, 162, 37, 78, 80, 176 } 
nMaxGoldLottery = 100000; -- script viet hoa By tuanglit  mỗi thai GameServer thượng nhưng phát ra nhiều nhất hoàng kim vé số đếm 

function onPayTicket() 
if (IsCharged() ~= 1 ) then 
Say("Thật xin lỗi , ngài chưa sung trị giá , cho nên không cách nào tham gia nhã điển thịnh hội vé số hoạt động . ", 0) 
return 
end 
nCount = GetPayTicketCount(); 

if (nCount == 0 ) then 
Say("Thật xin lỗi , bây giờ không tới đổi vé số đích thời gian , xin/mời ngài ở Bắc Kinh thời gian sáng sớm 9 điểm đến ngày đó buổi tối 22 điểm tới đổi đi , cám ơn . ", 0) 
return 
end; 

Tab = {}; 

for i = 1, nCount + 1 do 
Tab[i] = GetQuestionTip(GetPayTicket(i)).."/OPAsk"; 
end; 

Tab[nCount + 1] = "不兑奖了/Cancel";
Say("您要兑那种哪种奖?", nCount + 1, Tab)
end; 

function OPAsk(nSel) 
	nQuestion, nBonus = GetPayTicket(nSel + 1);
if (nQuestion > 0 ) then 
nAnswer = GetQAnswer(nQuestion) 
if (nAnswer > 0) then 
if (nQuestion ~= 1000) then 
str = format("Cạnh đoán :%s , kết quả :%s , tiền thưởng :%d . ngài muốn đổi tưởng sao ?", GetQuestion(nQuestion), GetChoose(nQuestion, nAnswer), nBonus ) 
else 
lGold = GetByte(nAnswer, 1); 
lYing = GetByte(nAnswer,2); 
lTong = GetByte(nAnswer,3); 
str = format("Cạnh đoán :%s, kết quả : kim bài %d khối # ngân bài %d khối # đồng bài %d khối , tiền thưởng :%d . ngươi muốn đổi tưởng sao ?", GetQuestion(nQuestionI), lGold, lYing, lTong,nBonus) 
end 
Say(str, 2,"Đổi tưởng /OPOnPayFor","Không đổi tưởng /Cancel"); 
SetTaskTemp(TEMP_QID, nQuestion) 
end 
end 
end; 


function OPOnPayFor() 
nQuestion = GetTaskTemp(TEMP_QID) 
nTotal, nRight, nBonus = CheckTicket(75, nQuestion); 

if (nTotal == 0) then 
Say("Thật xin lỗi , ngài mua vé số không có đáp đối với , đón thêm nữa lệ , không muốn buông tha cho nga , có lẽ đại tưởng đang ở chờ ngài , hoàng kim trang bị đây #", 0) 
else 
nTotalBonus = nBonus * nRight 
local str = ""; 
if (nQuestion ~= 1000) then 
str = format("Ngài tổng cộng có %d tờ cái này loại tưởng phiếu , trong đó trung tưởng đích có %d tờ , lấy được tổng tiền thưởng vì %d, chúc mừng ngài ! nếu như ngài trung tưởng , chúng ta còn nghĩ tặng cho ngài hoàng kim vé số , bằng này vé số có thể sẽ đạt được một món hoàng kim trang bị nga . hoàng kim vé số đích khai tưởng nhật kỳ đang ở tối nay đích 22 điểm 30 đến 24 điểm . ", nTotal,nRight, nTotalBonus); 
else 
str = format("Ngài tổng cộng có %d tờ cái này loại tưởng phiếu , trong đó trung tưởng đích có %d tờ , lấy được tổng tiền thưởng vì %d, chúc mừng ngài ! nếu như ngài trung tưởng , chúng ta còn nghĩ tặng cho ngài hoàng kim vé số , bằng này vé số có thể sẽ đạt được một món lần này nhã điển thịnh hội đích hoàng kim trang bị đại tưởng ## khai tưởng nhật kỳ ở 9 tháng 1 ngày #9 tháng 2 ngày vãn 22 điểm 30 đến 24 điểm . ", nTotal,nRight, nTotalBonus); 
end 

local logstr = format("[Lottery] Acc:%s Role:%s Q:%d QSum:%d QWin:%d Bonus:%d", GetAccount(), GetName(), nQuestion, nTotal, nRight, nTotalBonus ) 
WriteLog(logstr); 
Earn(nTotalBonus); 
Say(str,0) 

for i = 1, nRight do 
item = AddItem(6,1,76, 1,0,0); 
LotteryId = getGoldLotteryID(); 
LotteryTime = getCurrTime(); 
SetSpecItemParam(item , 1, LotteryId) 
SetSpecItemParam(item , 2, LotteryTime) 
P3 = SetByte(GetByte(LotteryId, 3), 2, GetByte(LotteryId,4)) 
P4 = SetByte(GetByte(LotteryTime, 3), 2, GetByte(LotteryTime,4)) 
SetSpecItemParam(item , 3, P3) 
SetSpecItemParam(item , 4, P4) 
SetSpecItemParam(item, 5, nQuestion) 
if (nQuestion == 1000) then 
SetSpecItemParam(item, 5, 1000) 
UpdateSDBRecord("GoldLottery0901", LotteryId, LotteryTime, 0) -- script viet hoa By tuanglit  hoàng kim đại tưởng ghi chép vì 9 tháng 1 ngày đích vé số 
else 
UpdateSDBRecord("GoldLottery"..date("%m%d"),LotteryId, LotteryTime, 0) 
end 
SyncItem(item) 
end; 
end; 
end; 

function Cancel() 

end; 

function onPayforGoldLottery() 
local PayTab={}; 
if (tonumber(date("%m%d")) > 831 ) then 
Say("Thật xin lỗi , lần này nhã điển thịnh hội đích bình thường hoàng kim vé số đích đổi tưởng hoạt động đã kết thúc . ",0) 
return 
end 

	nIntervalDay = tonumber(date("%m%d")) - FIRSTDAY + 1;

if (nIntervalDay <=0) then 
return 
end 

for i = 1, nIntervalDay do 
		nMonth = floor((FIRSTDAY + nIntervalDay - i) / 100)
		nDay = mod(FIRSTDAY + nIntervalDay - i , 100)
PayTab[i] = nMonth.." tháng "..nDay.." ngày hoàng kim vé số /doPayforGold" 
end; 
	PayTab[nIntervalDay + 1] = "不用兑奖了/Cancel";
Say("Ngươi muốn đổi một ngày kia đích hoàng kim vé số đại tưởng ? ", getn(PayTab), PayTab); 
-- script viet hoa By tuanglit  Say("Vốn ngày trung tưởng đích hoàng kim vé số số vì ["..GetGlbValue(GOLD_TIMESTEMP).."-"..GetGlbValue(GOLD_SERIES).."], lấy được tưởng người có thể phải đến ngẫu nhiên lấy được hoàng kim trang bị một món # ngươi muốn đổi tưởng sao ? ", 2,"Tốt /doPayforGold","Không cần /Cancel") 
end 

function doPayforGold(nDay) 

ldate = tonumber(date("%m%d")) 

if (ldate > 831) then 
return 
end 

	nIntervalDay = ldate - FIRSTDAY + 1;

if (nIntervalDay <= 0) then 
return 
end 

nSel = nIntervalDay - nDay - 1; 
	dayGOLD_SERIES = GOLD_SERIES + nSel * 2;
	dayGOLD_TIMESTEMP = GOLD_TIMESTEMP + nSel * 2;

if ( GetGlbValue(dayGOLD_TIMESTEMP) == 0 ) then 
Say("Thật xin lỗi , trước mắt nên nhật kỳ đích hoàng kim vé số có thể chưa lái/mở ra , xin sau nữa đổi tưởng , cám ơn . ", 0) 
return 
end; 

nItem = FindSpecItemParam2(1, 76, GetGlbValue(dayGOLD_SERIES), GetGlbValue(dayGOLD_TIMESTEMP)); 
if (nItem > 0) then 
if (RemoveItemByIndex(nItem) > 0) then 
Say("Chúc mừng ngươi , ngươi hoàng kim vé số trung tưởng liễu , đạt được hoàng kim trang bị một món #", 0) 

			nMonth = floor((FIRSTDAY + nSel)/100);
			nDay = mod( (FIRSTDAY + nSel) , 100)

AddGoldItem(0, random(159,167)) 
Msg2Player("Chúc mừng ngươi đạt được hoàng kim trang bị một món #") 
			WriteLog(GetAccount()..","..GetName().."中了"..FIRSTDAY+nSel.."黄金彩票大奖，获得黄金装备一件。彩票ID"..GetGlbValue(dayGOLD_TIMESTEMP).."-".. GetGlbValue(dayGOLD_SERIES))
msg = " chúc mừng : nhà chơi "..GetName().." trung liễu "..nMonth.." tháng "..nDay.." ngày đích hoàng kim vé số đại tưởng , đạt được hoàng kim trang bị một món #"; 
AddGlobalCountNews(msg, 1); 
end 
else 
Say("Thật xin lỗi , trung tưởng số vì "..GetGlbValue(dayGOLD_TIMESTEMP).."-"..GetGlbValue(dayGOLD_SERIES).." , trên người ngươi khai tưởng đích hoàng kim vé số trung không có thất xứng đích trung tưởng dãy số . ", 0) 
end 
end; 



function doPayforGreateGold() 

nIntervalDay = 901 - FIRSTDAY; 

	dayGOLD_SERIES = GOLD_SERIES + nIntervalDay * 2;
	dayGOLD_TIMESTEMP = GOLD_TIMESTEMP + nIntervalDay * 2;

if ( GetGlbValue(dayGOLD_TIMESTEMP) == 0 ) then 
Say("Thật xin lỗi , trước mắt nhã điển thịnh hội cạnh đoán trúng nước tưởng bài đếm đích hoàng kim vé số trung tưởng số có thể chưa lái/mở ra , xin sau nữa đổi tưởng , cám ơn . ", 0) 
return 
end; 


nItem = FindSpecItemParam2(1, 76, GetGlbValue(dayGOLD_SERIES), GetGlbValue(dayGOLD_TIMESTEMP)); 
if (nItem > 0) then 
if (RemoveItemByIndex(nItem) > 0) then 
Say("Nhiệt liệt địa chúc mừng ngài , ngài đích hoàng kim vé số trung tưởng liễu , trung liễu áo vận hệ liệt hoạt động đích lớn nhất tưởng # đạt được nhã điển chi hồn # Bắc Kinh chi mộng cao cấp hoàng kim chiếc nhẫn một đôi #", 0) 
AddGoldItem(0, 141) 
AddGoldItem(0, 142) 
Msg2Player("Ngài đạt được nhã điển chi hồn # Bắc Kinh chi mộng một đôi hoàng kim chiếc nhẫn #") 
WriteLog(GetAccount()..","..GetName().." trung liễu áo vận Trung quốc đội tưởng bài đếm đích hoàng kim vé số đại tưởng , đạt được áo vận chiếc nhẫn trang bị một bộ . vé số ID"..GetGlbValue(dayGOLD_TIMESTEMP).."-".. GetGlbValue(dayGOLD_SERIES)) 
msg = " nhiệt liệt chúc mừng : nhà chơi "..GetName().." trung liễu nhã điển thịnh hội Trung quốc đội tưởng bài đếm cạnh đoán đích hoàng kim đại tưởng , đạt được nhã điển chi hồn # Bắc Kinh chi mộng cao cấp hoàng kim chiếc nhẫn một đôi #"; 
AddGlobalNews(msg); 
end 
else 
Say("Thật xin lỗi , trung tưởng số vì "..GetGlbValue(dayGOLD_TIMESTEMP).."-"..GetGlbValue(dayGOLD_SERIES).." , trên người ngươi khai tưởng đích hoàng kim vé số trung không có thất xứng đích trung tưởng dãy số . ", 0) 
end 
end; 



function getGoldLotteryID() 
local nMapCount = getn( arynCityMapID ); 
	local nCurrServerID = nMapCount + 1;
for i = 1, nMapCount do 
if( SubWorldID2Idx( arynCityMapID[i] ) >= 0 ) then -- script viet hoa By tuanglit  lợi dụng bản đồ có hay không tồn tại để phán đoán trước mặt là ở đâu một máy phục vụ khí thượng 
nCurrServerID = i; 
break; 
end 
end 
local nLotteryCount = GetGlbValue( GLBID_GOLD_LOTTERY_COUNT ); 
	SetGlbValue( GLBID_GOLD_LOTTERY_COUNT, nLotteryCount + 1 );
	return nMaxGoldLottery * ( nCurrServerID - 1 ) + nLotteryCount;
end 

function getCurrTime() 
return tonumber( date( "%m%d%H%M%S" ) ); 
end
