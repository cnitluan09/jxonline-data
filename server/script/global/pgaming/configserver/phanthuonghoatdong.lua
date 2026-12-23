---------------Youtube PGaming---------------
IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")

SoLuongRuongTrongNhanThuong = 10

if ChinhServerPkNhanFullDoVaCap == 1 then
--------------------------------------------------------------------------------------------------------------------------------
--												Phong Lăng Độ																  --
--------------------------------------------------------------------------------------------------------------------------------
function PhanThuong_BossThuyTacPhongLangDo()
local nRuong = CalcFreeItemCellCount() 
if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
end
			tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4903,1,0,0}, nCount = 5,nBindState = -2}, "test", 1);
end
--Phần thưởng kết thúc Phong Lăng Độ bắng lệnh bài phong lăng độ
TAB_LBPLD = {
			{szName="<color=pink>Võ Lâm Lệnh", tbProp={6,1,4903,1,0,0}, nCount = 5,nBindState = -2},
		}
--Phần thưởng kết thúc Phong Lăng Độ bắng lệnh bài thủy tặc
TAB_LBTT = {
			{szName="<color=pink>Võ Lâm Lệnh", tbProp={6,1,4903,1,0,0}, nCount = 5,nBindState = -2},
		}
--------------------------------------------------------------------------------------------------------------------------------
--													Vượt ải																	  --
--------------------------------------------------------------------------------------------------------------------------------
function PhanThuong_VuotAi()
local nRuong = CalcFreeItemCellCount() 
if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
end
	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4903,1,0,0}, nCount = 10,nBindState = -2}, "test", 1);
