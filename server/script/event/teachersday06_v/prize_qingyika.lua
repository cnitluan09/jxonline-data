--情谊卡奖励
Include([[\script\event\teachersday06_v\head.lua]]);

--发奖入口
function vt06_prizeenter()
	if (vt06_isactive() == 0) then
		return 0;
	end;
	
	Describe("Trong dịp lễ Ân Sư này, các hiệp khách <color=yellow>dưới cấp 80<color> hoàn thành nhiệm vụ Hoàng Kim, Boss sát thủ và giết Boss xanh, có cơ hội nhận đuợc 4 chữ “Nhất”,”Tự”,”Vi”,Sư”. Dâng tặng 4 chữ cho sư phụ, đệ tử sẽ nhận được “Thẻ Cao Đồ”, sư phụ sẽ nhận được “Thẻ Ân Sư”. Ta có thể đổi 2 thẻ này thành quả thưởng. Ngươi muốn đổi thẻ nào?", 3, "Ta muốn đổi “Thẻ Ân Sư”/#vt06_sendgift(1)", 
		"Ta muốn đổi “Thẻ Cao Đồ”/#vt06_sendgift(2)", "Rời khỏi/no");
end;

tab_Goods = {{"Thẻ Ân Sư", 1293}, {"Thẻ Cao Đồ", 1295}};
tab_Idx = {1, 2, 3, 4, 5, 6}

function vt06_sendgift(nIdx)
	Say("Thu thập được nhiều thẻ, phần thưởng điểm kinh nghiệm càng nhiều! <color=yellow>1<color>"..tab_Goods[nIdx][1].." được <color=yellow>40 vạn điểm<color>, <color=yellow>2<color>"..tab_Goods[nIdx][1].." được <color=yellow>100 vạn điểm<color>, <color=yellow>5<color>"..tab_Goods[nIdx][1].." được <color=yellow>300 vạn điểm<color>.", 4,
	"Ta muốn đổi 1 "..tab_Goods[nIdx][1].." lấy 40 vạn điểm/#vt06_giveprize("..nIdx..", 1, 400000)",
	"Ta muốn đổi 2 "..tab_Goods[nIdx][1].." lấy 100 vạn điểm/#vt06_giveprize("..nIdx..", 2, 1000000)",
	"Ta muốn đổi 5 "..tab_Goods[nIdx][1].." lấy 300 vạn điểm/#vt06_giveprize("..nIdx..", 5, 3000000)",
	"Rời khỏi/no");
end;

function vt06_giveprize(nIdx, nCount, nExp)
	local nOwnedExp = GetTask(TK_EXPLIMIT);
	
	if (nOwnedExp >= VT06_EXPLIMIT) then
		Say("Bạn đã nhận được <color=yellow>"..VT06_EXPLIMIT.."<color> điểm kinh nghiệm, không thể nhận thêm!", 0);
		return
	end;
	
	if (CalcEquiproomItemCount(6,1,tab_Goods[nIdx][2],-1) < nCount) then
		Say("Ngươi hình như không đủ <color=yellow>"..nCount.."<color>"..tab_Goods[nIdx][1].."! Tiếp tục nỗ lực nhé!", 0);
		return
	end;
	
	--删物品
	if (ConsumeEquiproomItem(nCount,6,1,tab_Goods[nIdx][2],-1) == 0) then
		return
	end;

	--加经验
	nOwnedExp = nOwnedExp + nExp;
	SetTask(TK_EXPLIMIT, nOwnedExp);
	AddOwnExp(nExp);
	Say("Bạn nhận được<color=yellow>"..nExp.."<color> điểm kinh nghiệm.", 0);
end;