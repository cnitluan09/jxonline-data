-- script viet hoa By http://tranhba.com  văn kiện tên ##makesnowman.lua 
-- script viet hoa By http://tranhba.com  người khai sáng ##zhongchaolong 
-- script viet hoa By http://tranhba.com  khai sáng thời gian #2007-11-23 10:56:30 

Include("\\script\\event\\xmas06_makesnowman\\head.lua") 
Include("\\script\\task\\system\\task_string.lua"); 
Include("\\script\\lib\\basic.lua"); 
function main() 
xmas07_makeSnowMan_main() 
end 
function xmas07_makeSnowMan_main() 
if xmas07_makeSnowMan_isActPeriod() == 0 then 
Say(format("Hoạt động <color=yellow>%s<color> đã kết thúc !",xmas07_makeSnowMan_ActName),0) 
return 0; 
end 
local tbDialog = 
{ 
"<dec><npc> ha ha , giáng sinh vui vẻ #", 
" Ta muốn hiểu rõ nội dung hoạt động /xmas07_makeSnowMan_Content", 
" Ta muốn tạo người tuyết ./xmas07_makeSnowMan_wantCompose", 
" Kết thúc đối thoại /OnCancel", 
} 

CreateTaskSay(tbDialog) 
end 
function xmas07_makeSnowMan_Content() 
local tbDialog = 
{ 
"<dec><npc> Từ <color=red>0h00 ngày 08-06-2014 đến 24h00 ngày 08-07-2014<color>, các võ lâm nhân sĩ đánh quái nhặt được <color=yellow> Giáng sinh hộp quà <color>, mở ra Giáng sinh hộp quà nhận được nguyên liệu làm người tuyết. Thu tập đủ nguyên liệu sau , có thể đến chế tạo <color=yellow> các loại người tuyết <color> .<enter> ở ngoài thành khu vực , sử dụng Hoàng Tuyết Nhân , Tử Tuyết Nhân , hoặc là Lục Tuyết Nhân có thể nhận được <color=red>1000000 kinh nghiệm <color> cùng với một <color=red> Vật phẩm <color>, dĩ nhiên , nếu như may mắn , có thể kêu lên <color=yellow> Boss Người Tuyết<color>, đánh bại Boss Người Tuyết có cơ hội nhận được phần thưởng có giá trị", 
" Ha ha ha , ta biết /xmas07_makeSnowMan_main" 
} 
CreateTaskSay(tbDialog) 
end 
function xmas07_makeSnowMan_wantCompose() 
local tbDialog = 
{ 
"<dec><npc> Các võ lâm nhân sĩ lúc đánh quái có cơ hội nhặt được <color=yellow> Băng Tinh <color> hệ Kim , hệ Mộc, hệ Thủy, hệ Hỏa, hệ Thổ. Sử dụng <color=yellow> Băng Tinh <color> đem làm người tuyết , đại hiệp muốn loại nào ? ", 
" Ta muốn tạo Người tuyết thường /#xmas2007_makeSnowMan_compose([[Yellow]])", 
" Ta muốn tạo Người tuyết đặc biệt /#xmas2007_makeSnowMan_compose([[Yellow_db]])", 
" Ta muốn tạo Người tuyết choàng khăn xanh (thường) /#xmas2007_makeSnowMan_compose([[Purple]])", 
" Ta muốn tạo Người tuyết choàng khăn xanh (đặc biệt) /#xmas2007_makeSnowMan_compose([[Purple_db]])", 
" Ta muốn tạo Người tuyết choàng khăn đỏ (thường) /#xmas2007_makeSnowMan_compose([[Green]])", 
" Ta muốn tạo Người tuyết choàng khăn đỏ (đặc biệt) /#xmas2007_makeSnowMan_compose([[Green_db]])", 
" Chờ một chút trở lại /OnCancel" 
} 
CreateTaskSay(tbDialog) 
end 
xmas2007_makeSnowMan_tbItem = 
{ 
{1, {6,1,1324,1,0,0},"Người tuyết thường "}, 
{1, {6,1,1321,1,0,0},"Người tuyết đặc biệt "}, 
{1, {6,1,1322,1,0,0},"Người tuyết choàng khăn xanh (thường) "}, 
{1, {6,1,1319,1,0,0},"Người tuyết choàng khăn xanh (đặc biệt) "}, 
{1, {6,1,1323,1,0,0},"Người tuyết choàng khăn đỏ (thường) "}, 
{1, {6,1,1320,1,0,0},"Người tuyết choàng khăn đỏ (đặc biệt) "}, 
} 
xmas2007_makeSnowMan_tbMaterial = 
{ 
{0, {6,1,1312,nil,nil,nil},"Hoa tuyết "}, 
{0, {6,1,1314,nil,nil,nil},"Cành thông "}, 
{0, {6,1,1313,nil,nil,nil},"Cà rốt "}, 
{0, {6,1,1315,nil,nil,nil},"Nón giáng sinh "}, 
{0, {6,1,1316,nil,nil,nil}, "Khăn choàng (xanh) "}, 
{0, {6,1,1317,nil,nil,nil},"Khăn choàng (đỏ) "}, 
{0, {6,1,1318,nil,nil,nil},"Cây thông "}, 
} 
xmas2007_makeSnowMan_Recipe = 
{ 
	Yellow	= {tbItemList = {5,2,1,1,0,0,0}, nMoney = 0, tbResult = xmas2007_makeSnowMan_tbItem[1]},		-- script viet hoa By http://tranhba.com 1五色冰晶 + 2 金冰晶 + 3 木冰晶 + 4 水冰晶 + 5 火冰晶 + 6 土冰晶
	Yellow_db	= {tbItemList = {5,2,1,1,0,0,1}, nMoney = 10000, tbResult = xmas2007_makeSnowMan_tbItem[2]},
                Purple	= {tbItemList = {5,2,1,1,1,0,0}, nMoney = 0, tbResult = xmas2007_makeSnowMan_tbItem[3]},		-- script viet hoa By http://tranhba.com 0五色冰晶 + 2 金冰晶 + 3 木冰晶 + 4 水冰晶 + 5 火冰晶 + 6 土冰晶
	Purple_db	= {tbItemList = {5,2,1,1,1,0,1}, nMoney = 20000, tbResult = xmas2007_makeSnowMan_tbItem[4]},
                Green	= {tbItemList = {5,2,1,1,0,1,0},nMoney = 0, tbResult = xmas2007_makeSnowMan_tbItem[5]},	-- script viet hoa By http://tranhba.com 10 万两 + 0五色冰晶 + 2 金冰晶 + 3 木冰晶 + 4 水冰晶 + 5 火冰晶 + 6 土冰晶
                Green_db	= {tbItemList = {5,2,1,1,0,1,1},nMoney = 30000, tbResult = xmas2007_makeSnowMan_tbItem[6]},
} 

