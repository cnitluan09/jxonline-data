--Started by ZhuYingTai 14/5/2015 3p xo 1 lan
Include("\\script\\lib\\timerlist.lua")
Include("\\script\\lib\\player.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\basic.lua") 
-- Include("\\script\\lib\\player.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")

tbWinCashMsg = {
"Người chơi %s đã ăn được %s vạn lượng từ Banh Xác đại nhân. Thật may mắn",
-- "Con bạc %s cầm %s vạn lượng ăn được từ bầu cua mà khóc rằng: Trời vẫn còn thương con.. Cuộc đời thật không nhẫn tâm với những người khốn khổ như ta.",
-- "Banh Xác đại nhân hăng máu hô lên: %s!, Ngươi ăn được của ta %s vạn rồi. Đừng có ăn non mà bỏ về nhé. Ha ha",
-- "Ê. %s. Ngươi làm cách nào mà thắng được %s vạn lượng từ ta hay vậy? Ngươi có dám thử với ta lần nữa không? ",
-- "%s bỗng dưng hét toáng lên: Hảo hữu về trung tâm Tương Dương ta chia tiền nè. Vừa trúng %s vạn lượng đã thiệt đó chứ.",
-- "%s mặt mày như hóa điên hóa dại, tay chân đập loạn xạ rầm rầm lên bàn. Cuối cùng ông trời đã không phụ lòng ta. Ăn được %s vạn rồi. Hô hô.",
}
tbWinCoinMsg = {
"Người chơi %s đã ăn được %s tiền đồng từ Banh Xác đại nhân. Thật may mắn",
-- "Bầu cua, cua bầu. Cuộc đời đã sang trang khác với %s sau khi hắn trúng %s tiền đồng từ Banh Xác đại nhân.",
-- "Thân bất do kỉ trời chu đất diệt. %s sau khi trúng bầu cua vội vạ chạy về thủ khố cất hết %s tiền đồng ăn được. Thật là trang hảo hán..",
-- "Người đời thường nói: đỏ bạc đen tình. Thật quả là chính xác. %s trúng luôn %s tiền đồng. Ông trời không lấy không của ai một cái gì.",
-- "Mỗi ngày %s dán mắt vào màn hình bầu cua dùng giấy mực ghi chép lại quy luật thật không uổng công. Trúng liền %s tiền đồng. Có công mài sắt có ngày nên kim.",
-- "Làm giàu không khó với bầu cua. %s đặt trúng ngay %s tiền đồng. Xa gần tận trời mà gần ngay trước mắt. Ba Lăng thẳng tiến nào.",
-- "Đến với Võ lâm bí sử trải nghiệm bầu cua. Ai ngờ %s trúng ngay %s tiền đồng. Sao hên vậy ta?",
}
FishGame = FishGame or {
tbPlayerList = {},--luu toan bo thong tin nguoi choi: {nIndex,{Chua so cac con danh:["Bau"] = nCash,["Cua"] = nCash....},nAwardCash = 0-- luu so tien thang neu nguoi choi out game hoac trong truong hop dac biet khong add duoc tien}
nResult = {},--{"Bau","Cua"}

nTotalCash = 0,-- luu toan bo so tien danh
nTotalCoin = 0,-- lua tona bo so xu danh
nStarted = 0,
nTOTAL_RATE = 0,
DOUBLE_RATE = 2,-- ti le ra 2 amt giong nhau ti le chuan
NORMAL_RATE = 1,-- ti le ra 3 mat khac nhau ti le chuan
}
tbAllResult = tbAllResult or {

}


function FishGame:Init()
if SubWorldID2Idx(78) < 0 then-- kiem tra xem co phai map tuong duong ko?
	return