end
--------------------------------------------------------------------------------------------------------------------------------
--													Tống Kim																  --
--------------------------------------------------------------------------------------------------------------------------------
-- TOp Tống Kim 9h00 tối
tbThuongTop21 = 
	{
		[1]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=500,nBindState = -2},},
		[2]={
		    {szName="Tiền Đồng",tbProp={4,417},nCount=300,nBindState = -2},},
		[3]={
		    {szName="Tiền Đồng",tbProp={4,417},nCount=200,nBindState = -2},},
		[4]={
		   {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[5]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[6]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[7]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[8]={		             
			{szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[9]={		             
			{szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[10]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},
		},
	}
-- TOp Tống Kim Cưới tuần
tbThuongTopT7 = 
	{
		[1]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=500,nBindState = -2},},
		[2]={
		    {szName="Tiền Đồng",tbProp={4,417},nCount=300,nBindState = -2},},
		[3]={
		    {szName="Tiền Đồng",tbProp={4,417},nCount=200,nBindState = -2},},
		[4]={
		   {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[5]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[6]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[7]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[8]={		             
			{szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[9]={		             
			{szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},},
		[10]={		             
		    {szName="Tiền Đồng",tbProp={4,417},nCount=100,nBindState = -2},
		},
	}
--Vòng Sáng
function vongsangtop1()
n_title = 5001 --- ID Danh hieu
local nServerTime = GetCurServerTime()+ 72000;
local nDate = FormatTime2Number(nServerTime);
local nDay = floor(mod(nDate,1000000) / 10000);
local nMon = mod(floor(nDate / 1000000) , 100)
local nTime = nMon * 1000000 + nDay * 10000 
Title_AddTitle(n_title, 2, nTime)
Title_ActiveTitle(n_title)
SetTask(1122, n_title);
Msg2Player("<color=pink>Bạn nhận được vòng sáng danh hiệu Đệ Nhất Tống Kim xin hãy thoát game để hiện vòng")
end

function vongsangtop2()
n_title = 5002 --- ID Danh hieu
local nServerTime = GetCurServerTime()+ 72000;
local nDate = FormatTime2Number(nServerTime);
local nDay = floor(mod(nDate,1000000) / 10000);
local nMon = mod(floor(nDate / 1000000) , 100)
local nTime = nMon * 1000000 + nDay * 10000 
Title_AddTitle(n_title, 2, nTime)
Title_ActiveTitle(n_title)
SetTask(1122, n_title);
Msg2Player("<color=pink>Bạn nhận được vòng sáng danh hiệu Đệ Nhất Tống Kim xin hãy thoát game để hiện vòng")
end

function vongsangtop3()
n_title = 5003 --- ID Danh hieu
local nServerTime = GetCurServerTime()+ 72000;
local nDate = FormatTime2Number(nServerTime);
local nDay = floor(mod(nDate,1000000) / 10000);
local nMon = mod(floor(nDate / 1000000) , 100)
local nTime = nMon * 1000000 + nDay * 10000 
Title_AddTitle(n_title, 2, nTime)
Title_ActiveTitle(n_title)
SetTask(1122, n_title);
Msg2Player("<color=pink>Bạn nhận được vòng sáng danh hiệu Đệ Nhất Tống Kim xin hãy thoát game để hiện vòng")
end	
--------------------------------------------------------------------------------------------------------------------------------
--													Boss Sát Thủ														   	  --
--------------------------------------------------------------------------------------------------------------------------------
function bosssatthu2x()
--local nRuong = CalcFreeItemCellCount() 
--if nRuong < SoLuongRuongTrongNhanThuong then
--		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
--		return 1
--end
AddOwnExp(10000)
end

function bosssatthu3x()
--local nRuong = CalcFreeItemCellCount() 
--if nRuong < SoLuongRuongTrongNhanThuong then
--		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
--		return 1
--end
AddOwnExp(30000)
end

function bosssatthu4x()
--local nRuong = CalcFreeItemCellCount() 
--if nRuong < SoLuongRuongTrongNhanThuong then
--		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
--		return 1
--end
AddOwnExp(50000)
end

function bosssatthu5x()
--local nRuong = CalcFreeItemCellCount() 
--if nRuong < SoLuongRuongTrongNhanThuong then
--		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
--		return 1
--end
AddOwnExp(100000)
end

function bosssatthu6x()
--local nRuong = CalcFreeItemCellCount() 
--if nRuong < SoLuongRuongTrongNhanThuong then
--		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
--		return 1
--end
AddOwnExp(300000)
end

function bosssatthu7x()
--local nRuong = CalcFreeItemCellCount() 
--if nRuong < SoLuongRuongTrongNhanThuong then
--		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
--		return 1
--end
AddOwnExp(500000)
end

function bosssatthu8x()
--local nRuong = CalcFreeItemCellCount() 
--if nRuong < SoLuongRuongTrongNhanThuong then
--		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
--		return 1
--end
AddOwnExp(1000000)
end

function bosssatthu9x()
local nRuong = CalcFreeItemCellCount() 
if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
end
tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4903,1,0,0}, nCount = 1,nBindState = -2}, "test", 1);
AddOwnExp(2000000)
end
--------------------------------------------------------------------------------------------------------------------------------
--														Tín Sứ															 	  --
--------------------------------------------------------------------------------------------------------------------------------
function PhanThuong_TinSu()
	local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
	local nTodayTaskCount = GetTask(5749)
	if nTodayTaskCount == 1 then
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4903,1,0,0}, nCount = 5,nBindState = -2}, "test", 1);
	end
	if nTodayTaskCount == 2 then
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,4903,1,0,0}, nCount = 5,nBindState = -2}, "test", 1);
	end
end
--------------------------------------------------------------------------------------------------------------------------------
--													Boss Hoàng Kim															  --
--------------------------------------------------------------------------------------------------------------------------------
tbVnNewItemDropBossAward = {
	{{szName="Võ Lâm Lệnh",tbProp={6,1,4903,1,0,0}, nCount = 50,nBindState = -2},},
	--{{szName="Bắc Đẩu Thuần Mã Thuật",tbProp={6,1,4894,1,0,0},nCount=1,nRate=3},},
	--{{szName="Mảnh Kim Bài",tbProp={6,1,1774,1,0,0},nCount=1,nRate=0.003},},
	--{{szName="Mảnh Ngọc Bài",tbProp={6,1,1775,1,0,0},nCount=1,nRate=0.001},},
}
--------------------------------------------------------------------------------------------------------------------------------
--													Loạn Chiến Cửu Châu Cốc															  --
--------------------------------------------------------------------------------------------------------------------------------
--Mỗi mốc phần thưởng radom 1 món
--Phần thưởng mỗi trận
PhanThuongMoiTranLoanChien = 
{
	[1] = 1000000,
}
--Phần thưởng cuối cùng
PhanThuongNguoiCuoiCungLoanChien = 
{
	[1]={szName="Võ Lâm Lệnh",tbProp={6,1,4903,1,0,0}, nCount = 10,nBindState = -2},	
}
--------------------------------------------------------------------------------------------------------------------------------
--													Đấu Ngưu															  --
--------------------------------------------------------------------------------------------------------------------------------
--Phần thưởng rương đấu ngưu
PhanThuongRuongDauNguu = 
{
	{nExp = 5000000},
	{			
		{szName="Võ Lâm Lệnh", tbProp={6,1,4903,1,0,0}, nCount = 20,nBindState = -2},
	}
}
--Phần thưởng người thắng cuộc
PhanThuongNguoiThangCuocDauNguu = 
{
	{nExp = 10000000},
	{
		{szName="Võ Lâm Lệnh", tbProp={6,1,4903,1,0,0}, nCount = 50,nBindState = -2},
	}
}
--------------------------------------------------------------------------------------------------------------------------------
--													Phần thưởng Đua Top															  --
--------------------------------------------------------------------------------------------------------------------------------
_TitleTopLvl = 
{
	{TitleID = 212, TitleName = "Duy Ngã Độc Tôn", Xu = 500,},
	{TitleID = 213, TitleName = "Hành Giả Vô Song", Xu = 400,},
	{TitleID = 214, TitleName = "Độc Bá Thiên Hạ", Xu = 300,},
}

