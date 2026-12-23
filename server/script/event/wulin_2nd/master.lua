Include("\\script\\event\\wulin_2nd\\head.lua") 
IncludeLib("TITLE") 

_wulin_tb_mem = {} 
_wulin_tb_leader = {} 
function main() 
nClientID = wl_GetZone() 
if (nClientID == nil or nClientID == WULIN_TB_DISALLOWZONE[nClientID]) then 
wlls_descript("Vốn khu dùng/uống không thuộc về thứ hai giới đại hội võ lâm khu dùng/uống chọn lựa phạm vi , tường tình xin gặp quan phương trang web jx.kingsoft.com . ") 
return 
end 
if (gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_SWITH) >= 3) then 
if (getn(_wulin_tb_mem) == 0) then 
local n_lid = LG_GetFirstLeague(WULIN_LGTYPE_REGISTER) 
while (not FALSE(n_lid)) do 
local rolename = LG_GetLeagueInfo(n_lid) 
				_wulin_tb_mem[getn(_wulin_tb_mem) + 1] = rolename
n_lid = LG_GetNextLeague(WULIN_LGTYPE_REGISTER, n_lid) 
end 
end 
if (gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_SWITH) == 4) then 
if (getn(_wulin_tb_leader) == 0) then 
local n_lid = LG_GetFirstLeague(WULIN_LGTYPE_REGISTER) 
while(not FALSE(n_lid)) do 
local rolename = LG_GetLeagueInfo(n_lid) 
local leader_rank = LG_GetLeagueTask(n_lid, WULIN_LGTASK_LEADER) 
if (leader_rank ~= 0) then 
						_wulin_tb_leader[getn(_wulin_tb_leader) + 1] = {rolename, leader_rank}
end 
n_lid = LG_GetNextLeague(WULIN_LGTYPE_REGISTER, n_lid) 
end 
sort(_wulin_tb_leader, ascend) 
end 
end 
end 

local aryszContent = { 
register = { " ta muốn tuần tra nói trước vào vi tuyển thủ danh sách /wulin_query", 
" ta muốn xác nhận ta tuyển thủ tư cách /wulin_register", 
" ta muốn tham dự tuyển thủ tư cách cạnh đầu /wulin_compete", 
" ta mấu chốt lấy tuyển thủ đầu hàm /wulin_title",}, 
leader = { " ta muốn bỏ phiếu lựa chọn tổng lĩnh đội /wulin_leader", 
" ta muốn tuần tra đại hội tuyển thủ danh sách /wulin_queryfinal", 
" ta muốn lấy trở về cạnh đầu tư kim /wulin_giveback", 
" ta mấu chốt lấy tuyển thủ đầu hàm /wulin_title",}, 
over = { " ta muốn tuần tra tổng lĩnh đội /wulin_queryleader", 
" ta muốn tuần tra đại hội tuyển thủ danh sách /wulin_queryfinal", 
" ta muốn lấy trở về cạnh đầu tư kim /wulin_giveback", 
" ta mấu chốt lấy tuyển thủ đầu hàm /wulin_title",}, 
common = { " thứ hai giới đại hội võ lâm tư cách dự thi dự chọn trợ giúp /wulin_helpinfo", 
" hủy bỏ /OnCancel"} } 
local szMsg = " thứ hai giới đại hội võ lâm sắp bắt đầu , trước mắt xử vu tuyển thủ chọn lựa giai đoạn , mỗi phục vụ khí sẽ có <color=yellow>"..WULIN_MAXMEMBER.." tên <color> ra tuyến tuyển thủ . <color=yellow>3 tháng 3 ngày ~3 tháng 16 ngày <color> , ngươi có thể ở chỗ này của ta xác nhận mình tuyển thủ tư cách hoặc là tham dự tuyển thủ tư cách cạnh đầu . đang chọn tay danh sách toàn bộ xác định sau <color=yellow>#3 tháng 17 ngày ~3 tháng 23 ngày #<color> , đem tiến hành tuyển thủ phiếu chọn tổng lĩnh đội . cặn kẽ dự chọn quy tắc xin gặp quan phương trang web <color=yellow>jx.kingsoft.com<color> . " 
local tbOpp = {} 
local curdate = tonumber(GetLocalDate("%m%d%H%M")) 
if (WULIN_TB_TIME.register.open <= curdate and WULIN_TB_TIME.register.close >= curdate and gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_SWITH) == 1) then 
for i = 1, getn(aryszContent.register) do 
			tbOpp[getn(tbOpp) + 1] = aryszContent.register[i]
end 
elseif (WULIN_TB_TIME.leader.open<= curdate and gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_SWITH) == 3) then 

for i = 1, getn(aryszContent.leader) do 
			tbOpp[getn(tbOpp) + 1] = aryszContent.leader[i]
end 
elseif (WULIN_TB_TIME.leader.close <= curdate and gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_SWITH) == 4) then 

for i = 1, getn(aryszContent.over) do 
			tbOpp[getn(tbOpp) + 1] = aryszContent.over[i]
end 
end 
for i = 1, getn(aryszContent.common) do 
		tbOpp[getn(tbOpp) + 1] = aryszContent.common[i]
end 
wlls_descript(szMsg, tbOpp) 
end 

function wulin_register() 
local curdate = tonumber(GetLocalDate("%m%d%H%M")) 
local rolename = GetName() 
local n_gtype = wulin_canregister(rolename) 
if (n_gtype== nil) then 
elseif (n_gtype == 0) then 
wlls_descript("Ngài không cụ bị nói trước vào vi tư cách , xin/mời tuần tra vào vi tuyển thủ danh sách lấy hạch đối với bản thân tư cách . tường tình xin gặp quan phương trang web <color=yellow>jx.kingsoft.com<color> . ") 
else 
local szParam = GetName().." "..GetAccount().." "..tostring(GetLevel()).." "..tostring(GetLastFactionNumber()).." "..tostring(n_gtype) 
-- script viet hoa By http://tranhba.com  thông báo relay , đem bản thân gia nhập chiến đối với , cũng nhớ log#Name#Account#Level#Faction 
LG_ApplyDoScript(1, "", "", "\\script\\event\\wulin_2nd\\members.lua", "wulin_register", szParam , "", "") 
SetTask(WULIN_TASK_LOGIN, 1) 
WriteLog(date().." Name:"..GetName().."\tAccount:"..GetAccount().."\t xác nhận nói trước vào vi đại hội võ lâm tuyển thủ tư cách ") 
end 
end 