end
if self.nStarted == 0 then
self.TimerID = TimerList:AddTimer(self, 18*60); --1 phut se chay 1 lan
self.nStarted = 1
self.nStatus = 0
end
local nLuckRand= random(1,100)
self.NORMAL_RATE = nLuckRand
self.DOUBLE_RATE = nLuckRand * 2
for i=1,6 do-- khoi tao bang gia tri
	for j=1,6 do
		for k=1,6 do
			if i==j or i==k or k==j then
				tinsert(tbAllResult,1,{i,j,k,self.DOUBLE_RATE})
				self.nTOTAL_RATE = self.nTOTAL_RATE + self.DOUBLE_RATE
			else
				tinsert(tbAllResult,1,{i,j,k,self.NORMAL_RATE})
				self.nTOTAL_RATE = self.nTOTAL_RATE + self.NORMAL_RATE
			end
		end
	end
end
end
function FishGame:Stop()-- dong bau cua
self.nStarted = 0
--TimerList:DelTimer(self.TimerID);
end
-- FishGame:Init()
function FishGame:GetNextResult()
print("Da chay qua")
local nRand = random(1,self.nTOTAL_RATE)
local nResult = 0
local nValue = 0
for i = 1,getn(tbAllResult) do
	nValue = nValue + tbAllResult[i][4]
	if nRand <= nValue then
		nResult = i
		break
	end
end
if nResult == 0 then
return nil
end
local tbResult = {ChangeToString(tbAllResult[nResult][1]),ChangeToString(tbAllResult[nResult][2]),ChangeToString(tbAllResult[nResult][3])}
for i=1,3 do
self.nResult[tbResult[i]] = self.nResult[tbResult[i]] or 0--
self.nResult[tbResult[i]] = self.nResult[tbResult[i]] + 1
end
--- GHI LAI LOG KET QUA BAU CUA ------------------
	WriteLog("Ket qua bau cua lan nay"..tbResult[1].."va"..tbResult[2].."va"..tbResult[3])
--- THAY DOI GIA TRI HIEN THI RA KENH CONG BO -----
	local SprThongBao = {SprMsg(tbAllResult[nResult][1]),SprMsg(tbAllResult[nResult][2]),SprMsg(tbAllResult[nResult][3])}
	for i=1,3 do
		self.nResult[SprThongBao[i]] = self.nResult[tbResult[i]] or 0--
		self.nResult[SprThongBao[i]] = self.nResult[tbResult[i]] + 1
	end
		local szMsg = format("<bclr=white>Kết Quả Lần Mở Nắp Này Là:<bclr><enter> <enter><color=violet> Ba Mặt<color> %s   --  %s  --  %s <enter> <enter><color=green>Mời rút tay ra để ta Lắc Hột !<color>",SprThongBao[1],SprThongBao[2],SprThongBao[3])
		--Msg2SubWorld(szMsg)
		Msg2Map(78, szMsg)
	return 1
end
-----  GAN GIA TRI MOI CHO NVALUE DE HIEN THI RA BEN NGOAI HE THONG -----
function SprMsg(nValue)
	if nValue == 1 then
		return "<pic=146>" -- bau
	elseif nValue == 2 then
		return "<pic=147>" -- cua
	elseif nValue == 3 then
		return "<pic=148>" -- tom
	elseif nValue == 4 then 
		return "<pic=149>"  -- ca
	elseif nValue == 5 then
		return "<pic=150>"  -- ga
	elseif nValue == 6 then
		return "<pic=151>"  -- nai
	end
end
-----  GAN GIA TRICHO NVALUE DE GHI LAI LOG THONG TIN GAME VA THUC HIEN SCRIPT TIEP THEO -----
function ChangeToString(nValue)
	if nValue == 1 then
		return "Bầu"
	elseif nValue == 2 then
		return "Cua"
	elseif nValue == 3 then
		return "Tôm"
	elseif nValue == 4 then
		return "Cá"
	elseif nValue == 5 then
		return "Gà"
	elseif nValue == 6 then
		return "Nai"
	end
end

