Include("\\script\\event\\zhongqiu_jieri\\200808\\timectrl.lua")
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua")

function zhongqiu0808_zoumadeng_buy()
	local tbSay = 
	{
		"<dec><npc>Mua 1 nến đỏ cần 5000 lượng, ngươi đồng ý mua chứ?",
		"Xác nhận/zhongqiu0808_zoumadeng_buy_ok",
		"Hủy bỏ /OnExit"
	}
	CreateTaskSay(tbSay)
end

function zhongqiu0808_zoumadeng_buy_ok()
	local tbItem =	{szName="Nến đỏ", tbProp={6, 1, 1820, 1, 0, 0}}
	local nJxb = 5000
	if Pay(5000) == 1 then
		tbAwardTemplet:GiveAwardByList(tbItem,"Mua nến đỏ" )
	else
		Say("Ngân lượng trên người không đủ!", 0)
	end
end