function wulin_canregister(rolename) 
if (not FALSE(LG_GetLeagueObj(WULIN_LGTYPE_REGISTER, rolename))) then 
wlls_descript("Tên của ngài đã ở thứ hai giới đại hội võ lâm biệt hiệu bộ thượng ghi danh , ngài chỉ cần an tâm làm chuẩn bị , đợi đại hội võ lâm đích duy mạc chính thức vạch trần , liền có thể đại triển thân thủ , quyết chiến võ lâm . ") 
return nil 
elseif (GetLevel()< 90) then 
wlls_descript("Đại hội võ lâm chính là anh hùng thiên hạ luận kiếm tỷ võ đất , bọn ngươi cấp vẫn chưa tới 90 cấp , thành tựu thượng sợ còn thiếu sót chút hỏa hầu , còn là trở về tiếp tục nghiên tập võ nghệ cho thỏa đáng #") 
return nil 
elseif (GetLastFactionNumber() == -1) then 
wlls_descript("Đại hội võ lâm chính là anh hùng thiên hạ luận kiếm tỷ võ đất , ngươi ở đây thành tựu thượng sợ còn thiếu sót chút hỏa hầu , còn là trở về tiếp tục nghiên tập võ nghệ cho thỏa đáng #") 
return nil 
end 
local n_gtype = wulin_check_player(rolename) 
if (n_gtype == nil) then -- script viet hoa By http://tranhba.com  không có ở đây danh sách trung 
return 0 
elseif (n_gtype == 6) then -- script viet hoa By http://tranhba.com  thượng giới vệ miện vô địch 
if (GetTask(CP_TASKID_TITLE) ~= 9) then -- script viet hoa By http://tranhba.com  tên có thể cùng thượng giới vệ miện vô địch nặng tên , cũng không có đã tham gia thượng giới đại hội võ lâm 
return 0 
end 
elseif (GetLevel() < 120) then -- script viet hoa By http://tranhba.com  liên cuộc so tài tuyển thủ đều ở đây 120 cấp thượng 
return 0 
end 
return n_gtype 
end 

-- script viet hoa By http://tranhba.com  từ kia giới võ lâm liên cuộc so tài đạt được đích tuyển thủ tư cách 
function wulin_check_player(strRoleName) 
-- script viet hoa By http://tranhba.com  do return WULIN_TB_ROLES[nClientID][strRoleName] end 

for n_gtype, tb_gname in WULIN_TB_HISTORY[nClientID] do 
if n_gtype == 3 then 
for n_ftype, tb_fname in tb_gname do 
for i = 1, getn(tb_fname) do 
if (strRoleName == tb_fname[i]) then 
return n_gtype 
end 
end 
end 
else 
for i = 1, getn(tb_gname) do 
if (strRoleName == tb_gname[i]) then 
return n_gtype 
end 
end 
end 
end 
return nil 
end 

function wulin_query() 
local aryszContent = {"Thế giới thập đại cao thủ # chặn tới 2 tháng 28 ngày #/#wulin_want2query(1)", 
" lần thứ nhất võ lâm liên cuộc so tài chi hai người cuộc so tài /#wulin_want2query(2)", 
" thứ hai giới võ lâm liên cuộc so tài chi đan hạng cuộc so tài /#wulin_want2query(3)", 
" lần thứ ba võ lâm liên cuộc so tài chi thầy trò cuộc so tài /#wulin_want2query(4)", 
" lần thứ tư võ lâm liên cuộc so tài chi hai người cuộc so tài /#wulin_want2query(5)", 
" thượng giới đại hội võ lâm vệ miện vô địch /#wulin_want2query(6)",} 
local tbOpp = {"Trở về /main", 
" hủy bỏ /OnCancel"} 
for i = 6, 1, -1 do 
if (not FALSE(getn(WULIN_TB_HISTORY[nClientID][i]))) then 
tinsert(tbOpp, 1, aryszContent[i]) 
end 
end 
if (gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_REGCNT) == 0) then 
wlls_descript("<color=red> trước mặt còn không có tuyển thủ tới xác nhận tư cách , xin/mời lựa chọn nói trước vào vi tư cách tuyển thủ loại khác #<color>", tbOpp) 
else 
wlls_descript("<color=red> trước mặt đã có <color=yellow>"..gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_REGCNT).." tên <color> tuyển thủ xác nhận tư cách , xin/mời lựa chọn nói trước vào vi tư cách tuyển thủ loại khác #<color>", tbOpp) 
end 
end 

function wulin_want2query(nSel) 
if (nSel == 3) then -- script viet hoa By http://tranhba.com  nếu như môn phái đan hạng cuộc so tài , đặc thù một cái 
wulin_query2faction() 
else 
if (not WULIN_TB_HISTORY[nClientID][nSel] or getn(WULIN_TB_HISTORY[nClientID][nSel]) == 0) then 
wlls_descript("Nên loại hình vào vi tư cách không có nói trước vào vi tuyển thủ . ","Trở về /wulin_query","Hủy bỏ /OnCancel") 
return 
end 
wulin_query2member(WULIN_TB_HISTORY[nClientID][nSel]) 
end 
end 