function FishGame:CalAwardForPlayer()
print("Da chay qua 2")
local nLoseCash = 0
local nLoseCoint = 0
for szName,tbInfo in self.tbPlayerList do
	for szChoice,nPoint in self.nResult do
	local tbKind = tbInfo.tbPut[szChoice]
	if tbKind then--
		if tbKind.nCash then--
			tbInfo.nAwardCash =  tbInfo.nAwardCash + (nPoint + 1)*tbKind.nCash
			nLoseCash = nLoseCash + (nPoint + 1)*tbKind.nCash
		end
		if tbKind.nCoin then--
			tbInfo.nAwardCoin =  tbInfo.nAwardCoin + (nPoint + 1)*tbKind.nCoin
			nLoseCoint = nLoseCoint + (nPoint + 1)*tbKind.nCoin
		end
	end
	end
tbInfo.tbPut = {-- reset sau khi nhan giai

}-- xoa toan bo du lieu danh truoc day
-- end
end
WriteLog("Bau cua lan nay tong tien van dat "..self.nTotalCash.." thua "..nLoseCash)
WriteLog("Bau cua lan nay tong tien don dat "..self.nTotalCoin.." thua "..nLoseCoint)
-------------------------------------------------------------Luu Dat Cuoc Chung Bau Cua --------------------------------------------------------
		local LogOpenItemFileName = openfile("script/global/pgaming/cobac/baucua/logs/baucua_"..date("%d_%m_%Y")..".log", "a");
		write(LogOpenItemFileName, date("%H:%M:%S").."\t ----------------------So Dat Cuoc : "..self.nTotalCoin.."\t So Chi Tra "..nLoseCoint.."\tLoi Tuc\t"..self.nTotalCoin-nLoseCoint.."\n")
		closefile(LogOpenItemFileName)
------------------------------------------------------------------------------------------------------------------------------------------------
self.nTotalCash = 0--
self.nTotalCoin = 0
self.nResult = {}
end

function FishGame:AddAwardForPlayer()
print("Da chay qua 3")
for szName,tbInfo in self.tbPlayerList do
	
	if callPlayerFunction(tbInfo.nIndex,GetName) == szName and tbInfo.nAwardCash and tbInfo.nAwardCash > 0 then--  tien van
		callPlayerFunction(tbInfo.nIndex,Earn,tbInfo.nAwardCash*10000)
		callPlayerFunction(tbInfo.nIndex,Msg2Player,format("Ngươi nhận được số tiền %d vạn từ Bầu Cua đại nhân",tbInfo.nAwardCash))
		if tbInfo.nAwardCash > 100  then--<color=yellow> %d vạn <color>
				Msg2SubWorld(format("Nhân vật <color=green>%s<color> ăn được <color=yellow>%d tiền vạn <color>từ hoạt động Bầu cua. Thật may mắn",szName,tbInfo.nAwardCash))
			-- Msg2SubWorld(format(tbWinCashMsg[random(getn(tbWinCashMsg))],"<color=green>"..szName.."<color>","<color=yellow>"..tbInfo.nAwardCash.."<color>"))
			WriteLog(format("Nhan vat %s thắng so tien %d vạn",szName ,tbInfo.nAwardCash))
		end
		tbInfo.nAwardCash = 0
	end
	if callPlayerFunction(tbInfo.nIndex,GetName) == szName and tbInfo.nAwardCoin and tbInfo.nAwardCoin > 0 then-- tiền đồng
		-- print ("Da trao thuong tien dong cho"..szName)
		local nCoin = tbInfo.nAwardCoin
		if nCoin <= 100 then
			callPlayerFunction(tbInfo.nIndex,AddStackItem,nCoin,4,417,1,1,0,0)
		else-- lon hon 100
			local nRound = nCoin/100
			for i=1,nRound do
				callPlayerFunction(tbInfo.nIndex,AddStackItem,100,4,417,1,1,0,0)
			end
			if mod(nCoin,100) > 0 then
				callPlayerFunction(tbInfo.nIndex,AddStackItem,mod(nCoin,100),4,417,1,1,0,0)
			end
		end
		callPlayerFunction(tbInfo.nIndex,Msg2Player,format("Ngươi nhận được %d tiền đồng từ Bầu Cua đại nhân",nCoin))
		Msg2SubWorld(format("Con bạc <color=green>%s<color> đã nhận được <enter><color=yellow>%d Tiền Đồng<color> từ <bclr=white>Sòng Bầu Cua<bclr>",szName,nCoin))
		WriteLog(format("Nhan vat %s thắng so tien %d đồng",szName ,nCoin))
