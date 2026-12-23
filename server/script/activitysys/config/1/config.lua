Include("\\script\\activitysys\\g_activity.lua") 
Include("\\script\\misc\\taskmanager.lua") 


-- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - cục bộ thay đổi lượng định nghĩa bắt đầu -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - 
-- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - cục bộ thay đổi lượng định nghĩa kết thúc -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com -- script viet hoa By http://tranhba.com - 

local tbConfig = {} 
tbConfig[1] = -- script viet hoa By http://tranhba.com  một chi tiết 
{ 
nId = 1, 
szMessageType = "nil", 
szName = "Test", 
nStartDate = nil, 
nEndDate = nil, 
tbMessageParam = {nil}, 
tbCondition = 
{ 
{"lib:CheckItemInBag", {"return {szName = \" nồng tình Xảo Khắc Lực \",tbProp = {6,1,445,1,0,0},}",1,"Tài liệu chưa đủ "} }, 
}, 
tbActition = 
{ 
{"lib:ConsumeEquiproomItem", {"return {szName = \" nồng tình Xảo Khắc Lực \",tbProp = {6,1,445,1,0,0},}",1} }, 
}, 
} 
G_ACTIVITY:RegisteActivityDetailConfig(1, tbConfig) 
