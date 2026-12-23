-- script viet hoa By http://tranhba.com  ====================== văn kiện tin tức ====================== 

-- script viet hoa By http://tranhba.com  kiếm hiệp tình duyên in tờ nết bản Việt Nam thu lệ phí bản - đạo cụ : sát thủ bí bảo 
-- script viet hoa By http://tranhba.com  văn kiện tên ##shashou_mibao.lua 
-- script viet hoa By http://tranhba.com  người khai sáng ## tử không phải là ngư 
-- script viet hoa By http://tranhba.com  khai sáng thời gian #2010-05-24 11:40:18 

-- script viet hoa By http://tranhba.com  ====================================================== 

Include("\\script\\lib\\awardtemplet.lua");		-- script viet hoa By http://tranhba.com  奖励模板
local n_XuanTian_Chui = 6; 

tbItem_Mibao = { 
{szName = " tiên thảo lộ ",tbProp = {6,1,71,1,1,0}, nRate = 15.873},-- script viet hoa By http://tranhba.com ok 
{szName = " tử mãng làm ", tbProp = {6,1,2350,1,1,0}, nRate = 0.2},-- script viet hoa By http://tranhba.com ok 
{szName = " huyền viên làm ", tbProp = {6,1,2351,1,1,0}, nRate = 0.5},-- script viet hoa By http://tranhba.com ok 
{szName = " tử mãng làm ", tbProp = {6,1,2350,1,1,0}, nRate = 0.1},-- script viet hoa By http://tranhba.com ok 
{szName = " huyền viên làm ", tbProp = {6,1,2351,1,1,0}, nRate = 0.1},-- script viet hoa By http://tranhba.com ok 
{szName = " đại lực hoàn ", tbProp = {6,0,3,1,1,0}, nRate = 25},-- script viet hoa By http://tranhba.com ok 
{szName = " nhanh chóng hoàn ", tbProp = {6,0,6,1,1,0}, nRate = 25},-- script viet hoa By http://tranhba.com ok 
{szName = " khiêu chiến lễ túi ", tbProp = {6,1,2006,1,1,0}, nRate = 20},-- script viet hoa By http://tranhba.com ok 
{szName = " huy hoàng quả ( cao ) ", tbProp = {6,1,906,1,1,0}, nRate = 10, nExpiredTime = 10080},-- script viet hoa By http://tranhba.com ok 
{szName = " hoàng kim chi quả ", tbProp = {6,1,907,1,1,0}, nRate = 0.5, nExpiredTime = 10080},-- script viet hoa By http://tranhba.com ok 
{szName = " hồi thiên tái tạo cẩm nang ", tbProp = {6,1,1781,1,1,0}, nRate = 3, tbParam = {60}}, -- script viet hoa By http://tranhba.com  cẩm nang bao hàm 60 cá -- script viet hoa By http://tranhba.com ok 
} 

function main(nItemIdx) 
local n_curcnt = CalcItemCount(3, 6,1,2348,-1); 
if (n_curcnt < %n_XuanTian_Chui) then 
Msg2Player(format("Cần %d %s, các hạ sở mang số lượng không đủ !", %n_XuanTian_Chui,"Huyền thiên chùy ")); 
return 1 
end 
if (CalcFreeItemCellCount() >= 3 and ConsumeItem(3, %n_XuanTian_Chui, 6,1,2348,-1)) then 
tbAwardTemplet:GiveAwardByList(tbItem_Mibao, format("USE %s","Dã tẩu đích bí bảo ")) 
AddStatData("baoxiangxiaohao_kaishashoumibao", 1) -- script viet hoa By http://tranhba.com  số liệu chôn điểm thứ nhất kỳ 
else 
Msg2Player("Túi bên trong chỗ trống chưa đủ ! "); 
return 1 
end 
end 