tbAwardRank = {
		[1] = {
			{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=5,nBindState = -2},			
		},
		[2] = {
			{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=3,nBindState = -2},
		},
		[3] = {
			{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=2,nBindState = -2},
		},
	}
--------------------------------------------------------------------------------------------------------------------------------
--													Lễ Bao Công Thành															  --
--------------------------------------------------------------------------------------------------------------------------------
CongThanhLeBao = {
{szName="Võ Lâm Lệnh", tbProp={6,1,4903,1,0,0}, nRate=60, nCount = 2,nBindState = -2},
}

VuTruLeBao = {
{szName="Võ Lâm Lệnh", tbProp={6,1,4903,1,0,0}, nRate=60, nCount = 2,nBindState = -2},
}

--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------
--															Phần thưởng chế độ Bình Thường											   			  --
--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------

else
--------------------------------------------------------------------------------------------------------------------------------
--												Phong Lăng Độ																  --
--------------------------------------------------------------------------------------------------------------------------------
function PhanThuong_BossThuyTacPhongLangDo()
local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
			tbAwardTemplet:GiveAwardByList({tbProp = {6,1,71,1,0,0}, nCount = 1}, "test", 1);
end
--Phần thưởng kết thúc Phong Lăng Độ bắng lệnh bài phong lăng độ
TAB_LBPLD = {
			{szName="<color=pink>Huyền Tinh", tbProp={6,1,147,random(1,4),0,0}, nCount = 1},
		}
--Phần thưởng kết thúc Phong Lăng Độ bắng lệnh bài thủy tặc
TAB_LBTT = {
			{szName="<color=pink>Huyền Tinh", tbProp={6,1,147,random(1,4),0,0}, nCount = 1},
		}
--------------------------------------------------------------------------------------------------------------------------------
--													Vượt ải																	  --
--------------------------------------------------------------------------------------------------------------------------------
function PhanThuong_VuotAi()
local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
	AddOwnExp(2000000)
	tbAwardTemplet:GiveAwardByList({tbProp = {6,1,147,random(1,4),0,0}, nCount = 1}, "test", 1);
end
--------------------------------------------------------------------------------------------------------------------------------
--													Tống Kim																  --
--------------------------------------------------------------------------------------------------------------------------------
-- TOp Tống Kim 9h00 tối
tbThuongTop21 = 
	{
		[1]={
			{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=5,},
			{szName="Tử Thủy Tinh",tbProp={4,239,1,0,0,0},nCount=3,},},
		[2]={
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=3,},
			{szName="Tử Thủy Tinh",tbProp={4,239,1,0,0,0},nCount=2,},},
		[3]={
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=2,},
			{szName="Tử Thủy Tinh",tbProp={4,239,1,0,0,0},nCount=1,},},
		[4]={
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,},},
		[5]={		             
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,},},
		[6]={		             
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,},},
		[7]={		             
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,},},
		[8]={		             
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,},},
		[9]={		             
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,},},
		[10]={		             
		    {szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=1,},
		},
	}
