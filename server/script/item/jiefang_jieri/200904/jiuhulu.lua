-- 酒葫芦 by bel at 20090409 10：04

Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\event\\jiefang_jieri\\200904\\taskctrl.lua");

function main()
	local ndate = tonumber(GetLocalDate("%Y%m%d"));
	if (ndate >= jf0904_jiu_expiredtime) then
		Msg2Player("Vật phẩm này đã quá hạn.");
		return 0;
	end
	
	if (GetLevel() < 50 or GetExtPoint(0) < 1) then
		Say("Đại hiệp vẫn chưa đủ cấp 50 hoặc vẫn chưa nộp thẻ, vì vậy không thể tham gia hoạt động", 0);
		return 1;
	end
	
	if CalcFreeItemCellCount() < 10 then
		Say(format("Để bảo đảm an toàn tài sản, xin mời để trống %d ô.", 10), 0);
		return 1;
	end
	
	jf0904_InitTaskctrl();
	
	if (GetTask(jf0904_TSK_jiuexp) >= GetTask(jf0904_TSK_jiuexplt)) then
		Say("Đã đạt đến kinh nghiệm cao nhất, không thể sử dụng thêm Bầu Rượu.", 0);
		return 1;
	end
	
	local nAddedExp = 15;
	if (GetTask(jf0904_TSK_jiuexp) + nAddedExp > GetTask(jf0904_TSK_jiuexplt)) then
		nAddedExp = GetTask(jf0904_TSK_jiuexplt) - GetTask(jf0904_TSK_jiuexp);
	end	
	
	AddOwnExp(nAddedExp * 100000);
	SetTask(jf0904_TSK_jiuexp, GetTask(jf0904_TSK_jiuexp) + nAddedExp);
end
