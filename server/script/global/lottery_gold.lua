-- script viet hoa By tuanglit  may mắn vé số 
-- script viet hoa By tuanglit  Fanghao Wu 
-- script viet hoa By tuanglit  2004.11.13 

LOTTERY_GOLD_TYPENAME = "lottery_gold"; -- script viet hoa By tuanglit  vé số tên , đối ứng \settings\lotterys.txt đích LOTTERY_NAME 
EXTPOINT_LOTTERY_GOLD = 3; -- script viet hoa By tuanglit  nhận lấy vé số phán đoán đích phát triển điểm đích biên số 
MONTH_CARD_EXTPOINT_COST = 2; -- script viet hoa By tuanglit  sung một tờ tháng tạp đẳng giới đích phát triển điểm đếm 
WEEK_CARD_EXTPOINT_COST = 1; -- script viet hoa By tuanglit  sung một tờ chu tạp đẳng giới đích phát triển điểm đếm 
MONTH_CARD_LOTTERY_ID_COUNT = 10; -- script viet hoa By tuanglit  tháng tạp đổi lấy vé số bao hàm đích dãy số đếm 
WEEK_CARD_LOTTERY_ID_COUNT = 5; -- script viet hoa By tuanglit  chu tạp đổi lấy vé số bao hàm đích dãy số đếm 