-------------------------------------------------------------Luu So Tien Dong Sau Moi Luot Danh--------------------------------------------------------
	local LogOpenItemFileName = openfile("script/global/pgaming/cobac/baucua/logs/baucua_"..date("%d_%m_%Y")..".log", "a");
	write(LogOpenItemFileName, date("%H:%M:%S").."\t Name: "..szName.."\t Chien Thang Bau Cua "..nCoin.." Tien Dong\n")
	closefile(LogOpenItemFileName)
------------------------------------------------------------------------------------------------------------------------------------------------
		tbInfo.nAwardCoin = 0
	end
end
end
function main()-- doi thoai voi npc
dofile("script/global/pgaming/cobac/baucua/baucua.lua")
local nNowTime = tonumber(date( "%H%M "))
if (nNowTime > ThoiGianBatDauBauCua and nNowTime < ThoiGianKetThucBauCua ) then  
Say("Người anh em cần gì ở ta?",3,"Bầu cua/OnChoseKind","Xem các của đặt lần này/showFishGate","Thôi ta hết tiền rồi/no")
else
Say(""..ThoiGianBatDauBauCuaText.."",0)
return
end
end
function showFishGate()
local szName = GetName()
if not FishGame.tbPlayerList[szName]  then--
Say("Ngươi chưa đặt cửa nào cả",0)
return
end
local pPlayer =FishGame.tbPlayerList[szName]
local szMsg = ""
for szChoice,tbKind in pPlayer.tbPut do
szMsg = szMsg.."Cửa: <color=green>"..szChoice.."<color> ".."Tiền đặt:"
if tbKind.nCash then
szMsg = szMsg.."<color=red>"..tbKind.nCash.."<color> vạn "
end
if tbKind.nCoin then
szMsg = szMsg.." <color=green>"..tbKind.nCoin.."<color> tiền đồng"
end
szMsg=szMsg.."\n"
end
Describe(szMsg,0)
end

function OnChoseKind()
Say("Ngươi muốn chơi khô máu?",3,"Tiền vạn/#joinFishGame(1)","Tiền đồng/#joinFishGame(2)","Thôi ta thua nhiều quá rồi/no")
	--Say("Ngươi muốn chơi khô máu?",2,"Tiền đồng/#joinFishGame(2)","Thôi ta thua nhiều quá rồi/no")
-- Say("Ngươi muốn chơi bằng gì?",2,"Tiền vạn/#joinFishGame(1)","Thôi ta thua nhiều quá rồi/no")
end

function joinFishGame(nKind)
if FishGame.nStatus ~= 1 then
Talk(1,"","<color=green> ===== Ta đang lắc hũ đừng vội! ===== <enter><color=violet>Đợi 1 Phút nữa ta lắc hũ xong rồi đặt !<color>")
return
end
FishGame:OnPlayerJoin(PlayerIndex,GetName())
if nKind == 1 then
local tbSay = {
"Bầu/#OnChoose(1,1)",
"Cua/#OnChoose(2,1)",
"Tôm/#OnChoose(3,1)",
"Cá/#OnChoose(4,1)",
"Gà/#OnChoose(5,1)",
"Nai/#OnChoose(6,1)",
"Thôi ta không chơi nữa/no"
}
Say("Ngươi chọn con nào?<enter><color=yellow>Chỉ có thể đặt cược 1 lần duy nhất, hãy suy nghĩ kỹ.<color>",getn(tbSay),tbSay)
else
local tbSay = {
"Bầu/#OnChoose(1,2)",
"Cua/#OnChoose(2,2)",
"Tôm/#OnChoose(3,2)",
"Cá/#OnChoose(4,2)",
"Gà/#OnChoose(5,2)",
"Nai/#OnChoose(6,2)",
"Thôi ta không chơi nữa/no"
}
Say("Ngươi chọn con nào?<enter><color=yellow>Chỉ có thể đặt cược 1 lần duy nhất, hãy suy nghĩ kỹ.<color>",getn(tbSay),tbSay)

