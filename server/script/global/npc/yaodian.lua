Include("\\script\\dailogsys\\dailogsay.lua")

function main()
	local szTitle = "<npc>Ngươi cần mua thuốc sao ?"
	local tbOpt = {}
	tinsert(tbOpt, {"Giao dịch", yes}) 
	tinsert(tbOpt, {"Để ta đi lấy tiền !"}) 
	CreateNewSayEx(szTitle, tbOpt);
	Sale(176)
end

function yes()
	Sale(176)
end
