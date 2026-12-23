
-- script viet hoa By http://tranhba.com  ====================== văn kiện tin tức ====================== 

-- script viet hoa By http://tranhba.com  kiếm hiệp tình duyên online bồi thường loại hoạt động đích đầu văn kiện 
-- script viet hoa By http://tranhba.com  Edited by peres 
-- script viet hoa By http://tranhba.com  2006/03/17 PM 15:42 

-- script viet hoa By http://tranhba.com  pháo bông . đêm hôm đó đích pháo bông . 
-- script viet hoa By http://tranhba.com  nàng nhớ hắn ở mưa to người của bầy trung , đứng ở sau lưng của nàng ôm ở nàng . 
-- script viet hoa By http://tranhba.com  hắn ấm áp đích da , hắn mùi vị đạo quen thuộc . pháo bông chiếu sáng ánh mắt của nàng . 
-- script viet hoa By http://tranhba.com  hết thảy không thể vãn hồi  

-- script viet hoa By http://tranhba.com  ====================================================== 

-- script viet hoa By http://tranhba.com  mặt ngó đối tượng loại đích ủng hộ 
Include ("\\script\\lib\\mem.lua"); 

CRemedy = { 

_nServer = 0, -- script viet hoa By http://tranhba.com  bồi thường chỉ định khu dùng/uống , nếu vì 0 là tất cả khu dùng/uống thông dụng 
_nStartDate = 0, -- script viet hoa By http://tranhba.com  bồi thường bắt đầu đích nhật kỳ 
_nEndDate = 0, -- script viet hoa By http://tranhba.com  bồi thường kết thúc đích nhật kỳ 
_nTaskID = 0, -- script viet hoa By http://tranhba.com  chiếm đoạt dùng nhiệm vụ thay đổi lượng 
_nTimes = 0, -- script viet hoa By http://tranhba.com  mỗi người có thể nhận lấy đích nhiều nhất số lần 
_nLevel = 0, -- script viet hoa By http://tranhba.com  nhận lấy đích cấp bậc hạn chế , 0 vì tùy ý cấp bậc 
_szRemedyName = "", -- script viet hoa By http://tranhba.com  bồi thường hoạt động đích tên 

-- script viet hoa By http://tranhba.com  cấu tạo hàm số , khu dùng/uống , bắt đầu nhật kỳ , kết thúc nhật kỳ , chiếm đoạt dùng nhiệm vụ thay đổi lượng , bồi thường hoạt động đích tên # nhưng vì vô ích # 
__new = function(self, arg) 
self._nServer = arg[1]; 
self._nStartDate = arg[2]; 
self._nEndDate = arg[3]; 
self._nTaskID = arg[4]; 
self._nLevel = arg[5]; 
self._szRemedyName = arg[6]; 
end, 

checkPay = function(self) 

local bServer, bDate, bTask, bLevel = 0,0,0,0; -- script viet hoa By http://tranhba.com  cần thỏa mãn cái này bốn điều kiện mới có thể thông qua 

local nNowServer = GetGateWayClientID(); 

local nNowDate = tonumber(GetLocalDate("%y%m%d")); 

-- script viet hoa By http://tranhba.com  chia ra lấy được bắt đầu cùng kết thúc đích năm / tháng / ngày 
local nStartYear = tonumber(strsub(tostring(self._nStartDate),1,1)); 
local nStartMonth = tonumber(strsub(tostring(self._nStartDate),2,3)); 
local nStartDay = tonumber(strsub(tostring(self._nStartDate),4,5)); 

local nEndYear = tonumber(strsub(tostring(self._nEndDate),1,1)); 
local nEndMonth = tonumber(strsub(tostring(self._nEndDate),2,3)); 
local nEndDay = tonumber(strsub(tostring(self._nEndDate),4,5)); 

local nNowTimes = GetTask(self._nTaskID); 

local aryErrorMsg = {"<enter>"}; 

-- script viet hoa By http://tranhba.com  kiểm trắc khu dùng/uống tên có hay không giống nhau 
if self._nServer~=0 then 
if self._nServer==nNowServer then 
bServer = 1; 
else 
bServer = 0; 
tinsert(aryErrorMsg, " lần này bồi thường hoạt động không thuộc về vốn khu dùng/uống . <enter>"); 
end; 
else 
bServer = 1; 
end; 

-- script viet hoa By http://tranhba.com  kiểm trắc nhật kỳ có hay không ở trong phạm vi 
if nNowDate>=self._nStartDate and nNowDate<=self._nEndDate then 
bDate = 1; 
else 
bDate = 0; 
tinsert(aryErrorMsg,"Đã vượt qua nhận lấy đích nhật kỳ phạm vi , nhận lấy đích nhật kỳ tự #<color=yellow>"..nStartYear.." năm "..nStartMonth.." tháng "..nStartDay.." ngày <color> bắt đầu đến #<color=yellow>".. 
nEndYear.." năm "..nEndMonth.." tháng "..nEndDay.." ngày <color> chặn chỉ . <enter>"); 
end; 

if GetLevel()>=self._nLevel then 
bLevel = 1; 
else 
bLevel = 0; 
tinsert(aryErrorMsg,"Không có đạt tới nhận lấy bồi thường cấp bậc , nhân vật cấp bậc nhất định phải lớn hơn <color=yellow>"..self._nLevel.." cấp <color><enter> . "); 
end; 

-- script viet hoa By http://tranhba.com  kiểm trắc nhận lấy đích số lần có hay không đã đạt tới 
if nNowTimes<1 then 
bTask = 1; 
else 
bTask = 0; 
tinsert(aryErrorMsg,"Đã đạt tới mỗi người có thể nhận lấy đích số lần hạn chế . <enter>"); 
end; 

-- script viet hoa By http://tranhba.com  toàn bộ điều kiện cũng phù hợp mới thông qua , nếu như không thông qua , là trở về thất bại tự phù đếm tổ 
if bServer==1 and bDate==1 and bTask==1 and bLevel==1 then 
return 1; 
else 
return aryErrorMsg; 
end; 
end, 

-- script viet hoa By http://tranhba.com  bồi thường cho nhà chơi đích chủ hàm số 
payForPlayer = function(self) 

local nResult = self:checkPay(); 

if nResult==1 then 
-- script viet hoa By http://tranhba.com  trước viết số liệu nữa phát bồi thường , để tránh xuất hiện cà đích tình huống 
self:writeData(); 
self:payProcess(); 
return 1; 
else 
return nResult; 
end; 
end, 

-- script viet hoa By http://tranhba.com  bồi thường cho nhà chơi chủ quá trình , nhưng thừa kế 
payProcess = function(self) 
return 1; 
end, 

-- script viet hoa By http://tranhba.com  viết vào số liệu đích quá trình , nhưng thừa kế 
writeData = function(self) 
		SetTask(self._nTaskID, GetTask(self._nTaskID) + 1);

if self._szRemedyName~=nil then 
WriteLog("["..self._szRemedyName.."]"..date("[%y năm %m tháng %d ngày %H lúc %M phân ]").."[ trương mục #"..GetAccount().."][ vai trò #"..GetName().."]#".." thi hành một lần nhận lấy thao tác . "); 
end; 

return 1; 
end, 
} 
