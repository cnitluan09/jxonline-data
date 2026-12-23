FILE_LEVEL = "\\settings\\npc\\player\\level_exp.txt"
Include("\\script\\lib\\gb_modulefuncs.lua")
TV_LAST_APPLY_TIME = 1571 -- 上次申请传功时间
TV_CHUANGONG_TIMES = 1572 -- 已传功的次数
TV_CHUANGONG_EAT = 1573 --使用传功丹的次数

IncludeLib("FILESYS")
IncludeLib("LEAGUE")
tabLevelRate = 
{
{100,120,95},--100至120级，传功经验为95%
{121,150,90},
{151,160,80},
}

function GetDesc(nItem)
	local nEndLevel = GetItemParam(nItem, 1);
	local nP2 = GetItemParam(nItem,2);
	local nP3 = GetItemParam(nItem,3);
	local nP4 = GetItemParam(nItem,4);
	local nRestExp = nP4
	nRestExp = SetByte(nRestExp, 3, GetByte(nP3,1))
	nRestExp = SetByte(nRestExp, 4, GetByte(nP3,2))
	nLevelFullExp = tonumber(GetTabFileData(FILE_LEVEL, nEndLevel+ 1, 2))
	local fPerc = format("%.2f", (nEndLevel)+(nRestExp/nLevelFullExp) )
	local str = "Đẳng cấp Tiên đơn:"..fPerc.."\n Đây là một vị cao thủ cấp <color=yellow>"..nEndLevel.." <color> với toàn bộ võ công mình hóa thân thành tiên dược, những người dưới cấp 10 sau khi dùng sẽ tăng nhiều điểm kinh nghiệm! ";
	return str ..client_main(nEndLevel, nRestExp)
end

function main(nItem)
	if (gb_GetModule("Truyền công") ~= 1) then
		Say("Xin lỗi! Chức năng truyền công đã đóng lại, thời gian mở lại xem trang chủ để biết thêm thông tin!", 0)
		return 1
	end
	local nEndLevel = GetItemParam(nItem, 1);
	local nP2 = GetItemParam(nItem,2);
	local nNameId = GetItemParam(nItem,5)
	if (GetLevel() > 10 or GetLastFactionNumber() ~= -1) then
		Say("Xin lỗi! Bạn đã vượt quá cấp 10 hoặc đã gia nhập môn phái không thể sử dụng Nguyên Thần đơn!",0) 
		return 1
	elseif (LG_GetLeagueObjByRole(1,GetName())  ~= 0) then
		Say("Xin lỗi! Người chơi có quan hệ sư đồ không thể sử dụng Nguyên Thần đơn!",0)
		return 1
	end
	local nowday = tonumber(date("%y%m%d"))
	WriteLog(" [Truyền công]:"..nowday.." Acc:"..GetAccount().."Role:"..GetName().." Sử dụng thành công Nguyên Thần đơn! Item: Level:"..nEndLevel.." Exp:"..nP2.." ItemParam5:"..nNameId)
	server_main(nEndLevel, nP2)
end
--Itemparam1 源玩家降级前的等级
--ItemParam2 源玩家降级前的经验
--ItemParam3 源玩家降级前的剩于经验高Word
--ItemParam4 源玩家降级前的剩于经验低Word

function client_main(nEndLevel, nRestExp)
	if (nEndLevel < 80 or nEndLevel > 200) then
		return 
	end
	if (nRestExp < 0) then
		nRestExp = 0
	end
	
	local str = ""
	local testlevel = 10;
	local testexp = 0;
	if (GetLevel() <= 10) then
		testlevel = GetLevel();
		testexp = GetExp();
		level, restexp = exp_clt_levelup(nEndLevel, GetLevel(), GetExp(), nRestExp)
		local fullexp = tonumber(GetTabFileData(FILE_LEVEL, level+1, 2)) --本等级升级需要的经验最大值
		local nPerc = floor((restexp/fullexp)*100)
		str = "\n<color=yellow>Sau khi sử dụng có thể thăng"..level.."cấp và dư "..nPerc.."%điểm kinh nghiệm<color>";
	else
		level, restexp = exp_clt_levelup(nEndLevel, 10, 0, nRestExp)
		local fullexp = tonumber(GetTabFileData(FILE_LEVEL, level+1, 2)) --本等级升级需要的经验最大值
		local nPerc = floor((restexp/fullexp)*100)
		str = "\n<color=yellow> Nhân vật cấp 10 có thể thăng đến"..level.."cấp và dư "..nPerc.."%điểm kinh nghiệm<color> ";
	end
	return str