end
end
function OnChoose(nChoice,nKind)
-- Say("")
if nKind == 1 then
local nMaxCount = 100
g_AskClientNumberEx(1,nMaxCount, format("Tiền (1-%d) vạn", nMaxCount), {FishGame.GetNumberFromClient,{FishGame,nChoice,nKind} })
else
local nMaxCount = 100
g_AskClientNumberEx(1,nMaxCount, format("Tiền đồng (1-%d)", nMaxCount), {FishGame.GetNumberFromClient,{FishGame,nChoice,nKind} })
end
end

function FishGame:GetNumberFromClient(nChoice,nKind,nPutCash)
self:OnPlayerPut(PlayerIndex,GetName(),nPutCash,nChoice,nKind)
end

function FishGame:OnPlayerPut(nPlayerIndex,szName,nPutCash,nChoice,nKind)
if nPutCash > 100 then
Say("Đừng có ăn gian...:D",0)
return
end
if not self.tbPlayerList[szName] or self.tbPlayerList[szName].nIndex ~= nPlayerIndex then
callPlayerFunction(nPlayerIndex,Say,"Có lỗi xay ra vui lòng liện hệ GM để biết thêm chi tiết",0)
return
end
local pPlayer = self.tbPlayerList[szName]
local szChoice =""
	if nChoice == 1 then
		szChoice = "Bầu"
		szChoiceSpr = "<pic=140>" -- bau
	elseif nChoice == 2 then
		szChoice = "Cua"
		szChoiceSpr = "<pic=141>" -- cua
	elseif nChoice == 3 then
		szChoice = "Tôm"
		szChoiceSpr = "<pic=142>" -- tom
	elseif nChoice == 4 then
		szChoice = "Cá"
		szChoiceSpr = "<pic=143>" -- ca
	elseif nChoice == 5 then
		szChoice = "Gà"
		szChoiceSpr = "<pic=144>" -- ga
	elseif nChoice == 6 then
		szChoice = "Nai"
		szChoiceSpr = "<pic=145>" -- nai
	end
-- if nKind == 1 then-- tien van ne

-- else -- tien dong

-- end
if nKind == 1 then-- tien van
if pPlayer.tbPut[szChoice] and pPlayer.tbPut[szChoice].nCash and pPlayer.tbPut[szChoice].nCash + nPutCash > 100 then
Say("Ngươi đặt quá 100 vạn một cửa rồi. Thắng ta quịt tiền luôn đó:T...",0)
return
end

if pPlayer.tbPut["Cua"] and pPlayer.tbPut["Cua"].nCash and pPlayer.tbPut["Cua"].nCash + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Bầu"] and pPlayer.tbPut["Bầu"].nCash and pPlayer.tbPut["Bầu"].nCash + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Tôm"] and pPlayer.tbPut["Tôm"].nCash and pPlayer.tbPut["Tôm"].nCash + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Gà"] and pPlayer.tbPut["Gà"].nCash and pPlayer.tbPut["Gà"].nCash + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Cá"] and pPlayer.tbPut["Cá"].nCash and pPlayer.tbPut["Cá"].nCash + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Nai"] and pPlayer.tbPut["Nai"].nCash and pPlayer.tbPut["Nai"].nCash + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