function wulin_query2faction() 
local tbOpp = {"Thiếu Lâm đan hạng cuộc so tài /wulin_factmember", 
" Thiên vương đan hạng cuộc so tài /wulin_factmember", 
" Đường môn đan hạng cuộc so tài /wulin_factmember", 
" năm độc đan hạng cuộc so tài /wulin_factmember", 
" Nga Mi đan hạng cuộc so tài /wulin_factmember", 
" thúy khói đan hạng cuộc so tài /wulin_factmember", 
" Cái Bang đan hạng cuộc so tài /wulin_factmember", 
" ngày nhẫn đan hạng cuộc so tài /wulin_factmember", 
" Võ Đương đan hạng cuộc so tài /wulin_factmember", 
" Côn Lôn đan hạng cuộc so tài /wulin_factmember", 
" trở về /wulin_query", 
" hủy bỏ /OnCancel"} 
wlls_descript("<color=red> xin/mời lựa chọn đan hạng cuộc so tài môn phái #<color>", tbOpp) 
end 

function wulin_factmember(nSel) 
	local faction = nSel + 1
local tb_mem = WULIN_TB_HISTORY[nClientID][3][faction] 
if (getn(tb_mem) == 0) then 
wlls_descript("Nên môn phái không có tuyển thủ vào vi . ","Trở về /wulin_query2faction","Hủy bỏ /OnCancel") 
return 
end 
wulin_query2member(tb_mem) 
end 


function wulin_query2member(tb_mem) 
local szmsg = "<color=red> tuyển thủ danh sách như sau #<color>\n" 
for i = 1, getn(tb_mem) do 
if (not FALSE(LG_GetLeagueObj(WULIN_LGTYPE_REGISTER, tb_mem[i]))) then 
szmsg = safeshow(szmsg..tb_mem[i]).." <color=red># đã ghi danh #<color>\n" 
else 
szmsg = safeshow(szmsg..tb_mem[i]).."\n" 
end 
end 
wlls_descript(szmsg) 
end 

-- script viet hoa By http://tranhba.com  cạnh đầu tuyển thủ tư cách 
function wulin_compete() 
local curdate = tonumber(GetLocalDate("%m%d%H%M")) 
if (WULIN_TB_TIME.elector.open > curdate or WULIN_TB_TIME.elector.close < curdate) then 
wlls_descript("Cạnh đầu đại hội võ lâm tuyển thủ tư cách với <color=yellow>2006 năm 3 tháng 10 ngày 0#00~2006 năm 3 tháng 16 ngày 24#00<color># lấy phục vụ khí thời gian là chính xác # tiến hành . \n## tham dự cạnh đầu đích nhà chơi cấp bậc không nhỏ với <color=yellow>90 cấp <color> . mỗi tên nhà chơi có thể tự do đầu chú số tiền , mỗi lần lấy <color=yellow>100 vạn <color> vì thấp nhất đầu ngọn số tiền . \n## cạnh đầu thành công nhà chơi , kỳ đầu chú số tiền đem làm cạnh đầu tư kim , từ hệ thống thu lấy # cạnh đầu thất bại nhà chơi , là có thể toàn ngạch lĩnh hội mình đầu chú số tiền . ") 
return 
end 

if (wulin_canregister(GetName()) == nil) then 

elseif(not FALSE(wulin_canregister(GetName()))) then 
wlls_descript("Ngài đã cụ bị nói trước vào vi đại hội võ lâm đích tư cách , chỉ cần ở chỗ này của ta xác nhận ghi danh là được có chính thức tuyển thủ tư cách , không cần tham dự cạnh đầu . ","Ta muốn xác nhận tuyển thủ tư cách /wulin_register","Trước hết để cho ta suy nghĩ một chút /OnCancel") 
else 
local n_money, rank = LG_GetLeagueTask(WULIN_LGTYPE_ELECTOR, GetName(), WULIN_LGTASK_MONEY), LG_GetLeagueTask(WULIN_LGTYPE_ELECTOR, GetName(), WULIN_LGTASK_RANK) 
local szmsg = "" 
if (n_money ~= 0 and rank == 0) then 
szmsg = " ngài trước mặt đích cạnh đầu số tiền vì <color=red>"..(n_money * WULIN_MONEYBASE).."<color> hai , tạm thời còn không có hạng , có thể sau này tuần tra đứng hàng . \n##" 
elseif (n_money ~= 0 and rank ~= 0) then 
szmsg = " ngài trước mặt đích cạnh đầu số tiền vì <color=red>"..(n_money * WULIN_MONEYBASE).."<color> hai , trước mặt hạng vì thứ <color=red>"..rank.."<color> tên . \n##" 
end 
wlls_descript(szmsg.." vốn khu dùng/uống nói trước vào vi tuyển thủ cộng <color=green>"..wl_GetMember().." tên <color> , đã xác nhận vào vi tư cách tuyển thủ danh ngạch vì <color=green>"..gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_REGCNT).." tên <color> . \n##<color=yellow> cạnh đầu danh ngạch <color># vốn khu dùng/uống tổng cộng có <color=red>"..(WULIN_MAXMEMBER-wl_GetMember()).." tên <color> cố định đại hội võ lâm cạnh đầu tuyển thủ danh ngạch . đồng thời , ở trong vòng thời gian quy định không có xác nhận ghi danh tham gia đại hội võ lâm đích # có vào vi tư cách đích # tuyển thủ kỳ danh ngạch , đem tự động kế vào cạnh đầu tuyển thủ danh ngạch trung , ta sẽ căn cứ đầu chú số tiền thuận lần chọn lấy nhà chơi lấy được thứ hai giới đại hội võ lâm tuyển thủ tư cách . \n##<color=yellow> cạnh đầu quy tắc <color># mỗi một lần ít nhất đầu chú <color=red>100 vạn <color> , nhiều nhất đầu chú <color=red>5 ức <color> . nhà chơi nhưng tiến hành <color=red> nhiều lần đầu chú <color> , đầu ngọn tiền bạc <color=red> thượng hạn không phong đính <color> . tham dự cạnh đầu đích nhà chơi cấp bậc không nhỏ với <color=red>90 cấp <color> . cạnh đầu thành công nhà chơi , kỳ đầu chú số tiền đem làm cạnh đầu tư kim , từ hệ thống thu lấy # cạnh đầu thất bại nhà chơi , là có thể toàn ngạch lĩnh hội mình đầu chú số tiền . ","Ta muốn cạnh đầu tuyển thủ tư cách /wulin_want2compete","Ta suy nghĩ một chút trước /OnCancel") 
end 
end 

