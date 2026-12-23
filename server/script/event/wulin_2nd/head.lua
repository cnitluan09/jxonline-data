-- script viet hoa By http://tranhba.com  tuyển thủ danh sách 
IL("LEAGUE") 
Include("\\script\\event\\wulin_2nd\\data.lua") 
Include("\\script\\lib\\gb_taskfuncs.lua") 
Include("\\script\\lib\\common.lua") 

CP_TASKID_TITLE = 1085 
WULIN_TASK_LOGIN = 1570 
-- script viet hoa By http://tranhba.com Const Value-- script viet hoa By http://tranhba.com  
WULIN_LGTYPE_REGISTER = 7 
WULIN_LGTYPE_ELECTOR = 8 
WULIN_LGTYPE_ACCOUNT = 9 
WULIN_FILE_MEMBERS_REGISTER = "relay_log\\wulin_2nd\\register.log" 
WULIN_FILE_MEMBERS_ALL = "relay_log\\wulin_2nd\\wulin_finalmember.log" 
WULIN_FILE_TONGMASTER = "relay_log\\wulin_2nd\\wulin_tongmaster.log" 
WULIN_MAXMEMBER = 100 -- script viet hoa By http://tranhba.com  mỗi tổ phục vụ khí cộng 100 tên tuyển thủ 
WULIN_MAXLEADER = 8 -- script viet hoa By http://tranhba.com  bang chủ cùng trưởng lão 
WULIN_GB_NAME = " thứ hai giới đại hội võ lâm " 
WULIN_MONEYBASE = 1000000 
WULIN_TB_TIME = { 
register = {open = 03030000, close = 03162400}, -- script viet hoa By http://tranhba.com  xác nhận tư cách thời gian 
elector = {open = 03100000, close = 03162400}, -- script viet hoa By http://tranhba.com  cạnh chọn thời gian 
leader = {open = 03162400, close = 03232400} -- script viet hoa By http://tranhba.com  phiếu chọn tổng lĩnh đội 
} 

-- script viet hoa By http://tranhba.com LG Value-- script viet hoa By http://tranhba.com ELECTOR -- script viet hoa By http://tranhba.com  cạnh đầu đích tương quan tin tức 
WULIN_LGTASK_MONEY = 1 -- script viet hoa By http://tranhba.com  đầu chú số tiền 
WULIN_LGTASK_RANK = 3 -- script viet hoa By http://tranhba.com  trước mặt đứng hàng 
WULIN_LGTASK_DATE = 4 -- script viet hoa By http://tranhba.com  đầu chú nhật kỳ 
WULIN_LGTASK_TIME = 5 -- script viet hoa By http://tranhba.com  đầu chú thời gian 

-- script viet hoa By http://tranhba.com LG Value-- script viet hoa By http://tranhba.com REGISTER 
WULIN_LGTASK_VOTEDCNT = 1 
WULIN_LGTASK_CANVOTE = 2 
WULIN_LGTASK_LEADER = 3 
WULIN_LGTASK_DATE = 4 -- script viet hoa By http://tranhba.com  đầu chú nhật kỳ 
WULIN_LGTASK_TIME = 5 -- script viet hoa By http://tranhba.com  đầu chú thời gian 
WULIN_LGTASK_FACTION = 6 -- script viet hoa By http://tranhba.com  môn phái Number 
WULIN_LGTASK_LEVEL = 7 -- script viet hoa By http://tranhba.com  cấp bậc 

-- script viet hoa By http://tranhba.com GB Value-- script viet hoa By http://tranhba.com  
WULIN_GBTASK_SWITH = 1 -- script viet hoa By http://tranhba.com  thi hành quá trình 0 không bắt đầu , 1 bắt đầu ghi danh cùng cạnh đầu , 2 ghi danh kết thúc có thể bắt đầu chọn lấy cạnh đầu thành công tuyển thủ , 3 đại hội võ lâm tuyển thủ danh sách đã xác định có thể bắt đầu chọn lĩnh đội 
WULIN_GBTASK_REGCNT = 2 -- script viet hoa By http://tranhba.com  nói trước vào chọn đã ghi danh nhân số 

-- script viet hoa By http://tranhba.com  lấy được đối thoại Npc tên 
function wulin_npcname() 
return " đại hội võ lâm quan viên " 
end 

-- script viet hoa By http://tranhba.com Describe đối thoại 
function wlls_descript(str, ...) 
str = "<link=image[0,1]:\\spr\\npcres\\passerby\\passerby092\\passerby092_st.spr>"..wulin_npcname().."<link>\n##"..str 
if (type(arg[1]) == "table") then 
arg = arg[1] 
end 
if (getn(arg) <= 0) then 
Describe(str, 1,"Kết thúc đối thoại /OnCancel") 
else 
Describe(str, getn(arg), arg) 
end 
end 

-- script viet hoa By http://tranhba.com  nếu vì nil hoặc 0 , trở về 1 , nếu không trở về 0 
function FALSE(nValue) 
if (nValue == nil or nValue == 0 or nValue == "") then 
return 1 
else 
return nil 
end 
end 

-- script viet hoa By http://tranhba.com  đạt được khu dùng/uống ID 
function wl_GetZone() 
return WULIN_TB_ZONEID[GetGateWayClientID()] 
end 

function wl_GetMember() 
return WULIN_TB_ROLES[GetGateWayClientID()].n 
end 

function ascend(tb_lg1, tb_lg2)-- script viet hoa By http://tranhba.com jiang 
if (tb_lg1[2] == tb_lg2[2]) then 
if (tb_lg1[3] == nil) then 
return nil 
else 
return (tb_lg1[3] < tb_lg2[3]) 
end 
else 
return (tb_lg1[2] > tb_lg2[2]) 
end 
end