local nOwnCash = callPlayerFunction(nPlayerIndex,GetCash)
if nOwnCash < nPutCash * 10000 then
callPlayerFunction(nPlayerIndex,Say,"Không đủ tiền mà cũng dám đặt cửa. Đi chỗ khác chơi giúp kẻ kiết xác này",0)
return
end
callPlayerFunction(nPlayerIndex,Pay,nPutCash*10000)
pPlayer.tbPut[szChoice] = pPlayer.tbPut[szChoice] or {}
pPlayer.tbPut[szChoice].nCash = pPlayer.tbPut[szChoice].nCash or 0-- chua co thi khoi tao
pPlayer.tbPut[szChoice].nCash = pPlayer.tbPut[szChoice].nCash + nPutCash	
WriteLog(format("Nhan vat %s dat cua %s so tien %d vạn",szName,szChoice,nPutCash))
if nPutCash > 0 then--
--MsgTienVan = (format("Con bạc <color=green> %s <color> quyết chơi banh xác với Bầu Cua đại nhân với  <color=yellow> %d vạn <color> . Động Đình hồ Ba lăng có mấy đôi giày của mấy người thua bầu cua để lại rồi đấy.!!!",szName,nPutCash))
MsgTienVan = (format("Con bạc <color=green>%s<color> đã đặt cược:<enter> <enter>Cửa %s với <bclr=white>%d Vạn<bclr>.",szName,szChoiceSpr,nPutCash))
Msg2Map(78, MsgTienVan) 
end
self.nTotalCash = self.nTotalCash + nPutCash
else-- tien dong
if pPlayer.tbPut[szChoice] and pPlayer.tbPut[szChoice].nCoin and pPlayer.tbPut[szChoice].nCoin + nPutCash > 100 then
Say("Ngươi đặt quá 100 tiền đồng một cửa rồi. Đừng khô máu như thế chứ..",0)
return
end

if pPlayer.tbPut["Cua"] and pPlayer.tbPut["Cua"].nCoin and pPlayer.tbPut["Cua"].nCoin + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Bầu"] and pPlayer.tbPut["Bầu"].nCoin and pPlayer.tbPut["Bầu"].nCoin + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Tôm"] and pPlayer.tbPut["Tôm"].nCoin and pPlayer.tbPut["Tôm"].nCoin + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Gà"] and pPlayer.tbPut["Gà"].nCoin and pPlayer.tbPut["Gà"].nCoin + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Cá"] and pPlayer.tbPut["Cá"].nCoin and pPlayer.tbPut["Cá"].nCoin + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

if pPlayer.tbPut["Nai"] and pPlayer.tbPut["Nai"].nCoin and pPlayer.tbPut["Nai"].nCoin + nPutCash > 0 then
Say("Chỉ được đặt cược 1 lần",0)
return
end

local nOwnCoin = callPlayerFunction(nPlayerIndex,CalcEquiproomItemCount,4, 417, 1, -1)
if nOwnCoin < nPutCash then
callPlayerFunction(nPlayerIndex,Say,"Không đủ tiền đồng mà cũng dám đặt cửa. Té đi",0)
return
end
if callPlayerFunction(nPlayerIndex,ConsumeEquiproomItem,nPutCash, 4, 417, 1, -1) ~= 1 then--
callPlayerFunction(nPlayerIndex,Say,"Xin lỗi có lỗi xẩy nghiêm trọng vui lòng liên hệ GM")
return
end
pPlayer.tbPut[szChoice] = pPlayer.tbPut[szChoice] or {}
pPlayer.tbPut[szChoice].nCoin = pPlayer.tbPut[szChoice].nCoin or 0-- chua co thi khoi tao
pPlayer.tbPut[szChoice].nCoin = pPlayer.tbPut[szChoice].nCoin + nPutCash
WriteLog(format("Nhan vat %s dat cua %s so tien %d tiền đồng",szName,szChoice,nPutCash))
-------------------------------------------------------------Luu Dat Cuoc Tung Cua--------------------------------------------------------
	local LogOpenItemFileName = openfile("script/global/pgaming/cobac/baucua/logs/baucua_"..date("%d_%m_%Y")..".log", "a");
	write(LogOpenItemFileName, date("%H:%M:%S").."\t Name: "..szName.."\t Dat Cuoc "..szChoice.." Voi "..nPutCash.." Tien Dong\n")
	closefile(LogOpenItemFileName)