function wulin_want2compete() 
AskClientForNumber("wulin_sure2compete", 1000000, 500000000,"Xin/mời đưa vào đầu chú số tiền :"); 
end 

function wulin_sure2compete(nMoney) 
-- script viet hoa By http://tranhba.com  kiểm tra đầu chú số tiền 
if (nMoney < 1000000 or nMoney > 500000000) then 
wlls_descript("Mỗi lần cạnh đầu thấp nhất 100 vạn , cao nhất không vượt qua 5 ức , xin xác nhận ngươi thua vào đích số tiền . ") 
return 
end 
if (mod(nMoney, WULIN_MONEYBASE) ~= 0) then 
wlls_descript("Cạnh đầu mỗi lần lấy <color=red>100 vạn <color> vì thấp nhất đầu ngọn số tiền , cạnh đầu số tiền cần vì <color=red>100 vạn <color> đích chỉnh sổ lần . xin/mời lần nữa cạnh đầu . ") 
return 
end 
wlls_descript("Ngài đầu chú đích số tiền vì <color=red>"..nMoney.." hai <color> , xin xác nhận ngài đích số tiền đếm . ","Ta xác nhận /#wulin_final2compete("..nMoney..")","Hủy bỏ cạnh đầu /OnCancel") 
end 

function wulin_final2compete(nMoney) 
-- script viet hoa By http://tranhba.com  lần nữa xác nhận cạnh đầu tư cách 
if (wulin_canregister(GetName()) == nil or wulin_canregister(GetName()) == 1) then 
return 
end 
if (GetCash() >= nMoney) then 
local result, rank = wulin_docompete(GetName(), GetAccount(), nMoney) 
if (result) then 
Pay(nMoney) 
if (rank == 0) then 
wlls_descript("Ngài thành công tham dự lần này cạnh đầu , trước mặt cạnh đầu số tiền vì <color=red>"..(result * WULIN_MONEYBASE).." hai <color> , tạm thời còn không có hạng , xin sau tuần tra ngài đích trước mặt hạng . ") 
else 
wlls_descript("Ngài thành công tham dự lần này cạnh đầu , trước mặt cạnh đầu số tiền vì <color=red>"..(result * WULIN_MONEYBASE).." hai <color> , tạm thời đứng hàng vì <color=yellow>"..rank.."<color> tên , đứng hàng còn không có cà mới , xin sau trở lại tuần tra ngài đích trước mặt hạng . ") 
end 
WriteLog(date().."\tName:"..GetName().."\tAccount:"..GetAccount().."\t cạnh đầu đại hội võ lâm tuyển thủ tư cách đầu nhập "..nMoney.." hai , cộng đầu nhập "..(result * WULIN_MONEYBASE).." hai . ") 
else-- script viet hoa By http://tranhba.com  thất bại 
wlls_descript("Cạnh đầu xảy ra vấn đề , xin hậu trở lại . ") 
end 
else 
wlls_descript("Ngài trên người giống như không có mang đủ <color=red>"..nMoney.."<color> ngân lượng nga , là thật muốn tới cạnh đầu sao ? cũng không nên khai ta cười giỡn a # còn là mang đủ ngân lượng trở lại đi . ") 
end 
end 

function wulin_docompete(rolename, roleaccount, n_money) 
local n_lid = LG_GetLeagueObj(WULIN_LGTYPE_ELECTOR, rolename) 
if (FALSE(n_lid)) then -- script viet hoa By http://tranhba.com  nếu như chiến đội còn chưa thành lập , bây giờ khai sáng 
wulin_creatNewmember(WULIN_LGTYPE_ELECTOR, rolename, roleaccount) 
local n_level = GetLevel() 
local n_faction = GetLastFactionNumber() 
LG_ApplySetLeagueTask(WULIN_LGTYPE_ELECTOR, rolename, WULIN_LGTASK_FACTION, n_faction) 
LG_ApplySetLeagueTask(WULIN_LGTYPE_ELECTOR, rolename, WULIN_LGTASK_LEVEL, n_level) 
end 
-- script viet hoa By http://tranhba.com  local nNewLeagueID = LG_CreateLeagueObj() -- script viet hoa By http://tranhba.com  sinh thành xã đoàn số liệu đối tượng ( trở về đối tượng ID) 
-- script viet hoa By http://tranhba.com  LG_SetLeagueInfo(nNewLeagueID, WULIN_LGTYPE_ELECTOR, rolename) -- script viet hoa By http://tranhba.com  thiết trí xã đoàn tin tức ( loại hình # tên ) 
-- script viet hoa By http://tranhba.com  LG_ApplyAddLeague(nNewLeagueID, "", "") 
-- script viet hoa By http://tranhba.com  LG_FreeLeagueObj(nNewLeagueID) 
-- script viet hoa By http://tranhba.com  -- script viet hoa By http://tranhba.com  gia nhập chiến đội lấy trương mục 
-- script viet hoa By http://tranhba.com  local nMemberID = LGM_CreateMemberObj() -- script viet hoa By http://tranhba.com  sinh thành xã đoàn thành viên số liệu đối tượng ( trở về đối tượng ID) 
-- script viet hoa By http://tranhba.com  -- script viet hoa By http://tranhba.com  thiết trí xã đoàn thành viên đích tin tức ( vai trò tên # chức vị # xã đoàn loại hình # xã đoàn tên ) 
-- script viet hoa By http://tranhba.com  LGM_SetMemberInfo(nMemberID, roleaccount, 0, WULIN_LGTYPE_ELECTOR, rolename) 
-- script viet hoa By http://tranhba.com  LGM_ApplyAddMember(nMemberID, "", "") 
-- script viet hoa By http://tranhba.com  LGM_FreeMemberObj(nMemberID) 
-- script viet hoa By http://tranhba.com  end 
local pre_money = LG_GetLeagueTask(WULIN_LGTYPE_ELECTOR, rolename, WULIN_LGTASK_MONEY) 
LG_ApplyAppendLeagueTask(WULIN_LGTYPE_ELECTOR, rolename, WULIN_LGTASK_MONEY, floor(n_money / WULIN_MONEYBASE)) -- script viet hoa By http://tranhba.com  đầu chú số tiền 
LG_ApplySetLeagueTask(WULIN_LGTYPE_ELECTOR, rolename, WULIN_LGTASK_DATE, tonumber(GetLocalDate("%d%H"))) -- script viet hoa By http://tranhba.com  đầu chú nhật kỳ 
LG_ApplySetLeagueTask(WULIN_LGTYPE_ELECTOR, rolename, WULIN_LGTASK_TIME, tonumber(GetLocalDate("%M%S"))) -- script viet hoa By http://tranhba.com  đầu chú thời gian 
	return (pre_money + floor(n_money / WULIN_MONEYBASE)),LG_GetLeagueTask(WULIN_LGTYPE_ELECTOR, rolename, WULIN_LGTASK_RANK)