end

function gw_item(level,restexp)
	
	nIt = AddItem(6,1,12,1,0,0,0)
	SetItemMagicLevel(nIt, 1, level)
	SetItemMagicLevel(nIt, 2, restexp)

	m1 = GetByte(restexp, 3)
	m2 = GetByte(restexp, 4)
	m = m1
	m = SetByte(m1, 2, m2)
	
	n1 = SetByte(restexp, 3,0)
	n =  SetByte(n1, 4, 0)

	SetItemMagicLevel(nIt, 3, m)
	SetItemMagicLevel(nIt, 4, n)
	print(m,n)
	SyncItem(nIt)
end

function server_main(level,exp)
	exp_svr_levelup(level,exp)
end

function exp_getRate(endlevel)
	local nRate = 0
	for j = 1, getn(tabLevelRate) do 
		if (endlevel >= tabLevelRate[j][1] and endlevel <= tabLevelRate[j][2] ) then
			nRate = tabLevelRate[j][3]
			return nRate
		end
	end
	return nRate
end

function exp_clt_levelup(endlevel, nowlevel, nowrestexp, restexp)
	if (endlevel > 200) then
		return
	end
	
	local lExp = 0;
	local nRate = exp_getRate(endlevel)
	
	if (nRate == 0) then
		return
	end
	
	for i = 80, endlevel - 1  do 
		lExp = floor(tonumber(GetTabFileData(FILE_LEVEL, i + 1, 2))* nRate / 100)
		nowlevel, nowrestexp = exp_addexp(nowrestexp, lExp, nowlevel)	
	end
	
	nowlevel, nowrestexp = exp_addexp(nowrestexp, restexp * nRate / 100, nowlevel)		
	return nowlevel, nowrestexp
end

function exp_svr_levelup(endlevel, restexp)
	if (endlevel > 200) then
		return
	end

	local lExp = 0;
	
	local nRate = exp_getRate(endlevel)
	if (nRate == 0) then
		return
	end
	
	exp_svr_addexp(restexp * nRate / 100)
	for i = 80, endlevel - 1  do 
		lExp = floor(tonumber(GetTabFileData(FILE_LEVEL, i + 1, 2))* nRate / 100)
		nowlevel, nowrestexp = exp_svr_addexp(lExp)	
	end
	
	return nowlevel, nowrestexp
end

function exp_addexp(curexp, n_exp, curlel)--当前准备升级的玩家的经验、需要增加的经验、当前的等级;返回值为升到的等级、不够升下一级所剩的经验
	print("addexp "..curexp..":"..n_exp)
	
	while( n_exp > 0 ) do
		local fullexp = tonumber(GetTabFileData(FILE_LEVEL, curlel+1, 2)) --本等级升级需要的经验最大值
		
		local needexp = fullexp - curexp --实际需要的经验值
		print(curexp .."/"..fullexp..":+"..n_exp)
		
		if (needexp <= n_exp) then --如果足够升本级
			curlel= curlel + 1           --升级
			n_exp = n_exp - needexp	    --计算还剩多少经验
			curexp = 0
			print("levelup:"..curlel)
		else
		   	return curlel , curexp + n_exp
		end
	end

	return curlel , curexp + n_exp 
	
end

function exp_svr_addexp(n_exp)
	local mapfile = "\\settings\\npc\\player\\level_exp.txt"
	
	if (TabFile_Load(mapfile, mapfile) == 0) then 
		return
	end
	while( n_exp > 0 ) do
		local curexp = GetExp()
		local curlel = GetLevel()
		local fullexp = tonumber(TabFile_GetCell(mapfile, curlel + 1, 2))
		local needexp = fullexp - curexp
		AddOwnExp( n_exp )
		n_exp = n_exp - needexp
		print("level"..GetLevel()..",restexp"..n_exp)
	end
end



---------------------------------------------------------------------------------------
function GetTabFileHeight(mapfile)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFileError!"..mapfile);
		return 0
	end
	return TabFile_GetRowCount(mapfile)
end;

function GetTabFileData(mapfile, row, col)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFile Error!"..mapfile)
		return 0
	else
		return tonumber(TabFile_GetCell(mapfile, row, col))
	end
end


