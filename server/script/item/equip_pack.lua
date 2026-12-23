
-- script viet hoa By http://tranhba.com  ====================== văn kiện tin tức ====================== 

-- script viet hoa By http://tranhba.com  kiếm hiệp tình duyên online IB phục vụ khí ngũ hành trang bị lễ túi chân bổn văn món 
-- script viet hoa By http://tranhba.com  Edited by peres 
-- script viet hoa By http://tranhba.com  2006/10/26 PM 11:51 

-- script viet hoa By http://tranhba.com  tựu như cùng nàng cười cho tới bây giờ đều không phải là đại biểu vui vẻ , 
-- script viet hoa By http://tranhba.com  nàng khóc thút thít cũng không có bất kỳ ý vị . 
-- script viet hoa By http://tranhba.com  nàng nói , tốt lắm . 
-- script viet hoa By http://tranhba.com  chúng ta nói một hồi thoại đi . 
-- script viet hoa By http://tranhba.com  cầm quần cùng áo lót , vô cùng trầm tĩnh địa từng cái từng cái mặc vào . 
-- script viet hoa By http://tranhba.com  thái độ có rõ ràng sinh sơ , phảng phất muốn lui trở về thế giới của nàng trong đi . 

-- script viet hoa By http://tranhba.com  ====================================================== 

aryFiveEquip = { 

[1267]={"Thép kiếm ", 0,0,0,10}, 
[1268]={"Gió lớn đao ", 0,0,1,10}, 
[1269]={"Kim cô ca tụng ", 0,0,2,10}, 
[1270]={"Xé trời kích ", 0,0,3,10}, 
[1271]={"Xé trời chùy ", 0,0,4,10}, 
[1272]={"Bá vương phiêu ", 0,1,0,10}, 
[1273]={"Bể tháng đao ", 0,1,1,10}, 
[1274]={"Khổng tước linh ", 0,1,2,10}, 
[1275]={" long phượng huyết ngọc trạc ", 0,8,0,10}, 
[1276]={"Thiên tàm hộ cổ tay ", 0,8,1,10}, 
[1277]={"Thông thiên phát quan ", 0,7,3,10}, 
[1278]={"Giấu ngày khôi ", 0,7,4,10}, 
[1279]={"Huyền tê mặt nạ ", 0,7,9,10}, 
[1280]={"Thanh tinh sai ", 0,7,12,10}, 
[1281]={"Thiên tàm đai lưng ", 0,6,0,10}, 
[1282]={"Bạch kim đai lưng ", 0,6,1,10}, 
[1283]={"Thiên tàm ngoa ", 0,5,1,10}, 
[1284]={"Bay phượng ngoa ", 0,5,3,10}, 

}; 


function main(nIndex) 
local nGenre,nDetail,nParticular,nLevel,nGoodsFive,nLuck = GetItemProp(nIndex); 
local i=0; 
if aryFiveEquip[nParticular] then 
for i=0,4 do 
AddItem(aryFiveEquip[nParticular][2], 
aryFiveEquip[nParticular][3], 
aryFiveEquip[nParticular][4], 
aryFiveEquip[nParticular][5], 
i, 
0,0); 
end; 
Msg2Player("Ngài lấy được một bộ ngũ hành đích <color=yellow>"..aryFiveEquip[nParticular][1].."<color>#"); 
WriteLog("[ ngũ hành trang bị nhiệm vụ lễ túi ]"..date("[%y năm %m tháng %d ngày %H lúc %M phân ]").."[ trương mục #"..GetAccount().."][ vai trò #"..GetName().."] mở ra một "..aryFiveEquip[nParticular][1].." lễ túi . "); 
else 
Say("Ngươi mua là một không có hiệu quả đích ngũ hành lễ túi #", 0); 
return 1; 
end; 
return 0; 
end; 