end 

-- script viet hoa By http://tranhba.com  phiếu chọn tổng lĩnh đội 
function wulin_leader() 
if (gb_GetTask(WULIN_GB_NAME, WULIN_GBTASK_SWITH) == 3) then 
-- script viet hoa By http://tranhba.com n_lid, rolename 
if (getn(_wulin_tb_mem) == 0) then 
local n_lid = LG_GetFirstLeague(WULIN_LGTYPE_REGISTER) 
while (not FALSE(n_lid)) do 
local rolename = LG_GetLeagueInfo(n_lid) 
				_wulin_tb_mem[getn(_wulin_tb_mem) + 1] = rolename
n_lid = LG_GetNextLeague(WULIN_LGTYPE_REGISTER, n_lid) 
end 
end 
if (not FALSE(wulin_check_canleader())) then 
wlls_descript("<color=yellow> phiếu chọn tổng lĩnh đội <color>#2006 năm 3 tháng 17 ngày 0#00~2006 năm 3 tháng 23 ngày 24#00# lấy phục vụ khí thời gian là chính xác # trong lúc , đang xác định đích đại hội võ lâm tuyển thủ danh sách trung , bỏ phiếu lựa chọn ngài chỗ ở khu dùng/uống đích tổng lĩnh đội , mỗi người giới hạn một phiếu . ngài có thể ở chỗ này của ta bỏ phiếu . ","Căn cứ chỉ định tuyển thủ bỏ phiếu /wulin_askforleadername","Căn cứ đại hội võ lâm tuyển thủ liệt biểu bỏ phiếu /#wulin_showmember(0,1)","Hủy bỏ /OnCancel") 
end 
end 
end 

function wulin_check_canleader() 
if (FALSE(LG_GetLeagueObj(WULIN_LGTYPE_REGISTER, GetName()))) then 
wlls_descript("Ngài không phải là thứ hai giới đại hội võ lâm tuyển thủ , không thể tham gia phiếu chọn tổng lĩnh đội . ") 
return nil 
elseif (LG_GetLeagueTask(WULIN_LGTYPE_REGISTER, GetName(), WULIN_LGTASK_CANVOTE) ~= 0) then-- script viet hoa By http://tranhba.com  đã đầu quá phiếu 
wlls_descript("Ngài đã đầu quá phiếu , thì không thể nữa đối với tuyển thủ tiến hành bỏ phiếu . ") 
return nil 
end 
return 1 
end 

function wulin_askforleadername() 
AskClientForString("wulin_want2leader", "", 1, 16,"Xin/mời đưa vào vai trò tên "); 
end 

function wulin_showmember(start, pages) 
local tbOpp = {} 
if (getn(_wulin_tb_mem) - start <= 10) then 
for i = 1, getn(_wulin_tb_mem) - start do 
			tbOpp[getn(tbOpp) + 1] = safeshow(_wulin_tb_mem[start + i]).."/#wulin_want2leader(\""..safestr(_wulin_tb_mem[start + i]).."\")"
end 
else 
for i = 1, 10 do 
			tbOpp[getn(tbOpp) + 1] = safeshow(_wulin_tb_mem[start + i]).."/#wulin_want2leader(\""..safestr(_wulin_tb_mem[start + i]).."\")"
end 
		tbOpp[getn(tbOpp) + 1] = "下一页/#wulin_showmember("..(start + 10)..","..(pages + 1)..")"
end 
if (pages ~= 1) then 
		tbOpp[getn(tbOpp) + 1] = "上一页/#wulin_showmember("..(start - 10)..","..(pages - 1)..")"
end 
	tbOpp[getn(tbOpp) + 1] = "取消/OnCancel"
wlls_descript("Danh sách như sau , xin/mời lựa chọn #<color=red>#"..wulin_getPage(pages).."#<color>", tbOpp) 
end 

function wulin_want2leader(rolename) 
wlls_descript("Ngài đem sẽ đối <color=red>"..safeshow(rolename).."<color> tiến hành bỏ phiếu sao ? ","Ta xác nhận /#wulin_sure2leader(\""..safestr(rolename).."\")","Ta còn đang suy nghĩ /OnCancel") 
end 