-- TOp Tống Kim Cưới tuần
tbThuongTopT7 = 
	{
		[1]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=500},},
		[2]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=300},},
		[3]={
		    {szName="Tiền Đồng",tbProp={4,417},nCount=200},},
		[4]={
		    {szName="Tiền Đồng",tbProp={4,417},nCount=50},},
		[5]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=50},},
		[6]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=50},},
		[7]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=50},},
		[8]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=50},},
		[9]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=50},},
		[10]={
			{szName="Tiền Đồng",tbProp={4,417},nCount=50},},
	}
--Vòng Sáng
function vongsangtop1()
n_title = 5001 --- ID Danh hieu
local nServerTime = GetCurServerTime()+ 72000;
local nDate = FormatTime2Number(nServerTime);
local nDay = floor(mod(nDate,1000000) / 10000);
local nMon = mod(floor(nDate / 1000000) , 100)
local nTime = nMon * 1000000 + nDay * 10000 
Title_AddTitle(n_title, 2, nTime)
Title_ActiveTitle(n_title)
SetTask(1122, n_title);
Msg2Player("<color=pink>Bạn nhận được vòng sáng danh hiệu Đệ Nhất Tống Kim xin hãy thoát game để hiện vòng")
end

function vongsangtop2()
n_title = 5002 --- ID Danh hieu
local nServerTime = GetCurServerTime()+ 72000;
local nDate = FormatTime2Number(nServerTime);
local nDay = floor(mod(nDate,1000000) / 10000);
local nMon = mod(floor(nDate / 1000000) , 100)
local nTime = nMon * 1000000 + nDay * 10000 
Title_AddTitle(n_title, 2, nTime)
Title_ActiveTitle(n_title)
SetTask(1122, n_title);
Msg2Player("<color=pink>Bạn nhận được vòng sáng danh hiệu Đệ Nhất Tống Kim xin hãy thoát game để hiện vòng")
end

function vongsangtop3()
n_title = 5003 --- ID Danh hieu
local nServerTime = GetCurServerTime()+ 72000;
local nDate = FormatTime2Number(nServerTime);
local nDay = floor(mod(nDate,1000000) / 10000);
local nMon = mod(floor(nDate / 1000000) , 100)
local nTime = nMon * 1000000 + nDay * 10000 
Title_AddTitle(n_title, 2, nTime)
Title_ActiveTitle(n_title)
SetTask(1122, n_title);
Msg2Player("<color=pink>Bạn nhận được vòng sáng danh hiệu Đệ Nhất Tống Kim xin hãy thoát game để hiện vòng")
end	
--------------------------------------------------------------------------------------------------------------------------------
--													Boss Sát Thủ														   	  --
--------------------------------------------------------------------------------------------------------------------------------
function bosssatthu2x()
-- local nRuong = CalcFreeItemCellCount() 
	-- if nRuong < SoLuongRuongTrongNhanThuong then
		-- Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		-- return 1
	-- end
AddOwnExp(10000)
end

function bosssatthu3x()
-- local nRuong = CalcFreeItemCellCount() 
	-- if nRuong < SoLuongRuongTrongNhanThuong then
		-- Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		-- return 1
	-- end
AddOwnExp(30000)
end

function bosssatthu4x()
-- local nRuong = CalcFreeItemCellCount() 
	-- if nRuong < SoLuongRuongTrongNhanThuong then
		-- Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		-- return 1
	-- end
AddOwnExp(50000)
end

function bosssatthu5x()
-- local nRuong = CalcFreeItemCellCount() 
	-- if nRuong < SoLuongRuongTrongNhanThuong then
		-- Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		-- return 1
	-- end
AddOwnExp(100000)
end

function bosssatthu6x()
-- local nRuong = CalcFreeItemCellCount() 
	-- if nRuong < SoLuongRuongTrongNhanThuong then
		-- Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		-- return 1
	-- end
AddOwnExp(300000)
end

function bosssatthu7x()
-- local nRuong = CalcFreeItemCellCount() 
	-- if nRuong < SoLuongRuongTrongNhanThuong then
		-- Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		-- return 1
	-- end
AddOwnExp(500000)
end

function bosssatthu8x()
-- local nRuong = CalcFreeItemCellCount() 
	-- if nRuong < SoLuongRuongTrongNhanThuong then
		-- Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		-- return 1
	-- end
AddOwnExp(1000000)
end

