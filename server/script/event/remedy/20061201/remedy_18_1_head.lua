
-- script viet hoa By http://tranhba.com  ====================== văn kiện tin tức ====================== 

-- script viet hoa By http://tranhba.com  kiếm hiệp tình duyên online 9-1 kinh nghiệm bồi thường hoạt động đầu văn kiện 
-- script viet hoa By http://tranhba.com  Edited by peres 
-- script viet hoa By http://tranhba.com  2006/10/30 PM 11:19 

-- script viet hoa By http://tranhba.com  chỉ có hắn và nàng hai người 
-- script viet hoa By http://tranhba.com  bọn họ yêu nhau 
-- script viet hoa By http://tranhba.com  nàng nhớ 
-- script viet hoa By http://tranhba.com  tay của hắn vuốt ve ở da của nàng thượng đích ôn tình 
-- script viet hoa By http://tranhba.com  hắn hôn giống như điểu bầy ở trên trời xẹt qua 
-- script viet hoa By http://tranhba.com  hắn ở thân thể nàng bên trong bạo lệ cùng phóng túng 
-- script viet hoa By http://tranhba.com  hắn ngủ thời điểm đích dáng vẻ tràn đầy thuần chân 
-- script viet hoa By http://tranhba.com  nàng nhớ , sáng sớm nàng tỉnh lại đích một khắc , hắn ở bên cạnh nàng 
-- script viet hoa By http://tranhba.com  nàng trợn tròn mắt , nhìn ánh rạng đông xuyên thấu qua rèm cửa sổ từng điểm từng điểm chiếu vào 
-- script viet hoa By http://tranhba.com  trong lòng của nàng bởi vì hạnh phúc mà đau đớn 

-- script viet hoa By http://tranhba.com  ====================================================== 

Include("\\script\\event\\remedy\\remedy_head.lua"); 
Include("\\script\\task\\task_addplayerexp.lua"); 

_CRemedy = inherit(CRemedy, { 

payProcess = function(self) 
local nExp = GetLevel() * 10 * 20000; 
tl_addPlayerExp(nExp); 
Msg2Player("Ngài lấy được bồi thường kinh nghiệm #<color=yellow>"..nExp.."<color> điểm #"); 
return 1; 
end, 

}); 


CMyRemedy = new(_CRemedy, 
181, 
61201, 
61207, 
2519, 
50, 
"18 khu 1 dừng ky duy trì bồi thường kinh nghiệm "); 

function Remedy_20061031_Main() 
Say(" lễ quan # ngài mấu chốt lấy 12 nguyệt phân 18 khu 1 dừng ky duy trì bồi thường kinh nghiệm sao ? lần này kinh nghiệm bồi thường nhận lấy nhật kỳ vì <color=yellow>2006 năm 12 tháng 1 ngày tới 2006 năm 12 tháng 07 ngày , 50 cấp trở lên mỗi người hạn dẫn một lần <color> . ", 
2, 
" đúng vậy /Remedy_20061031_Get", 
" không được /onExit"); 
end; 


function Remedy_20061031_Get() 
local nResult = CMyRemedy:payForPlayer(); 
local szErrotMsg = ""; 

if nResult==1 then 
Say(" lễ quan # ngài đã thành công nhận lấy 18 khu 1 dừng ky duy trì bồi thường kinh nghiệm , loại này kinh nghiệm là <color=yellow> thăng cấp sau vẫn điệp gia <color> đích , chúc ngài hôm nay có tốt vận khí . ", 0); 
return 1; 
else 
for i=1, getn(nResult) do 
szErrotMsg = szErrotMsg..nResult[i]; 
end; 

Say(" lễ quan # thật xin lỗi , ngài không cách nào nhận lấy bồi thường kinh nghiệm , nguyên nhân có #<enter>"..szErrotMsg, 0); 
return 0; 
end; 
end; 


function onExit() 
Say(" lễ quan # trên thế giới này thật là một dạng thước nuôi trăm dạng người a  tặng không đích kinh nghiệm cũng không muốn . ", 0); 
end;