function wulin_sure2leader(rolename) 
if (FALSE(wulin_check_canleader())) then 
return 
end 
if (FALSE(LG_GetLeagueObj(WULIN_LGTYPE_REGISTER, rolename))) then 
wlls_descript("Nhà chơi <color=red>"..rolename.."<color> không phải là đại hội võ lâm tuyển thủ , không thể đối với nên nhà chơi tiến hành bỏ phiếu . ") 
return 
end 

	LG_ApplyAppendLeagueTask(WULIN_LGTYPE_REGISTER, rolename, WULIN_LGTASK_VOTEDCNT, 1)-- script viet hoa By http://tranhba.com ͶƱ+1
LG_ApplySetLeagueTask(WULIN_LGTYPE_REGISTER, rolename, WULIN_LGTASK_DATE, date("%d")) 
LG_ApplySetLeagueTask(WULIN_LGTYPE_REGISTER, rolename, WULIN_LGTASK_TIME, date("%H%M")) 
LG_ApplySetLeagueTask(WULIN_LGTYPE_REGISTER, GetName(), WULIN_LGTASK_CANVOTE, 1)-- script viet hoa By http://tranhba.com  đã bỏ phiếu 
wlls_descript("Ngài đối với <color=yellow>"..safeshow(rolename).."<color> đích bỏ phiếu thành công #") 
WriteLog(date().." Name:"..GetName().." Account:"..GetAccount().."\t hướng ["..rolename.."] bỏ phiếu chọn tổng lĩnh đội ") 
end 

function wulin_getPage(page) 
local tb_pagename = { 
[1] = " tờ thứ nhất ", 
[2] = " tờ thứ hai ", 
[3] = " thứ ba tờ ", 
[4] = " thứ tư tờ ", 
[5] = " thứ năm tờ ", 
[6] = " thứ sáu tờ ", 
[7] = " thứ bảy tờ ", 
[8] = " thứ tám tờ ", 
[9] = " thứ chín tờ ", 
[10] = " thứ mười tờ ", 
[11] = " thứ mười một tờ ", 
[12] = " thứ mười hai tờ ", 
} 
return tb_pagename[page] 
end 

function wulin_queryfinal() 
wulin_showqueryfinal(0,1) 
end 

function wulin_showqueryfinal(start, pages) 
local tbOpp = {} 
local szMsg = " tuyển thủ danh sách như sau #<color=red>#"..wulin_getPage(pages).."#<color>" 
if (getn(_wulin_tb_mem) - start <= 10) then 
for i = 1, getn(_wulin_tb_mem) - start do 
			szMsg = szMsg.."\nĂĂĂĂ"..safeshow(_wulin_tb_mem[start + i])
end 
else 
for i = 1, 10 do 
			szMsg = szMsg.."\nĂĂĂĂ"..safeshow(_wulin_tb_mem[start + i])
-- script viet hoa By http://tranhba.com 			tbOpp[getn(tbOpp) + 1] = _wulin_tb_mem[start + i].."/#wulin_showqueryfinal("..(start + 10)..","..(pages + 1)..")"
end 
		tbOpp[getn(tbOpp) + 1] = "下一页/#wulin_showqueryfinal("..(start + 10)..","..(pages + 1)..")"
end 
if (pages ~= 1) then 
		tbOpp[getn(tbOpp) + 1] = "上一页/#wulin_showqueryfinal("..(start - 10)..","..(pages - 1)..")"
end 
	tbOpp[getn(tbOpp) + 1] = "取消/OnCancel"
wlls_descript(szMsg, tbOpp) 
end 

function wulin_giveback() 
if (FALSE(wulin_check_cangiveback())) then 
return 
end 
local n_money = LG_GetLeagueTask(WULIN_LGTYPE_ELECTOR, GetName(), WULIN_LGTASK_MONEY) 
if (n_money > 500) then 
wlls_descript("Bởi vì ngài sở đầu số tiền vì <color=red>"..(n_money*WULIN_MONEYBASE).." hai <color> lớn hơn <color=red>5 ức <color> , ta đem phân lần trả lại ngài đích tất cả đầu chú số tiền , mỗi lần trả lại số tiền thượng hạn vì <color=red>5 ức <color> . ","Hiểu , xin/mời trả lại cho ta /#wulin_sure2giveback(500)","Ta chờ một chút trở lại nhận lấy /OnCancel") 
else 
wlls_descript("Ngài đích đầu chú số tiền vì <color=red>"..(n_money*WULIN_MONEYBASE).."<color> hai , bây giờ thu hồi sao ? ","Dạ/ừ , xin/mời trả lại cho ta /#wulin_sure2giveback("..n_money..")","Ta chờ một chút trở lại nhận lấy /OnCancel") 
end 
end 

function wulin_sure2giveback(n_money) 
if (FALSE(wulin_check_cangiveback())) then 
return 
end 
local curmoney = LG_GetLeagueTask(WULIN_LGTYPE_ELECTOR, GetName(), WULIN_LGTASK_MONEY) 
if (n_money > curmoney) then 
return 
end 
LG_ApplyAppendLeagueTask(WULIN_LGTYPE_ELECTOR, GetName(), WULIN_LGTASK_MONEY, (-n_money)) 
Earn(n_money * WULIN_MONEYBASE) 
if (n_money == curmoney) then 
wlls_descript("Ngài đích đầu chú kim <color=red>"..(n_money * WULIN_MONEYBASE).."<color> hai , đã trả lại cho ngài , xin/mời nghiệm thu . ") 
else 
wlls_descript("Ngài đích đầu chú kim <color=red>"..(n_money * WULIN_MONEYBASE).."<color> hai , đã trả lại cho ngài , xin/mời nghiệm thu . ngài còn có còn thừa lại khoản ngạch "..((curmoney - n_money) * WULIN_MONEYBASE).." , xin nhớ phải tới lấy trở về . ") 
end 
WriteLog(date().." Name:"..GetName().." Account:"..GetAccount().." nhận lấy trở về đầu chú kim "..(n_money*WULIN_MONEYBASE)) 
end 