function bosssatthu9x()
local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
AddOwnExp(2000000)
end
--------------------------------------------------------------------------------------------------------------------------------
--														Tín Sứ															 	  --
--------------------------------------------------------------------------------------------------------------------------------
function PhanThuong_TinSu()
local nRuong = CalcFreeItemCellCount() 
	if nRuong < SoLuongRuongTrongNhanThuong then
		Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
		return 1
	end
	local nTodayTaskCount = GetTask(5749)
	if nTodayTaskCount == 1 then
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,random(122,124),0,0,0},nCount=1}, "test", 1);
	end
	if nTodayTaskCount == 2 then
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,random(122,124),0,0,0},nCount=1}, "test", 1);
	end
end
--------------------------------------------------------------------------------------------------------------------------------
--													Boss Hoàng Kim															  --
--------------------------------------------------------------------------------------------------------------------------------
tbVnNewItemDropBossAward = {
	{{szName="Tiên Thảo Lộ đặc biệt",tbProp={6,1,1181,1,0,0},nCount=1,nRate=10},},
	{{szName="Bắc Đẩu Thuần Mã Thuật",tbProp={6,1,4894,1,0,0},nCount=1,nRate=3},},
	--{{szName="Mảnh Kim Bài",tbProp={6,1,1774,1,0,0},nCount=1,nRate=0.003},},
	--{{szName="Mảnh Ngọc Bài",tbProp={6,1,1775,1,0,0},nCount=1,nRate=0.001},},
}
--------------------------------------------------------------------------------------------------------------------------------
--													Loạn Chiến Cửu Châu Cốc															  --
--------------------------------------------------------------------------------------------------------------------------------
--Mỗi mốc phần thưởng radom 1 món
--Phần thưởng mỗi trận
PhanThuongMoiTranLoanChien = 
{
	[1] = 1000000,
}
--Phần thưởng cuối cùng
PhanThuongNguoiCuoiCungLoanChien = 
{
	[1]={szName="Tẩy Tủy Kinh",tbProp={6,1,22,1,0,0},nRate = 0.5,nCount=1},	
	[2]={szName="Võ Lâm Mật Tịch",tbProp={6,1,26,1,0,0},nRate = 0.5,nCount=1},	
	[3]={szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nRate = 0.5,nCount=1},
	[4]={szName="Quế Hoa Tửu",tbProp={6,1,125,1,0,0},nCount=1,nRate=0.5},
	[5]={nExp_tl=1,nRate = 98,nCount = 10000000,},	
}
--------------------------------------------------------------------------------------------------------------------------------
--													Đấu Ngưu															  --
--------------------------------------------------------------------------------------------------------------------------------
--Phần thưởng rương đấu ngưu
PhanThuongRuongDauNguu = 
{
	{nExp = 5000000},
	{
		{nExp = 2000000, nRate = 60},				
		{szName="Võ Lâm Mật Tịch", tbProp={6, 1, 26, 1, 0, 0}, nRate = 0.1},
		{szName="Tẩy Tủy Kinh", tbProp={6, 1, 22, 1, 0, 0}, nRate = 0.1},
		{szName="Phúc Duyên Lộ Tiểu", tbProp={6, 1, 122, 1, 0, 0}, nRate = 30},
		{szName="Phúc Duyên Lộ Trung", tbProp={6, 1, 123, 1, 0, 0}, nRate = 5},
		{szName="Phúc Duyên Lộ Đại", tbProp={6, 1, 124, 1, 0, 0}, nRate = 2},
		{szName="Tiên Thảo Lộ", tbProp={6, 1, 71, 1, 0, 0}, nRate = 2.7},
		{szName="Tiên Thảo Lộ Đặc Biệt", tbProp={6, 1, 1181, 1, 0, 0}, nRate = 0.1},
	}
}
--Phần thưởng người thắng cuộc
PhanThuongNguoiThangCuocDauNguu = 
{
	{nExp = 10000000},
	{
		{szName="Võ Lâm Mật Tịch", tbProp={6, 1, 26, 1, 0, 0}, nRate = 0.1},
		{szName="Tẩy Tủy Kinh", tbProp={6, 1, 22, 1, 0, 0}, nRate = 0.1},
		{szName="Phúc Duyên Lộ Tiểu", tbProp={6, 1, 122, 1, 0, 0}, nRate = 57},
		{szName="Phúc Duyên Lộ Trung", tbProp={6, 1, 123, 1, 0, 0}, nRate = 20},
		{szName="Phúc Duyên Lộ Đại", tbProp={6, 1, 124, 1, 0, 0}, nRate = 2},
		{szName="Tiên Thảo Lộ", tbProp={6, 1, 71, 1, 0, 0}, nRate = 20.7},
		{szName="Tiên Thảo Lộ Đặc Biệt", tbProp={6, 1, 1181, 1, 0, 0}, nRate = 0.1},
	}
}
--------------------------------------------------------------------------------------------------------------------------------
--													Phần thưởng Đua Top															  --
--------------------------------------------------------------------------------------------------------------------------------
_TitleTopLvl = 
{
	{TitleID = 212, TitleName = "Duy Ngã Độc Tôn", Xu = 500,},
	{TitleID = 213, TitleName = "Hành Giả Vô Song", Xu = 400,},
	{TitleID = 214, TitleName = "Độc Bá Thiên Hạ", Xu = 300,},
}

