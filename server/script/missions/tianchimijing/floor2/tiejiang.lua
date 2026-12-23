Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\global\\global_tiejiang.lua")

function main()
	local szTitle = "<#><npc> Cần giao dịch không?"
	local tbOpt = {}
	tinsert(tbOpt, {"Giao dịch", yes}) 
	tinsert(tbOpt, {"Cửa hàng tinh luyện thạch", energy_sale}) 
	tinsert(tbOpt, {"Nhân tiện ghé qua thôi"}) 
	CreateNewSayEx(szTitle, tbOpt);
end

function yes()
	Sale(35)
end