function wulin_check_cangiveback() 
if (FALSE(LG_GetLeagueObj(WULIN_LGTYPE_ELECTOR, GetName()))) then 
wlls_descript("Ngài chưa từng có tham gia đại hội võ lâm tuyển thủ tư cách đích cạnh đầu . chỉ có tham gia cạnh đầu hơn nữa cạnh đầu thất bại nhà chơi mới có thể dẫn trở về toàn ngạch đích đầu chú số tiền . ") 
return nil 
else 
if (not FALSE(LG_GetLeagueObj(WULIN_LGTYPE_REGISTER, GetName()))) then 
wlls_descript("Ngài thành công cạnh đầu vì đại hội võ lâm tuyển thủ , cũng không cần còn muốn trứ cầm trở về đầu chú kim liễu . ") 
return nil 
elseif (LG_GetLeagueTask(WULIN_LGTYPE_ELECTOR, GetName(), WULIN_LGTASK_MONEY) <= 0) then 
wlls_descript("Ngài đã toàn ngạch dẫn trở về đầu chú kim , không có gì có thể trả lại cho ngài đích lâu #") 
return nil 
elseif (GetCash() >= 1000000000) then 
wlls_descript("Ngài trên người mang đích tiền quá nhiều , để ngừa vạn nhất , ngài hay là trước đem túi đeo lưng đích tiền chứa lại đến lấy đi . ") 
return nil 
end 
end 
return 1 
end 

WULIN_TB_INFO = { 
"######<color=red> đại hội võ lâm nói trước tư cách xác nhận <color>\n## cụ bị vào vi tư cách đích tuyển thủ , ở nhất định kỳ hạn <color=yellow>#3 tháng 3 ngày ~3 tháng 16 ngày #<color> bên trong , ở chỗ này của ta xác định ghi danh tham gia thứ hai giới đại hội võ lâm , là có thể đạt được thứ hai giới đại hội võ lâm - tuyển thủ tư cách . ở trong vòng thời gian quy định , chưa có xác định ghi danh tuyển thủ tham gia là coi là <color=yellow> tự động bỏ cuộc <color> , kỳ danh ngạch tự động kế vào cạnh đầu tuyển thủ danh ngạch trung . \n##<color=yellow> cụ có nói trước vào vi tư cách đích tuyển thủ bao gồm #<color>\n## kiếp trước giới thập đại cao thủ # chặn chỉ 2006 năm 2 tháng 28 ngày 24#00# . \n## thượng giới đại hội võ lâm tất cả tranh tài # đoàn thể cuộc so tài ngoại trừ # đích vệ miện vô địch . \n## các giới võ lâm liên cuộc so tài trước 4 tên # căn cứ các khu dùng/uống cũng dùng/uống đích bất đồng tình huống có điều bất đồng #\n<color=red> tường tình xin gặp quan phương trang web jx.kingsoft.com<color>", 
"######<color=red> đại hội võ lâm tuyển thủ tư cách cạnh đầu <color>\n## mỗi tổ phục vụ khí có <color=yellow>"..WULIN_MAXMEMBER.." tên <color> đại hội võ lâm tuyển thủ , trừ đi nói trước vào vi tư cách đích tuyển thủ , sẽ còn sót lại nhất định cạnh đầu tuyển thủ danh ngạch , đồng thời ở trong vòng thời gian quy định , chưa có xác định ghi danh tham gia đại hội võ lâm đích # có vào vi tư cách đích # tuyển thủ là coi là tự động bỏ cuộc , kỳ danh ngạch tự động kế vào cạnh đầu tuyển thủ danh ngạch trung . \n## cạnh đầu phương pháp chọn lựa <color=yellow> thầm ngọn cạnh đầu <color> . mỗi tên nhà chơi có thể tự do đầu chú số tiền , nhưng chỉ có thể tuần tra mình <color=yellow> đầu chú số tiền cùng với đứng hàng tình huống <color> . ở cạnh đầu thời gian <color=yellow>#3 tháng 10 ngày ~3 tháng 16 ngày #<color> sau khi kết thúc , sẽ căn cứ đầu chú số tiền đứng hàng , cho cùng tương ứng tuyển thủ thứ hai giới đại hội võ lâm - tuyển thủ tư cách . \n## cạnh đầu thành công tuyển thủ , kỳ đầu chú số tiền đem làm cạnh đầu tư kim , từ hệ thống thu lấy # cạnh đầu thất bại tuyển thủ , là có thể toàn ngạch dẫn trở về mình đầu chú kim . mỗi lần nhiều nhất lui phản cho tuyển thủ đích số tiền thượng hạn vì 5 ức . \n## tham dự cạnh đầu đích nhà chơi cấp bậc nhất định phải <color=yellow> không nhỏ với 90 cấp <color> , hơn nữa xếp vào quá một <color=yellow> môn phái <color> . đã lấy được nói trước vào vi tư cách cùng đại hội võ lâm tuyển thủ tư cách đích tuyển thủ không thể tham dự cạnh đầu . ", 
"######<color=red> phiếu chọn đại hội võ lâm tổng lĩnh đội <color>\n## ở đại hội võ lâm tuyển thủ tư cách xác định sau này , tất cả tuyển thủ có thể ở chỗ này của ta bỏ phiếu lựa chọn vốn khu dùng/uống đích tổng lĩnh đội , lựa chọn phương pháp vì <color=yellow> điền viết tên hoặc trực tiếp nhóm ra tuyển thủ tên chọn hạng <color> , mỗi tên tuyển thủ chỉ có thể <color=yellow> đầu 1 phiếu <color> . bỏ phiếu thời gian <color=yellow>#3 tháng 17 ngày ~3 tháng 23 ngày #<color> chặn chỉ sau , số phiếu đệ nhất tuyển thủ trở thành nên khu dùng/uống đích <color=yellow> tổng lĩnh đội <color># tức đại hội võ lâm phục vụ khí nên phục vụ khí bang hội đích bang chủ ## số phiếu thứ 2-8 tên là vì đại hội võ lâm phục vụ khí nên phục vụ khí bang hội đích <color=yellow> trưởng lão <color> . " 
} 
-- script viet hoa By http://tranhba.com  đại hội võ lâm dự chọn trợ giúp 
function wulin_helpinfo() 
wlls_descript(WULIN_TB_INFO[1],"Đại hội võ lâm tuyển thủ tư cách cạnh đầu /wulin_helpinfo_1","Phiếu chọn đại hội võ lâm tổng lĩnh đội /wulin_helpinfo_2","Cám ơn , ta rõ ràng /OnCancel") 
end 

