-- 炎帝图腾碎片
-- by 小浪多多
-- 2008.02.25
-- 我..
-- 正在尝试着..
-- 寻找着属于我的天地..

Include("\\script\\lib\\composeclass.lua");

function YDBZ_tradeYandiTuTeng()
	local nCount = CalcEquiproomItemCount(6,1,1685,-1);
	local tbarytalk = {
		format("<npc>Gom đủ 9 mảnh rồi đưa ta, ta sẽ giúp ngươi ghép thành 1 đồ đằng toái phiến. Ngươi muốn ghép bây giờ?\nHành trang có <color=yellow>%s<color> đồ đằng toái phiến",nCount),
		"Ta muốn đổi Viêm Đế đồ đằng/YDBZ_SureDoTrade",
		"Ta chỉ ghé ngang/NoChoice",
	}
	CreateTaskSay(tbarytalk);
end

function YDBZ_SureDoTrade()
	local tbarytalk = {
		format("<npc>Gom đủ 9 mảnh rồi đưa cho ta, ta sẽ giúp ngươi ghép thành 1 Viêm Đế đồ đằng. Ngươi xác nhận muốn ghép?",nCount),
		"Đúng rồi, đa tạ cô nương/YDBZ_DoTrade",
		"Ta chỉ ghé ngang/NoChoice",
	}
	CreateTaskSay(tbarytalk);	
end
function YDBZ_DoTrade()
	local nCount = CalcEquiproomItemCount(6,1,1685,-1);
	if nCount < 9 then
		Say("Trên hành trang không đủ 9 đồ đằng toái phiến!!!",0);
		return 0;
	end
	ConsumeEquiproomItem(9,6,1,1685,-1);
	AddItem(6,1,1606,1,0,0);
	Msg2Player("Chúc mừng đại hiệp nhận được 1<color=yellow> Viêm Đế đồ đằng<color>");
end

function YDBZ_tradeYandiLingQi()
	
	local tbarytalk = {
		"<dec>Xin hãy chọn cách đổi:",
		"2 Viêm Đế đồ đằng/#YDBZ_SureDoTradeLingQi(1)",
		"2 Viêm Đế đồ đằng + 1 xu/#YDBZ_SureDoTradeLingQi(2)",
		"Ta chỉ ghé ngang/NoChoice",
	}
	CreateTaskSay(tbarytalk);
end

function YDBZ_SureDoTradeLingQi(n_sel)
	local tbFormula = {
			[1] = {
						tbMaterial = {{tbProp = {6,1,1606, -1}, szName = "Viêm Đế Đồ Đằng", nCount = 2}},
						tbProduct = {tbProp = {6,1,2532,1,0,0}, szName = "Viêm Đế Lệnh Kỳ"},
			},
			[2] = {
						tbMaterial = {
							{tbProp = {6,1,1606, -1}, szName = "Viêm Đế Đồ Đằng", nCount = 2},
						},
						tbProduct = {tbProp = {6,1,2532,1,0,0}, szName = "Viêm Đế Lệnh Kỳ"},
			},
	};
	
	--如果输入为空，使用默认值
	local szLogTitle	= "yandi_tradeLingQi";
	
	local tbMaterial	= tbFormula[n_sel].tbMaterial
	local tbProduct		= tbFormula[n_sel].tbProduct
	
	local nComposeCount = 1
	
	local nFreeItemCellLimit = 1
	
	if CalcFreeItemCellCount() < nFreeItemCellLimit then
		Say(format("Để bảo đảm an toàn tài sản, xin hãy đảm bảo hành trang còn thừa %d ô trống.", nFreeItemCellLimit))
		return 0
	end
	
	if tbComposeClass:CheckMaterial(tbMaterial, nComposeCount) ~=1 then
		local szMsg = tbFormula.szFailMsg or "<color=red>Đại hiệp mang nguyên liệu không đủ rồi!<color>"
		Talk(1, "", szMsg)
		return 0;
	end

	if tbComposeClass:ConsumeMaterial(tbMaterial, nComposeCount, szLogTitle) ~= 1 then
		Msg2Player("Chế tạo thất bại, mất đi một số nguyên liệu.")
		return 0;
	end
	local n_ran = random(100);
	if (n_sel == 1 and n_ran > 60) then
		Msg2Player("Chế tạo thất bại đồng thời mất nguyên liệu chế tạo.");
		return
	end
	
	if type(tbProduct) == "table" then
		tbAwardTemplet:GiveAwardByList(tbProduct, szLogTitle, nComposeCount)
	end
	
end


function YDBZ_tradeXuanYuanLing()
	local n_count = CalcItemCount(3, 6, 1, 2532, -1);
	if (n_count >= 100) then
		ConsumeItem(3, 100, 6,1,2532, -1);
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,1606,1,0,0}, szName = "Viêm Đế Đồ Đằng"}, "yandi_tradeXuanyuan");
	else
		CreateTaskSay({format("<dec>%s cần: <enter>%s", "Đổi Huyền Viên lệnh" ,format("%d %s", 100, "Viêm Đế Lệnh Kỳ")), "Ta biết rồi!/NoChoice"});
	end
end