------------------------------------------------------------------------------------------------------------------------------------------------
if nPutCash > 0 then
MsgTienDong = (format("Con bạc <color=green>%s<color> đã đặt cược:<enter> <enter>Cửa %s với <bclr=white>%d Tiền Đồng<bclr>.",szName,szChoiceSpr,nPutCash))
Msg2Map(78, MsgTienDong) 
end
self.nTotalCoin = self.nTotalCoin + nPutCash

end
end





function FishGame:OnPlayerJoin(nPlayerIndex,szName)
if not self.tbPlayerList[szName] then
self:AddNewPlayer(nPlayerIndex,szName)
return
end
if self.tbPlayerList[szName].nAwardCash > 0 then-- tra lai tien thang truoc do
	callPlayerFunction(nPlayerIndex,Earn,self.tbPlayerList[szName].nAwardCash*10000 )
	callPlayerFunction(nPlayerIndex,Msg2Player,format("Ngươi nhận được số tiền %d vạn từ bầu cua thật may mắn",self.tbPlayerList[szName].nAwardCash))
	WriteLog(format("Nhan vat %s thắng so tien %d vạn",szName ,self.tbPlayerList[szName].nAwardCash))
	self.tbPlayerList[szName].nAwardCash = 0
end
if self.tbPlayerList[szName].nAwardCoin > 0 then-- tra lai tien thang truoc do
		local nCoin = self.tbPlayerList[szName].nAwardCoin
		if nCoin <= 100 then
			callPlayerFunction(nPlayerIndex,AddStackItem,nCoin,4,417,1,1,0,0)
		else-- lon hon 100
			local nRound = nCoin/100
			for i=1,nRound do
				callPlayerFunction(nPlayerIndex,AddStackItem,100,4,417,1,1,0,0)
			end
			if mod(nCoin,100) > 0 then
				callPlayerFunction(nPlayerIndex,AddStackItem,mod(nCoin,100),4,417,1,1,0,0)
			end
		end
		self.tbPlayerList[szName].nAwardCoin = 0
		callPlayerFunction(nPlayerIndex,Msg2Player,format("Ngươi nhận được %d tiền đồng từ bầu cua thật may mắn",nCoin))
		-- Msg2SubWorld(format("Con bạc <color=green> %s<color> ăn được từ Banh Xác phu nhân <color=yellow> %d tiền đồng <color> từ bầu cua thật may mắn.",szName,nCoin))
-------------------------------------------------------------Luu So Tien Dong Nguoi Thang Cuoc--------------------------------------------------------
		local LogOpenItemFileName = openfile("script/global/pgaming/cobac/baucua/logs/baucua_"..date("%d_%m_%Y")..".log", "a");
		write(LogOpenItemFileName, date("%H:%M:%S").."\t Name: "..szName.."\t Chien Thang Bau Cua "..nCoin.."\n")
		closefile(LogOpenItemFileName)
------------------------------------------------------------------------------------------------------------------------------------------------
		WriteLog(format("Nhan vat %s thắng so tien %d đồng",szName ,nCoin))
		-- tbInfo.nAwardCoin = 0
end
self.tbPlayerList[szName].nIndex = nPlayerIndex-- tra lai index cho dung
end