tbAwardRank = {
		[1] = {
			{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=5,nBindState = -2},			
		},
		[2] = {
			{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=3,nBindState = -2},
		},
		[3] = {
			{szName="Tiên Thảo Lộ",tbProp={6,1,71,1,0,0},nCount=2,nBindState = -2},
		},
	}
--------------------------------------------------------------------------------------------------------------------------------
--													Lễ Bao Công Thành															  --
--------------------------------------------------------------------------------------------------------------------------------
CongThanhLeBao = {
	{szName="Kinh nghiệm", nExp_tl=1000000,nCount=1, nRate=60},
	{szName="Ngân Lượng",nJxb=10000,nCount=1,nRate = 10},
	{szName="Phúc Duyên Lộ Trung", tbProp={6,1,123,1,0,0},nCount=1, nRate=10},
	{szName="Phúc Duyên Lộ Đại", tbProp={6,1,124,1,0,0},nCount=1, nRate=10},
	{szName="Lệnh bài phong lăng độ", tbProp={4,489},nCount=1, nRate=5},
	{szName="Tiên Thảo Lộ", tbProp={6,1,71,1,0,0},nCount=1, nRate=2},
	{szName="Lam Thủy Tinh", tbProp={4,238,1,1,0,0},tbParam={60},nCount=1, nRate=0.5},
	{szName="Lục Thủy Tinh", tbProp={4,240,1,1,0,0},tbParam={60},nCount=1, nRate=0.5},
	{szName="Tử Thủy Tinh", tbProp={4,239,1,1,0,0},tbParam={60},nCount=1, nRate=0.5},	
	{szName="Tiên Thảo Lộ Đặc Biệt", tbProp={6,1,4650,1,0,0},nCount=1, nRate=0.5},	
	{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},nCount=1,tbParam={60}, nRate=0.5},
	{szName="Huyền Tinh Cấp 5", tbProp={6,1,147,5,0,0,0},nCount=1, nRate=0.5},	
	
}

VuTruLeBao = {
	{szName="Kinh nghiệm", nExp_tl=2000000,nCount=1, nRate=60},
	{szName="Phúc Duyên Lộ Trung", tbProp={6,1,123,1,0,0},nCount=1, nRate=20},
	{szName="Phúc Duyên Lộ Đại", tbProp={6,1,124,1,0,0},nCount=1, nRate=5},
	{szName="Lệnh bài phong lăng độ", tbProp={4,489},nCount=1, nRate=5},
	{szName="Tiên Thảo Lộ", tbProp={6,1,71,1,0,0},nCount=1, nRate=5},
	{szName="Tinh Hồng Bảo Thạch", tbProp={4,353,1,1,0,0},nCount=1,tbParam={60}, nRate=0.5},	
	{szName="Lam Thủy Tinh", tbProp={4,238,1,1,0,0},tbParam={60},nCount=1, nRate=0.5},
	{szName="Lục Thủy Tinh", tbProp={4,240,1,1,0,0},tbParam={60},nCount=1, nRate=0.5},
	{szName="Tử Thủy Tinh", tbProp={4,239,1,1,0,0},tbParam={60},nCount=1, nRate=0.5},
	{szName="Huyền Tinh Cấp 5", tbProp={6,1,147,5,0,0,0},nCount=1, nRate=1},
	{szName="Chìa Khóa Hoàng Kim", tbProp={6,1,4889,1,0,0}, nRate=0.5},
	{szName="Bảo rương trang Bị hoàng kim (Ngẫu nhiên)", tbProp={6,1,random(4879,4888),1,0,0}, nRate=0.5},		
	{szName="Tiên Thảo Lộ Đặc Biệt", tbProp={6,1,4650,1,0,0},nCount=1, nRate=1},	

}
end