function wulin_helpinfo_1() 
wlls_descript(WULIN_TB_INFO[2],"Đại hội võ lâm nói trước tư cách xác nhận /wulin_helpinfo","Phiếu chọn đại hội võ lâm tổng lĩnh đội /wulin_helpinfo_2","Cám ơn , ta rõ ràng /OnCancel") 
end 

function wulin_helpinfo_2() 
wlls_descript(WULIN_TB_INFO[3],"Đại hội võ lâm nói trước tư cách xác nhận /wulin_helpinfo","Đại hội võ lâm tuyển thủ tư cách cạnh đầu /wulin_helpinfo_1","Cám ơn , ta rõ ràng /OnCancel") 
end 

function OnCancel() 
end 

-- script viet hoa By http://tranhba.com  tuần tra tổng lĩnh đội 
function wulin_queryleader() 
local szMsg = " tổng lĩnh đội # bang chủ # cùng phó lĩnh đội # trưởng lão # như sau #" 
for i = getn(_wulin_tb_leader), 1, -1 do 
if (_wulin_tb_leader[i][2] == 1) then 
szMsg = szMsg.."\n##"..safeshow(_wulin_tb_leader[i][1]).."<color=red># bang chủ #<color>" 
else 
szMsg = szMsg.."\n##"..safeshow(_wulin_tb_leader[i][1]).."<color=red># trưởng lão #<color>" 
end 
end 
wlls_descript(szMsg) 
end 

function wulin_creatNewmember(n_lgtype, pname, paccount) 
-- script viet hoa By http://tranhba.com  khai sáng chiến đội 
local nNewLeagueID = LG_CreateLeagueObj() -- script viet hoa By http://tranhba.com  sinh thành xã đoàn số liệu đối tượng ( trở về đối tượng ID) 
LG_SetLeagueInfo(nNewLeagueID, n_lgtype, pname) -- script viet hoa By http://tranhba.com  thiết trí xã đoàn tin tức ( loại hình # tên ) 
LG_ApplyAddLeague(nNewLeagueID, "", "") 
LG_FreeLeagueObj(nNewLeagueID) 

-- script viet hoa By http://tranhba.com  gia nhập chiến đội 
-- script viet hoa By http://tranhba.com  đem account làm thành một người khác chiến đội 
-- script viet hoa By http://tranhba.com WULIN_LGTYPE_ACCOUNT 
-- script viet hoa By http://tranhba.com roleaccount 
if (FALSE(LG_GetLeagueObj(WULIN_LGTYPE_ACCOUNT, paccount))) then 
local nNewLeagueID = LG_CreateLeagueObj() -- script viet hoa By http://tranhba.com  sinh thành xã đoàn số liệu đối tượng ( trở về đối tượng ID) 
LG_SetLeagueInfo(nNewLeagueID, WULIN_LGTYPE_ACCOUNT, paccount) -- script viet hoa By http://tranhba.com  thiết trí xã đoàn tin tức ( loại hình # tên ) 
LG_ApplyAddLeague(nNewLeagueID, "", "") 
LG_FreeLeagueObj(nNewLeagueID) 
end 

-- script viet hoa By http://tranhba.com  gia nhập chiến đội lấy trương mục 
local nMemberID = LGM_CreateMemberObj() -- script viet hoa By http://tranhba.com  sinh thành xã đoàn thành viên số liệu đối tượng ( trở về đối tượng ID) 
-- script viet hoa By http://tranhba.com  thiết trí xã đoàn thành viên đích tin tức ( vai trò tên # chức vị # xã đoàn loại hình # xã đoàn tên ) 
LGM_SetMemberInfo(nMemberID, pname, 0, WULIN_LGTYPE_ACCOUNT, paccount) 
LGM_ApplyAddMember(nMemberID, "", "") 
LGM_FreeMemberObj(nMemberID) 
end 

function wulin_title() 
wlls_descript("Tất cả đạt được thứ hai giới đại hội võ lâm tuyển thủ tư cách đích nhà chơi , có thể nhận lấy <color=red>“ thứ hai giới đại hội võ lâm tuyển thủ ”<color> đích danh hiệu . nên danh hiệu kéo dài thời gian tới <color=red>4 tháng 30 ngày <color> , ngài xác định bây giờ nhận lấy sao ? ","Ta mấu chốt lấy /wulin_sure2title","Hủy bỏ /OnCancel") 
end 

function wulin_sure2title() 
if (not FALSE(LG_GetLeagueObj(WULIN_LGTYPE_REGISTER, GetName()))) then 
Title_AddTitle(99, 2, 4302359); -- script viet hoa By http://tranhba.com  lấy trò chơi thời gian chặn chỉ , tháng ngày lúc/khi 
Title_ActiveTitle(99); 
SetTask(1122, 99) 
wlls_descript("Chúc mừng ngài đạt được <color=red>“ thứ hai giới đại hội võ lâm tuyển thủ danh hiệu ”<color> . ") 
else 
wlls_descript("Ngài bây giờ không phải là thứ hai giới đại hội võ lâm tuyển thủ , xin/mời ngài thông qua xác nhận nói trước vào vi tư cách hoặc là cạnh đầu đại hội tuyển thủ lấy được tuyển thủ tư cách sau trở lại nhận lấy tuyển thủ đầu hàm . ") 
end 
end