function FishGame:AddNewPlayer(nPlayerIndex,szName)
self.tbPlayerList[szName] = {
nIndex = nPlayerIndex,
tbPut ={
-- ["Bầu"] = {}
-- ["Cua"] = {}
-- ["Tôm"] = {}
-- ["Cá"] = {}
-- ["Gà"] = {}
-- ["Nai"] = {}
},
nAwardCash = 0,
nAwardCoin = 0,
}
end
function FishGame:OnTime()-- moi 1 phut se chay 1 lan 
print("BAU CUA DA CHAY")
local nMin = tonumber(GetLocalDate("%M")); -- lay so phut
local nX = mod(nMin,3)-- phut 1, 2 cho danh phut thu 3 ko cho danh
if nX == 0 then-- dang tinh ket qua khong cho danh tranh bug
FishGame.nStatus = 0
if FishGame:GetNextResult() ~= 1 then-- loi tinh toan
print("Bi dien roi")
return
end
FishGame:CalAwardForPlayer()
FishGame:AddAwardForPlayer()
else
FishGame.nStatus = 1
end
-- Say("Tính năng chỉ được khai mở các khung giờ 6h-7h, 12h-13h,17h-19h, 22h-23h59hằng ngày. Vui lòng quay lại sau",0)
local nNowTime = tonumber(date( "%H%M "))
-- if (nNowTime >=600 and nNowTime < 700 ) or (nNowTime >=1200 and nNowTime < 1300 ) or (nNowTime >=1700 and nNowTime < 1900 ) or (nNowTime >=2200) then
if (nNowTime > ThoiGianBatDauBauCua and nNowTime < ThoiGianKetThucBauCua ) then  
if nX == 1 then
Msg2Map(78, "<bclr=white> Bắt đầu đặt cược bầu cua, hãy lựa chọn cửa để xuống xác nào, thời gian đặt cược là <color=yellow>1<color> phút.<bclr>")
end
return 1
end
-- if (nNowTime >= 0 and nNowTime < 1100) or (nNowTime >= 1300 and nNowTime < 2200)  then
 self:Stop()
 return
 -- end
-- return
end
-------------------------------------- TU DONG NOI CHUYEN --------------------------------
function OnTimer(nNpcIndex,nTimeOut)
local nNowTime = tonumber(date( "%H%M "))
    if (nNowTime > ThoiGianBatDauBauCua and nNowTime < ThoiGianKetThucBauCua ) then   
		DynamicExecute("\\script\\global\\pgaming\\cobac\\baucua\\baucua.lua", "FishGame:Init")
    local tab_Chat = {
			"     <pic=115><pic=115><pic=115><bclr=blue><enter>Liều thì ăn Shit <pic=00>!!!<color><bclr>",
            "     <pic=36><bclr=blue><enter>Chúc các nhân sỹ gặp nhiều may mắn và phát tài...! <bclr>",            
    }
    local ran = random(1,getn(tab_Chat))
    NpcChat(nNpcIndex,tab_Chat[ran])
    local ranTimer = random(10,20)
    SetNpcTimer(nNpcIndex,ranTimer*18)
    SetNpcScript(nNpcIndex,"\\script\\global\\pgaming\\cobac\\baucua\\baucua.lua") 
else
    local tab_Chat2 = {
      "     <pic=35><color=green><enter>"..ThoiGianBatDauBauCuaText.."<color>",
        }
		local ran = random(1,getn(tab_Chat2))
		NpcChat(nNpcIndex,tab_Chat2[ran])
		local ranTimer = random(10,20)
		SetNpcTimer(nNpcIndex,ranTimer*18)
		DynamicExecute("\\script\\global\\pgaming\\cobac\\baucua\\baucua.lua", "FishGame:Stop")
    end
end

function Add_Npc_BauCua()
    local tb_npc_hotro = {
        {1571,3229},
    }
    local nMapIndex = SubWorldID2Idx(78)
    for i=1,getn(tb_npc_hotro) do
            local npcID    = (447)
            local npcName = "Bầu Cua Đại Nhân"
            local npcdialog = AddNpc(npcID,0,nMapIndex,(tb_npc_hotro[i][1])*32,(tb_npc_hotro[i][2])*32,0,npcName,1)
            SetNpcTimer(npcdialog,5*18)
            SetNpcScript(npcdialog,"\\script\\global\\pgaming\\cobac\\baucua\\baucua.lua")     
    end
end