-- script viet hoa By tuanglit  phần thưởng thiết trí cách thức vì # { 
-- script viet hoa By tuanglit  " phần thưởng miêu tả ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { hậu chọn phần thưởng 1 tên , { hậu chọn phần thưởng 1 tham sổ }, hậu chọn phần thưởng 1 cá đếm , hậu chọn phần thưởng 1 rút trúng khái đếm }, 
-- script viet hoa By tuanglit  ... 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  thứ 1 kỳ #2004.11.22 - 2004.11.28#-- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit  
-- script viet hoa By tuanglit  FIRST_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  " an bang chi băng tinh thạch giây chuyền 1 con ", 
-- script viet hoa By tuanglit  { { " an bang chi băng tinh thạch giây chuyền ", { 4, 2549, 0, 164 }, 1, 1 }, } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  SECOND_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  "# võ lâm bí tịch #1 vốn ", 
-- script viet hoa By tuanglit  { { " võ lâm bí tịch ", { 6, 1, 26, 1, 0, 0, 0 }, 1, 1 }, } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  OTHER_PRIZE_AWARD1 = { 
-- script viet hoa By tuanglit  " tiên thảo lộ 10 cá ", 
-- script viet hoa By tuanglit  { { " tiên thảo lộ ", { 6, 1, 71, 1, 0, 0, 0 }, 10, 1 }, } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  OTHER_PRIZE_AWARD2 = { 
-- script viet hoa By tuanglit  " tiên thảo lộ 2 cá ", 
-- script viet hoa By tuanglit  { { " tiên thảo lộ ", { 6, 1, 71, 1, 0, 0, 0 }, 2, 1 }, } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  thứ 2 kỳ #2004.11.28 - 2004.12.05#-- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit  
-- script viet hoa By tuanglit  FIRST_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  " định nước hệ liệt hoàng kim trang bị ngẫu nhiên 1 món ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " định quốc chi lụa mỏng xanh trường sam ", { 0, 159 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " định quốc chi ô sa phát quan ", { 0, 160 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " định quốc chi xích quyên mềm ngoa ", { 0, 161 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " định quốc chi tử đằng hộ cổ tay ", { 0, 162 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " định quốc chi ngân tàm đai lưng ", { 0, 163 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  SECOND_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  "# võ lâm bí tịch #1 vốn ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " võ lâm bí tịch ", { 6, 1, 26, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  OTHER_PRIZE_AWARD1 = { 
-- script viet hoa By tuanglit  " thủy tinh hoặc đỏ thắm bảo thạch 1 cá ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " lan thủy tinh ", { 4, 238, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " tử thủy tinh ", { 4, 239, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " nước biếc tinh ", { 4, 240, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " đỏ thắm bảo thạch ", { 4, 353, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  OTHER_PRIZE_AWARD2 = { 
-- script viet hoa By tuanglit  " tiên thảo lộ 2 cá ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " tiên thảo lộ ", { 6, 1, 71, 1, 0, 0, 0 }, 2, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  thứ 3 kỳ #2004.12.05 - 2004.12.12#-- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit  
-- script viet hoa By tuanglit  FIRST_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  " kế nghiệp chi sấm đánh chui long súng 1 đem ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " kế nghiệp chi sấm đánh chui long súng ", { 0, 21 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  SECOND_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  " định quốc an bang hoàng kim trang bị 1 món ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " định quốc chi lụa mỏng xanh trường sam ", { 0, 159 }, 1, 10 }, 
-- script viet hoa By tuanglit  { " định quốc chi ô sa phát quan ", { 0, 160 }, 1, 8 }, 
-- script viet hoa By tuanglit  { " định quốc chi xích quyên mềm ngoa ", { 0, 161 }, 1, 14 }, 
-- script viet hoa By tuanglit  { " định quốc chi tử đằng hộ cổ tay ", { 0, 162 }, 1, 12 }, 
-- script viet hoa By tuanglit  { " định quốc chi ngân tàm đai lưng ", { 0, 163 }, 1, 14 }, 
-- script viet hoa By tuanglit  { " an bang chi băng tinh thạch giây chuyền ", { 0, 164 }, 1, 8 }, 
-- script viet hoa By tuanglit  { " an bang chi hoa cúc thạch chiếc nhẫn ", { 0, 165 }, 1, 12 }, 
-- script viet hoa By tuanglit  { " an bang chi điền hoàng thạch ngọc bội ", { 0, 166 }, 1, 12 }, 
-- script viet hoa By tuanglit  { " an bang chi máu gà thạch chiếc nhẫn ", { 0, 167 }, 1, 10 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  OTHER_PRIZE_AWARD1 = { 
-- script viet hoa By tuanglit  " thủy tinh hoặc đỏ thắm bảo thạch 1 cá ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " lan thủy tinh ", { 4, 238, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " tử thủy tinh ", { 4, 239, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " nước biếc tinh ", { 4, 240, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " đỏ thắm bảo thạch ", { 4, 353, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit  OTHER_PRIZE_AWARD2 = { 
-- script viet hoa By tuanglit  " tiên thảo lộ 2 cá ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " tiên thảo lộ ", { 6, 1, 71, 1, 0, 0, 0 }, 2, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 


-- script viet hoa By tuanglit  thứ 5 kỳ #2004.12.27 - 2005.01.02#-- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit -- script viet hoa By tuanglit  
-- script viet hoa By tuanglit FIRST_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  " các môn phái đại hoàng kim trang bị ngẫu nhiên một món ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " ma hoàng chi theo như ra hổ hạng vòng ", { 0, 107 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " cùng phong chi ba thanh phù ", { 0, 122 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " vô yểm chi tắm giống ngọc trừ ", { 0, 39 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " động sát chi bạch ngọc càn khôn bội ", { 0, 144 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " cùng thù chi hàng long cái y ", { 0, 92 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " u lông chi mực chu mềm lý ", { 0, 60 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit SECOND_PRIZE_AWARD = { 
-- script viet hoa By tuanglit  "# võ lâm bí tịch #1 vốn ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " võ lâm bí tịch ", { 6, 1, 26, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit OTHER_PRIZE_AWARD1 = { 
-- script viet hoa By tuanglit  " thủy tinh hoặc đỏ thắm bảo thạch 1 cá ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " lan thủy tinh ", { 4, 238, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " tử thủy tinh ", { 4, 239, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " nước biếc tinh ", { 4, 240, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  { " đỏ thắm bảo thạch ", { 4, 353, 1, 1, 0, 0, 0 }, 1, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 
-- script viet hoa By tuanglit OTHER_PRIZE_AWARD2 = { 
-- script viet hoa By tuanglit  " tiên thảo lộ 3 cá ", 
-- script viet hoa By tuanglit  { 
-- script viet hoa By tuanglit  { " tiên thảo lộ ", { 6, 1, 71, 1, 0, 0, 0 }, 3, 1 }, 
-- script viet hoa By tuanglit  } 
-- script viet hoa By tuanglit  }; 


-- script viet hoa By tuanglit  thứ 6 kỳ (2005.01.02 - 2005.01.09) 
FIRST_PRIZE_AWARD = { 
"An bang tinh thạch hạng liên 1 cái.", 
{ 
{ "An bang tinh thạch hạng liên", { 0, 164 }, 1, 1 }, 
} 
}; 
SECOND_PRIZE_AWARD = { 
"Tẩy Tủy Kinh 1 cái. ", 
{ 
{ " Tẩy Tủy Kinh ", { 6, 1, 22, 1, 0, 0, 0 }, 1, 1 }, 
} 
}; 
OTHER_PRIZE_AWARD1 = { 
"Đại bạch cầu hoàn 3 cái", 
{ 
{ "Đại bạch cầu hoàn", { 6, 1, 130, 1, 0, 0, 0 }, 3, 1 }, 
} 
}; 
OTHER_PRIZE_AWARD2 = { 
"Đại bạch cầu hoàn 1 cái.", 
{ 
{ "Đại bạch cầu hoàn", { 6, 1, 130, 1, 0, 0, 0 }, 1, 1 }, 
} 
}; 

-- script viet hoa By tuanglit  may mắn vé số thực đơn hạng 
function onLotteryGold() 
Say( "Lễ quan : Xin chào, cảm ơn mọi người đã ủng hộ chúng tôi, kể từ ngày 22-11-2014 hoạt động xổ số may mắn sẽ khai mở. Cứ chủ nhật hàng tuần, bạn sẽ nhận được phần thưởng phong phú. Nếu bạn không có bất kì câu hỏi , bạn có thể thấy một lời giải thích vế xổ số may mắn ", 5,"Nhận lấy vé số may mắn/onLotteryGold_Gain","Tuyên bố vé số may mắn/onLotteryGold_Prize","Kiểm tra vé số may mắn/onLotteryGold_QueryPrize", " Liên quan tới vé số may mắn/onLotteryGold_About","Ta chẳng quá ghé thăm một chút /onCancel" ); 
end 

-- script viet hoa By tuanglit  không phải là Dương Châu đích lễ quan đích đối thoại 
function onLotteryGoldEx() 
Say( "Lễ quan : Xin chào , cảm ơn mọi người đã ủng hộ chúng tôi, kể từ ngày 22-11-2014 hoạt động xổ số may mắn sẽ khai mở. Cứ chủ nhật hàng tuần, bạn sẽ nhận được phần thưởng phong phú. ngài đem đạt được chúng ta đưa ra đích các loại phong phú phần thưởng , Chỉ diễn ra sự kiện ở: <color=red> Dương Châu <color> đến tìm lễ quan để tiến hành.",0); 
end 

-- script viet hoa By tuanglit  nhận lấy may mắn vé số 
function onLotteryGold_Gain() 

Say( "Lễ quan : Hiện nay đã phát hành xổ số kiến thiến, xin hãy chú ý về thời gian", 1,"Ta biết, cảm ơn/main"); 
do return end 

local nWeekDay = tonumber( date( "%w" ) ); 
local nHour = tonumber( date( "%H" ) ); 
if( nWeekDay == 0 and nHour >= 8 and nHour < 11 ) then 
Say( "Lễ quan : Rất xin lỗi, Chủ nhật hàng tuần từ 8:00 đến 11:00 thời gian để trao đổi xổ số, hãy xem hoạt động “ Vé số may mắn ” , đa tạ hợp tác . ", 1,"Ta biết rồi, cám ơn/onLotteryGold" ); 
do return end 
end 
local nEPValue = GetExtPoint( EXTPOINT_LOTTERY_GOLD ); 
local nMonthCardCount = 0; 
local nWeekCardCount = 0; 
local nMonthLotteryCount = 0; 
local nWeekLotteryCount = 0; 
local szSayContent = ""; 

if( nEPValue >= WEEK_CARD_EXTPOINT_COST ) then 
nMonthCardCount = floor( nEPValue / MONTH_CARD_EXTPOINT_COST ); 
nWeekCardCount = floor( mod( nEPValue, MONTH_CARD_EXTPOINT_COST ) / WEEK_CARD_EXTPOINT_COST ); 
szSayContent = "<#>Lễ quan : ngài có thể nhận lấy "; 
if( nMonthCardCount > 0 ) then 
szSayContent = szSayContent.." <color=yellow>"..nMonthCardCount.."<#><color> 10 vé số ngẫu nhiên trong gói."; 
end 
if( nWeekCardCount > 0 ) then 
if( nMonthCardCount > 0 ) then 
szSayContent = szSayContent.."<#>và "; 
end 
szSayContent = szSayContent.." <color=yellow>"..nWeekCardCount.."<#><color> 5 số ngẫu nhiên trong gói."; 
end 
szSayContent = szSayContent.."<#> Hãy dọn dẹp hành trang, hãy chắc chắn rằng vẫn đủ chứa vé số, không để cho người khác lấy."; 
		if( nMonthCardCount + nWeekCardCount > 10 ) then
Say( szSayContent, 4,"Hành trang đã đủ/onLotteryGold_Gain_All","Hành trang không đủ chỗ trống, ta đưa 10 vé số đầu tiên/onLotteryGold_Gain_10","Hành trang không đủ chỗ trống, ta đưa trước 1 vé số /onLotteryGold_Gain_1","Tôi sẽ sắp xếp hành trang/onCancel" ); 
else 
Say( szSayContent, 3,"Hành trang đã đủ/onLotteryGold_Gain_All","Hành trang không đủ chỗ trống , ta đưa trước 1 vé số/onLotteryGold_Gain_1","Tôi sẽ sắp xếp hành trang/onCancel" ); 
end 
else 
Say( "Lễ quan : Thật xin lỗi, bạn chưa mua hoặc bạn đã nhận vé số rồi, Hoạt động này là một ưu đại đặc biệt bạn có thể nhận được bạc và trang bị, bạn hãy suy nghĩ thật kỷ.", 0 ); 
end 
end 

-- script viet hoa By tuanglit  nhận lấy may mắn vé số - xác nhận nhận lấy toàn bộ vé số 
function onLotteryGold_Gain_All() 
onLotteryGold_Gain_Count( 0 ); 
end 

-- script viet hoa By tuanglit  nhận lấy may mắn vé số - xác nhận nhận lấy 10 tờ vé số 
function onLotteryGold_Gain_10() 
onLotteryGold_Gain_Count( 10 ); 
end 

-- script viet hoa By tuanglit  nhận lấy may mắn vé số - xác nhận nhận lấy 1 tờ vé số 
function onLotteryGold_Gain_1() 
onLotteryGold_Gain_Count( 1 ); 
end 

-- script viet hoa By tuanglit  nhận lấy may mắn vé số - xác nhận nhận lấy chỉ định số mục đích vé số #0 bày tỏ nhận lấy toàn bộ # 
function onLotteryGold_Gain_Count( nLotteryCount ) 
local nEPValue = GetExtPoint( EXTPOINT_LOTTERY_GOLD ); 
local nMonthCardCount = 0; 
local nWeekCardCount = 0; 
local nMonthLotteryCount = 0; 
local nWeekLotteryCount = 0; 

if( nEPValue >= WEEK_CARD_EXTPOINT_COST ) then 
nMonthCardCount = floor( nEPValue / MONTH_CARD_EXTPOINT_COST ); 
nWeekCardCount = floor( mod( nEPValue, MONTH_CARD_EXTPOINT_COST ) / WEEK_CARD_EXTPOINT_COST ); 
if( nLotteryCount == 0 ) then 
			nLotteryCount = nMonthCardCount + nWeekCardCount;
end 
for i = 1, nMonthCardCount do 
if( i > nLotteryCount ) then 
break; 
end 
if( Lottery_GenerateItem( LOTTERY_GOLD_TYPENAME, MONTH_CARD_LOTTERY_ID_COUNT ) == 1 ) then 
				nMonthLotteryCount = nMonthLotteryCount + 1;
PayExtPoint( EXTPOINT_LOTTERY_GOLD, MONTH_CARD_EXTPOINT_COST ); 
end 
end 
for i = 1, nWeekCardCount do 
			if( ( nMonthLotteryCount + i ) > nLotteryCount ) then
break; 
end 
if( Lottery_GenerateItem( LOTTERY_GOLD_TYPENAME, WEEK_CARD_LOTTERY_ID_COUNT ) == 1 ) then 
				nWeekLotteryCount = nWeekLotteryCount + 1;
PayExtPoint( EXTPOINT_LOTTERY_GOLD, WEEK_CARD_EXTPOINT_COST ); 
end 
end 

		if( ( nMonthLotteryCount + nWeekLotteryCount ) > 0 ) then
szSayContent = "<#> lễ quan # ngài đã nhận lấy "; 
if( nMonthLotteryCount > 0 ) then 
szSayContent = szSayContent.." <color=yellow>"..nMonthLotteryCount.."<#><color> tờ 10 ngẫu nhiên dãy số đích bộ/vỏ phiếu "; 
end 
if( nWeekLotteryCount > 0 ) then 
if( nMonthLotteryCount > 0 ) then 
szSayContent = szSayContent.."<#> cùng "; 
end 
szSayContent = szSayContent.." <color=yellow>"..nWeekLotteryCount.."<#><color> tờ 5 ngẫu nhiên dãy số đích bộ/vỏ phiếu "; 
end 
szSayContent = szSayContent.."<#> , xin/mời ở Bắc Kinh thời gian vốn chủ nhật sáng sớm 11#00 khi đến chủ nhật sáng sớm 11#00 giữa tới đổi tưởng đi . "; 
			if( ( nMonthLotteryCount + nWeekLotteryCount ) < ( nMonthCardCount + nWeekCardCount ) ) then
szSayContent = szSayContent.."<#> ngài còn có mấy tờ vé số ở ta đây mà , chớ quên ở vốn chủ nhật 8#00 tới trước dẫn đi nga . "; 
end 
Say( szSayContent, 0 ); 

			Msg2Player( "<#>您获得了"..(nMonthLotteryCount+nWeekLotteryCount).."<#>张幸运彩票" );
WriteLog( format( "[%s] %s(%s) nhận lấy %d tờ 10 dãy số vé số %d tờ 5 dãy số vé số \r\n", date("%Y-%m-%d %H:%M:%S"), GetAccount(), GetName(), nMonthLotteryCount, nWeekLotteryCount ) ); 
else 
Say( " lễ quan # may mắn vé số tạm thời không cách nào nhận lấy , xin hậu thử lại , cám ơn . ", 0 ); 
end 
end 
end 

-- script viet hoa By tuanglit  may mắn vé số đổi tưởng 
function onLotteryGold_Prize() 

Say(" lễ quan # thượng đồng thời vé số không có phát được nga , cụ thể phát được thời gian kính xin ngài ở lâu ý . ",0) 
do return end 

local nPrizeIssueID = Lottery_GetLatestPrizeInfo( LOTTERY_GOLD_TYPENAME ); 
if( nPrizeIssueID > 0 ) then 
Say( "<#><color=yellow> thứ "..format( "%03d", nPrizeIssueID ).."<#> kỳ may mắn vé số phần thưởng <color>#\n nhất đẳng tưởng #"..FIRST_PRIZE_AWARD[1].."<#>\n nhị đẳng tưởng #"..SECOND_PRIZE_AWARD[1].."<#>\n kỷ niệm tưởng #[ đại bộ/vỏ phiếu ]"..OTHER_PRIZE_AWARD1[1].."<#> [ tiểu bộ/vỏ phiếu ]"..OTHER_PRIZE_AWARD2[1].."<#>\n<color=red> chú # bởi vì phần thưởng số lượng khá nhiều , ở đổi tưởng trước xin chú ý sửa sang lại túi đeo lưng , bảo đảm có đầy đủ không gian để đưa phần thưởng . đề nghị không muốn một lần đổi quá nhiều vé số . <color>", 2,"Không thành vấn đề , túi đeo lưng có đầy đủ không gian /onLotteryGold_Prize_Check","Ta nữa sửa sang một chút túi đeo lưng đi /onCancel" ); 
else 
Say("May mắn vé số chưa khai tưởng , xin/mời với vốn chủ nhật buổi sáng 11:00 sau trở lại đi , cám ơn . ", 1,"Ta biết , cám ơn /onLotteryGold" ); 
end 
end 

-- script viet hoa By tuanglit  may mắn vé số đổi tưởng - vé số đổi tưởng giới mặt 
function onLotteryGold_Prize_Check() 

local nPrizeIssueID = Lottery_GetLatestPrizeInfo( LOTTERY_GOLD_TYPENAME ); 
GiveItemUI("Thứ "..format( "%03d", nPrizeIssueID ).." kỳ may mắn vé số đổi tưởng ", " lễ quan # xin/mời đem tới đổi tưởng thời gian vé số thả vào giới này mặt trung , chúng ta đem đem ngài đạt được đích phần thưởng tự động bỏ vào ngài đích vật phẩm lan . nếu vé số đã qua kỳ , thì không pháp đổi . <color=white> chú # bởi vì phần thưởng số lượng khá nhiều , không muốn một lần đổi quá nhiều vé số , để ngừa túi đeo lưng không gian chưa đủ , phần thưởng rơi xuống . <color>", "onLotteryGold_Prize_Confirm", "onCancel" ); 
end 

-- script viet hoa By tuanglit  may mắn vé số đổi tưởng - vé số đổi tưởng giới mặt “ xác định ” trở về điều hàm số 
function onLotteryGold_Prize_Confirm( nCount ) 
local nLotteryItemIndex, nLotteryIDCount, nPrize1Count, nPrize2Count, nPrize1TotalCount, nPrize2TotalCount, nOtherPrizeTotalCount; 
local nLotteryItemCount = 0; 
local nPrize1TotalCount = 0; 
local nPrize2TotalCount = 0; 
local nOtherPrizeTotalCount = 0; 
local szHeOrShe; 

if( GetSex() == 1 ) then 
szHeOrShe = " nàng "; 
else 
szHeOrShe = " hắn "; 
end 

for i = 1, nCount do 
local nLotteryItemIndex = GetGiveItemUnit( i ); 
local nLotteryIssueID = GetItemParam( nLotteryItemIndex, 1 ); 
local nLotteryIDCount, nPrize1Count, nPrize2Count = Lottery_CheckPrize( LOTTERY_GOLD_TYPENAME, nLotteryItemIndex ); 
local nRandAwardIdx; 

if( nLotteryIDCount > 0 ) then 
			nLotteryItemCount = nLotteryItemCount + 1;
if( RemoveItemByIndex( nLotteryItemIndex ) == 1 ) then 
if( nPrize1Count > 0 or nPrize2Count > 0 ) then 
for j = 1, nPrize1Count do 
local aryProbability = {}; 
for k = 1, getn( FIRST_PRIZE_AWARD[2] ) do 
aryProbability[k] = FIRST_PRIZE_AWARD[2][k][4]; 
end 
nRandAwardIdx = randByProbability( aryProbability ); 
for k = 1, FIRST_PRIZE_AWARD[2][nRandAwardIdx][3] do 
addAward( FIRST_PRIZE_AWARD[2][nRandAwardIdx][2] ); 
end 
Lottery_WriteLog( LOTTERY_GOLD_TYPENAME, format( "[%s] %s(%s) nhận lấy thứ %d kỳ đích nhất đẳng tưởng phần thưởng %d cá %s\r\n", date("%Y-%m-%d %H:%M:%S"), GetAccount(), GetName(), nLotteryIssueID, FIRST_PRIZE_AWARD[2][nRandAwardIdx][3], FIRST_PRIZE_AWARD[2][nRandAwardIdx][1] ) ); 
Msg2Player( "<#> ngài thu được "..FIRST_PRIZE_AWARD[2][nRandAwardIdx][3].."<#> cá "..FIRST_PRIZE_AWARD[2][nRandAwardIdx][1] ); 
AddGlobalNews( "<#> đặc tin tức tốt , "..GetName().."<#> ở Dương Châu đích lễ quan chỗ sở nhận lấy đích thứ "..format("%03d", nLotteryIssueID).."<#> kỳ may mắn vé số trung phải nhất đẳng tưởng , đạt được "..FIRST_PRIZE_AWARD[2][nRandAwardIdx][1]..FIRST_PRIZE_AWARD[2][nRandAwardIdx][3].."<#> món , để cho chúng ta trung tâm chúc phúc "..szHeOrShe.."<#> . chúng ta mong đợi sự tham dự của ngài , cám ơn . "); 
end 
for j = 1, nPrize2Count do 
local aryProbability = {}; 
for k = 1, getn( SECOND_PRIZE_AWARD[2] ) do 
aryProbability[k] = SECOND_PRIZE_AWARD[2][k][4]; 
end 
nRandAwardIdx = randByProbability( aryProbability ); 
for k = 1, SECOND_PRIZE_AWARD[2][nRandAwardIdx][3] do 
addAward( SECOND_PRIZE_AWARD[2][nRandAwardIdx][2] ); 
end 
Lottery_WriteLog( LOTTERY_GOLD_TYPENAME, format( "[%s] %s(%s) nhận lấy thứ %d kỳ đích nhị đẳng tưởng phần thưởng %d cá %s\r\n", date("%Y-%m-%d %H:%M:%S"), GetAccount(), GetName(), nLotteryIssueID, SECOND_PRIZE_AWARD[2][nRandAwardIdx][3], SECOND_PRIZE_AWARD[2][nRandAwardIdx][1] ) ); 
Msg2Player( "<#> ngài thu được "..SECOND_PRIZE_AWARD[2][nRandAwardIdx][3].."<#> cá "..SECOND_PRIZE_AWARD[2][nRandAwardIdx][1] ); 
AddGlobalNews( format("Đặc tin tức tốt , %s ở Dương Châu đích lễ quan chỗ sở nhận lấy đích thứ %03d kỳ may mắn vé số trung phải nhị đẳng tưởng , đạt được %s%d cá , để cho chúng ta trung tâm chúc phúc %s . chúng ta mong đợi sự tham dự của ngài , cám ơn . ", GetName(), nLotteryIssueID, SECOND_PRIZE_AWARD[2][nRandAwardIdx][1], SECOND_PRIZE_AWARD[2][nRandAwardIdx][3], szHeOrShe ) ); 
end 
					nPrize1TotalCount = nPrize1TotalCount + nPrize1Count;
					nPrize2TotalCount = nPrize2TotalCount + nPrize2Count;
else 
if( nLotteryIDCount == 10 ) then 
local aryProbability = {}; 
for k = 1, getn( OTHER_PRIZE_AWARD1[2] ) do 
aryProbability[k] = OTHER_PRIZE_AWARD1[2][k][4]; 
end 
nRandAwardIdx = randByProbability( aryProbability ); 
for j = 1, OTHER_PRIZE_AWARD1[2][nRandAwardIdx][3] do 
addAward( OTHER_PRIZE_AWARD1[2][nRandAwardIdx][2] ); 
end 
WriteLog( format( "[%s] %s(%s) nhận lấy thứ %d kỳ đích tam đẳng tưởng đại bộ/vỏ phiếu phần thưởng %d cá %s\r\n", date("%Y-%m-%d %H:%M:%S"), GetAccount(), GetName(), nLotteryIssueID, OTHER_PRIZE_AWARD1[2][nRandAwardIdx][3], OTHER_PRIZE_AWARD1[2][nRandAwardIdx][1] ) ); 
Msg2Player( "<#> ngài thu được "..OTHER_PRIZE_AWARD1[2][nRandAwardIdx][3].."<#> cá "..OTHER_PRIZE_AWARD1[2][nRandAwardIdx][1] ); 
else 
local aryProbability = {}; 
for k = 1, getn( OTHER_PRIZE_AWARD2[2] ) do 
aryProbability[k] = OTHER_PRIZE_AWARD2[2][k][4]; 
end 
nRandAwardIdx = randByProbability( aryProbability ); 
for j = 1, OTHER_PRIZE_AWARD2[2][nRandAwardIdx][3] do 
addAward( OTHER_PRIZE_AWARD2[2][nRandAwardIdx][2] ); 
end 
WriteLog( format( "[%s] %s(%s) nhận lấy thứ %d kỳ đích tam đẳng tưởng tiểu bộ/vỏ phiếu phần thưởng %d cá %s\r\n", date("%Y-%m-%d %H:%M:%S"), GetAccount(), GetName(), nLotteryIssueID, OTHER_PRIZE_AWARD2[2][nRandAwardIdx][3], OTHER_PRIZE_AWARD2[2][nRandAwardIdx][1] ) ); 
Msg2Player( "<#> ngài thu được "..OTHER_PRIZE_AWARD2[2][nRandAwardIdx][3].."<#> cá "..OTHER_PRIZE_AWARD2[2][nRandAwardIdx][1] ); 
end 
					nOtherPrizeTotalCount = nOtherPrizeTotalCount + 1;
end 
end 
end 
end 
if( nLotteryItemCount > 0 ) then 
local szPrizeResultContent = " Lễ quan : Chúc mừng ngài, ở ngài đổi đích vé số trung bắn trúng liễu <color=yellow>" 
if( nPrize1TotalCount > 0 ) then 
szPrizeResultContent = szPrizeResultContent.."<#> nhất đẳng tưởng "..nPrize1TotalCount.."<#> cá "; 
end 
if( nPrize2TotalCount > 0 ) then 
szPrizeResultContent = szPrizeResultContent.."<#> nhị đẳng tưởng "..nPrize2TotalCount.."<#> cá "; 
end 
if( nOtherPrizeTotalCount > 0 ) then 
szPrizeResultContent = szPrizeResultContent.."<#> kỷ niệm tưởng "..nOtherPrizeTotalCount.."<#> cá "; 
end 
szPrizeResultContent = szPrizeResultContent.."<color>" 
Say( szPrizeResultContent, 0 ); 
else 
Say("Xin/mời kiểm tra ngài để đưa chính là hữu hiệu đổi tưởng kỳ bên trong đích may mắn vé số ", 3,"Mới vừa rồi lầm , ta lần nữa để đi /onLotteryGold_Prize","Ta muốn nhìn một chút trung tưởng vé số dãy số /onLotteryGold_QueryPrize","Ta không có muốn đổi đích vé số , lần sau trở lại đi /onCancel" ); 
end 
end 

-- script viet hoa By tuanglit  tuần tra thượng kỳ trung tưởng dãy số 
function onLotteryGold_QueryPrize() 


Say("Lễ quan : thượng đồng thời vé số không có phát được nga , cụ thể phát được thời gian kính xin ngài ở lâu ý . ",0) 
do return end 

local szResultPrize1, szResultPrize2; 
local nPrizeIssueID, nPrize1Count, nPrize2Count; 
local aryaryszPrize1ID = {}; 
local aryaryszPrize2ID = {}; 

nPrizeIssueID, aryaryszPrize1ID, aryaryszPrize2ID = Lottery_GetLatestPrizeInfo( LOTTERY_GOLD_TYPENAME ); 
nPrize1Count = getn( aryaryszPrize1ID ); 
nPrize2Count = getn( aryaryszPrize2ID ); 
if( nPrizeIssueID > 0 ) then 
for i = 1, nPrize1Count do 
if( aryaryszPrize1ID[i] == nil or tonumber( aryaryszPrize1ID[i] ) < 0 ) then 
aryaryszPrize1ID[i] = " ( vô ích ) "; 
end 
end 
for i = 1, nPrize2Count do 
if( aryaryszPrize2ID[i] == nil or tonumber( aryaryszPrize2ID[i] ) < 0 ) then 
aryaryszPrize2ID[i] = " ( vô ích ) "; 
end 
end 
szResultPrize1 = "<#> thượng kỳ (<color=red> thứ "..format( "%03d", nPrizeIssueID ).."<#><color>) kỳ may mắn vé số trung thải tin tức \n"; 
szResultPrize1 = szResultPrize1.."<#><color=yellow> nhất đẳng tưởng <color> may mắn dãy số #\n<color=yellow>"; 
for i = 1, nPrize1Count do 
szResultPrize1 = szResultPrize1..aryaryszPrize1ID[i].." "; 
end 
szResultPrize2 = "<#> thượng kỳ (<color=red> thứ "..format( "%03d", nPrizeIssueID ).."<#><color>) kỳ may mắn vé số trung thải tin tức \n"; 
szResultPrize2 = szResultPrize2.."<#><color=yellow> nhị đẳng tưởng <color> may mắn dãy số #\n<color=yellow>"; 
for i = 1, nPrize2Count do 
szResultPrize2 = szResultPrize2..aryaryszPrize2ID[i].." "; 
if( mod( i, 7 ) == 0 ) then 
szResultPrize2 = szResultPrize2.."\n"; 
end 
end 
Talk( 2, "onLoteryGold", szResultPrize1, szResultPrize2 ); 
else 
Say("May mắn vé số chưa khai tưởng , xin/mời với <color=yellow> vốn chủ nhật 11#00<color> sau trở lại tuần tra , cám ơn . ", 1,"Ta biết , cám ơn /onLotteryGold" ); 
end 
end 

-- script viet hoa By tuanglit  liên quan tới may mắn vé số 
function onLotteryGold_About() 
Talk( 3, "", " lễ quan # may mắn vé số nầy đây bộ/vỏ phiếu phương thức tặng cho ngài , mỗi sung trị giá một tờ 30 nguyên sung trị giá tạp đạt được 1 tờ bộ/vỏ phiếu , phiếu bên trong bao hàm <color=yellow>10<color> cá ngẫu nhiên dãy số . mỗi sung trị giá một tờ 10 nguyên sung trị giá tạp đạt được 1 tờ bộ/vỏ phiếu , phiếu bên trong bao hàm <color=yellow>5<color> cá ngẫu nhiên dãy số . ", " lễ quan # cho phép sung tạp nhận lấy vé số đích thời gian là # mỗi kỳ vé số ở nên vé số phát được <color=yellow> chủ nhật sáng sớm 11#00 tới cuối tuần ngày sáng sớm 8#00<color> nhận lấy . <color=red> mà mỗi tuần ngày đích sáng sớm 8#00 tới 11#00, sở sung đích tạp không thể nhận lấy vé số . <color>", " lễ quan # ở chủ nhật sáng sớm 11#00 chúng ta đem thông báo khi kỳ trung tưởng dãy số , ngài ở đạt được vé số sau nhưng căn cứ phiếu mặt đích đổi tưởng thời gian cùng mình đích ngẫu nhiên dãy số tới đổi phần thưởng . " ); 
end 

-- script viet hoa By tuanglit  vốn kỳ vé số khai tưởng cũng khởi động mới đồng thời vé số #SystemTask mỗi ngày định lúc điều dụng # 
function onLotteryGold_UpdateIssue() 

do return end; 

local nLotteryLatestIssueID = Lottery_UpdateIssue( LOTTERY_GOLD_TYPENAME ); 
if( nLotteryLatestIssueID > 0 ) then 
local nPrizeIssueID, nPrize1Count, nPrize2Count; 
local aryszPrize1ID = {}; 
local aryszPrize2ID = {}; 

nPrizeIssueID, aryaryszPrize1ID, aryaryszPrize2ID = Lottery_GetLatestPrizeInfo( LOTTERY_GOLD_TYPENAME ); 
nPrize1Count = getn( aryaryszPrize1ID ); 
nPrize2Count = getn( aryaryszPrize2ID ); 
if( nPrizeIssueID > 0 ) then 
for i = 1, nPrize1Count do 
if( aryaryszPrize1ID[i] == nil or tonumber( aryaryszPrize1ID[i] ) < 0 ) then 
aryaryszPrize1ID[i] = " ( vô ích ) "; 
end 
end 
for i = 1, nPrize2Count do 
if( aryaryszPrize2ID[i] == nil or tonumber( aryaryszPrize2ID[i] ) < 0 ) then 
aryaryszPrize2ID[i] = " ( vô ích ) "; 
end 
end 
local szNewsContent = "<#> số bên ngoài # số bên ngoài # thứ "..format( "%03d", nPrizeIssueID ).."<#> kỳ may mắn vé số khai tưởng nữa/rồi # nhất đẳng tưởng may mắn mã số là "; 
for i = 1, nPrize1Count do 
szNewsContent = szNewsContent..aryaryszPrize1ID[i].." "; 
end 
szNewsContent = szNewsContent.."<#> , nhị đẳng tưởng may mắn mã số là "; 
for i = 1, nPrize2Count do 
szNewsContent = szNewsContent..aryaryszPrize2ID[i].." "; 
end 
szNewsContent = szNewsContent.."<#> . vốn kỳ nhất đẳng tưởng phải chủ tướng đạt được "..FIRST_PRIZE_AWARD[1].."<#> # nhị đẳng tưởng phải chủ tướng đạt được "..SECOND_PRIZE_AWARD[1].."<#> # mọi người vội vàng tra đối với mình một chút đích vé số , cũng kịp thời đến Dương Châu lễ quan chỗ nhận lấy phần thưởng #"; 
AddGlobalCountNews( szNewsContent, 3 ); 
end 
end 
end 

-- script viet hoa By tuanglit  hủy bỏ 
function onCancel() 
end 

-- script viet hoa By tuanglit  căn cứ nhược kiền cá chỉ định xác suất đích chọn hạng ngẫu nhiên chọn lựa một hạng 
function randByProbability( aryProbability ) 
local nRandNum; 
local nSum = 0; 
local nArgCount = getn( aryProbability ); 
for i = 1, nArgCount do 
		nSum = nSum + aryProbability[i];
end 
	nRandNum = mod( random( nSum ) + random( 191 ), nSum ) + 1;
for i = nArgCount, 1, -1 do 
nSum = nSum - aryProbability[i]; 
if( nRandNum > nSum ) then 
return i; 
end 
end 
end 

-- script viet hoa By tuanglit  cho nhà chơi chỉ định tham sổ đích phần thưởng 
function addAward( aryAwardParam ) 
local nAwardParamCount = getn( aryAwardParam ); 
if( nAwardParamCount == 2 ) then 
return AddGoldItem( aryAwardParam[1], aryAwardParam[2] ); 
elseif( nAwardParamCount == 4 ) then 
return AddVerGoldItem( aryAwardParam[1], aryAwardParam[2], aryAwardParam[3], aryAwardParam[4] ); 
elseif( nAwardParamCount == 7 ) then 
return AddItem( aryAwardParam[1], aryAwardParam[2],aryAwardParam[3], aryAwardParam[4], aryAwardParam[5], aryAwardParam[6], aryAwardParam[7] ); 
end 
return 0; 
end