function xmas2007_makeSnowMan_ComposeConfirm(szSelect) 
local tbMaterial = xmas2007_makeSnowMan_tbMaterial; 
local szMaterialList = nil; 
for i=1,getn(tbMaterial) do 
tbMaterial[i][1] = xmas2007_makeSnowMan_Recipe[szSelect].tbItemList[i]; 
if tbMaterial[i][1] ~= 0 then 
if not szMaterialList then 
szMaterialList = format("<color=red>%d<color> <color=yellow>%s<color>",tbMaterial[i][1],tbMaterial[i][3]) 
else 
szMaterialList = format("%s, <color=red>%d<color> <color=yellow>%s<color>",szMaterialList,tbMaterial[i][1],tbMaterial[i][3]) 
end 
end 
end 
local tbAwardItem = xmas2007_makeSnowMan_Recipe[szSelect].tbResult 
local nMoney = xmas2007_makeSnowMan_Recipe[szSelect].nMoney; 

if xmas2007_makeSnowMan_CheckMaterial(tbMaterial) ~= 1 then 
Say(format("Đại hiệp chưa đủ nguyên liệu , cần phải có %s mới có thể tạo .",szMaterialList), 1 ,"Thật là ngượng ngùng , ta chờ một chút trở lại ./OnCancel") 
return 0; 
end 
if Pay(nMoney) == 0 then 
Say(format("Không thể , mang không đủ tiền , cần <color=yellow>%d<color> hai ",nMoney),0) 
return 0; 
end 
if nMoney ~= 0 then 
Msg2Player(format("Tiêu phí <color=yellow>%d<color> hai ",nMoney)) 
end 
if xmas2007_makeSnowMan_ConsumeMaterial(tbMaterial) ~= 1 then 
Say("Chế tạo thất bại , mất đi một ít nguyên liệu .",0) 
return 0; 
end 
xmas2007_SnowManItem_AddItem(tbAwardItem[3],tbAwardItem[2]); 
Say(format("Tuyết lão người # ha ha , <color=yellow>%s<color> đã tạo thành công liễu , mời tới lấy !",tbAwardItem[3])) 
end 
function xmas2007_makeSnowMan_compose(szSelect) 
local tbMaterial = xmas2007_makeSnowMan_tbMaterial; 
local szMaterialList = nil; 
for i=1,getn(tbMaterial) do 
tbMaterial[i][1] = xmas2007_makeSnowMan_Recipe[szSelect].tbItemList[i]; 
if tbMaterial[i][1] ~= 0 then 
if not szMaterialList then 
szMaterialList = format("<color=red>%d<color> <color=yellow>%s<color>",tbMaterial[i][1],tbMaterial[i][3]) 
else 
szMaterialList = format("%s, <color=red>%d<color> <color=yellow>%s<color>",szMaterialList,tbMaterial[i][1],tbMaterial[i][3]) 
end 
end 
end 
local tbAwardItem = xmas2007_makeSnowMan_Recipe[szSelect].tbResult 
local nMoney = xmas2007_makeSnowMan_Recipe[szSelect].nMoney; 
if nMoney ~= 0 then 
szMaterialList = format("%s, cần phải có <color=yellow>%d<color> hai ",szMaterialList,nMoney) 
end 
local tbNpcSay = 
{ 
format("<dec><npc> Chế tạo <color=yellow>%s<color>, cần %s.",tbAwardItem[3],szMaterialList), 
format("Tạo người tuyết /#xmas2007_makeSnowMan_ComposeConfirm([[%s]])",szSelect), 
"Để cho ta chuẩn bị #/OnCancel", 
} 
CreateTaskSay(tbNpcSay) 
end 

function xmas2007_makeSnowMan_CheckMaterial(tbMaterial) 
for i=1,getn(tbMaterial) do 
local tbItem = tbMaterial[i] 
local nLevel = tbItem[2][4] or -1 
if tbItem[1] > 0 and CalcEquiproomItemCount(tbItem[2][1],tbItem[2][2],tbItem[2][3],nLevel) < tbItem[1] then 
return 0; 
end 
end 
return 1; 
end 

function xmas2007_makeSnowMan_ConsumeMaterial(tbMaterial) 
for i=1,getn(tbMaterial) do 
local tbItem = tbMaterial[i] 
local nLevel = tbItem[2][4] or -1 
-- script viet hoa By http://tranhba.com print(tbItem[1],tbItem[2][1],tbItem[2][2],tbItem[2][3],nLevel) 
if tbItem[1] > 0 and ConsumeEquiproomItem(tbItem[1],tbItem[2][1],tbItem[2][2],tbItem[2][3],nLevel) ~= 1 then 
return 0; 
end 
end 
return 1; 
end 

function OnCancel() 
end 
