Include("\\script\\missions\\arena\\player.lua")
Include("\\script\\global\\titlefuncs.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\maps\\checkmap.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\functionlib.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\dicegame.lua")

IncludeLib("TITLE")


function open_credits_shop()
	local szTitle = "<color=red>Muốn thử vận may không nào?<color>."
	local tbOpt = {
		{"Cược 1 vạn lượng", motvluong},	
		{"Cược 5 vạn lượng", namvluong},
		{"Cược 10 vạn lượng", muoivluong},
		{"Cược 20 vạn lượng", haimuoivluong},
		{"Cược 50 vạn lượng", nammuoivluong},
		{"Cược 100 vạn lượng", mottramvluong},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)	
end

function motvluong()	
	if (GetCash() < 10000) then
		Talk(1,"","Bạn không đủ tiền")
	return end
	OpenDice(10000)
end

function namvluong()	
if (GetCash() < 50000) then
		Talk(1,"","Bạn không đủ tiền")
	return end
	OpenDice(50000)
end

function muoivluong()
if (GetCash() < 100000) then
		Talk(1,"","Bạn không đủ tiền")
	return end	
	OpenDice(100000)
end

function haimuoivluong()	
if (GetCash() < 200000) then
		Talk(1,"","Bạn không đủ tiền")
	return end
	OpenDice(200000)
end

function nammuoivluong()
if (GetCash() < 500000) then
		Talk(1,"","Bạn không đủ tiền")
	return end	
	OpenDice(500000)
end

function mottramvluong()
if (GetCash() < 1000000) then
		Talk(1,"","Bạn không đủ tiền")
	return end		
	OpenDice(1000000)
end
