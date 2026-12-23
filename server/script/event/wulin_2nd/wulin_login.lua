Include("\\script\\event\\wulin_2nd\\data.lua") 
-- script viet hoa By http://tranhba.com Role Value-- script viet hoa By http://tranhba.com  
WULIN_TASK_LOGIN = 1570 

WULIN_TB_TIME = { 
register = {open = 03030000, close = 03162400}, -- script viet hoa By http://tranhba.com  xác nhận tư cách thời gian 
elector = {open = 03100000, close = 03162400}, -- script viet hoa By http://tranhba.com  cạnh chọn thời gian 
leader = {open = 03162400, close = 03232400} -- script viet hoa By http://tranhba.com  phiếu chọn tổng lĩnh đội 
} 

function wulin_canInfo2Player() 
nClientID = WULIN_TB_ZONEID[GetGateWayClientID()] 
if (nClientID == nil or nClientID == 0) then 
return 
end 
local curdate = tonumber(date("%m%d%H%M")) 
if (curdate >= WULIN_TB_TIME.register.open and curdate <= WULIN_TB_TIME.register.close) then 
if (GetTask(WULIN_TASK_LOGIN) == 0) then 
if (WULIN_TB_ROLES[nClientID][GetName()]) then 
Msg2Player("“ thứ hai giới đại hội võ lâm ” nói trước vào vi tuyển thủ tư cách xác nhận đã bắt đầu , ngài có thể ở <color=yellow> trước khi an - đại hội võ lâm quan viên (202,202)<color> chỗ xác nhận ngài đích tư cách . xác nhận tư cách nhật kỳ chặn chỉ <color=yellow>2006 năm 3 tháng 17 ngày số không lúc <color> . ") 
else 
SetTask(WULIN_TASK_LOGIN, -1) 
end 
end 
end 
end 

if login_add then login_add(wulin_canInfo2Player, 2) end
