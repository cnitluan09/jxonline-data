--中原南区 扬州府 码头船夫对话
--suyu
--200306015

CurWharf = 6;
Include("\\script\\global\\station.lua")
Include("\\script\\missions\\autohang\\function.lua")
-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
---------------------------------------------------------------
function main(sel)
	local nNpcIndex = GetLastDiagNpc();
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))

	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<#><npc>Dương Châu chúng ta có một con suối, nhiều sông, nhiều cầu, nhiều thuyền. Những người giàu có thì sẽ đón thuyền đi du ngoạn Dương Châu, dựa vào các thuyền phu của chúng ta"
	tbDailog:AddOptEntry("Ngồi thuyền", WharfFun)
	tbDailog:AddOptEntry("Không ngồi", OnCancel)
	if GetLevel() >= 50 then
		tbDailog:AddOptEntry("Đi Đào Hoa Đảo (2) [ "..AEXP_TICKET.." lượng]", go_thd)
	end
	tbDailog:AddOptEntry("Khởi động nhiệm vụ 15x đi Nguyệt Ca Đảo", start_task_15)
	-- G_TASK:OnMessage("Nguyệt Ca Đảo", tbDailog, "DialogWithNpc")
	if check_showdialog_condition() then
		tbDailog:AddOptEntry("Đưa ta đến Nguyệt Ca Đảo", goto_yuegedao)
	end
	tbDailog:Show()
end;

function start_task_15()
	local tbFactStepList = {
		[5] = 6,
		[2] = 7,
		[4] = 7,
		[3] = 5,
		[6] = 9,
		[7] = 9,
		[0] = 6,
		[8] = 5,
		[1] = 4,
		[9] = 5,
		[10]=1,
		[11]=1,
	}
	local nFact = GetLastFactionNumber()
	if nFact == nil or nFact < 0 or nFact > 11 then
		Talk(1, "", "Cần phải gia nhập phái trước.")
		return
	elseif CalcItemCount(3, 6, 1, 2908, -1) >= 1 then
		Msg2Player("Ngươi đã có Nguyệt Ca Lệnh rồi.")
		return
	else
		SetTask(2885, tbFactStepList[nFact])
		tbAwardTemplet:GiveAwardByList({tbProp = {6,1,2908,1,0,0}, nBindState=-2}, "test", 1)
		Msg2Player("Nhận được <color=yellow>Nguyệt Ca Lệnh.") 
	end
end

function check_showdialog_condition()
	local tbFactStepList = {
		[5] = 6,
		[2] = 7,
		[4] = 7,
		[3] = 5,
		[6] = 9,
		[7] = 9,
		[0] = 6,
		[8] = 5,
		[1] = 4,
		[9] = 5,
		[10]=1,
		[11]=1,
	}
	local nFact = GetLastFactionNumber()
	if nFact == nil or nFact < 0 or nFact > 11 then
		return
	end
	local nFactStep = mod(GetTask(2885), 100)
	if nFactStep >= tbFactStepList[nFact] then
		return 1
	end
	return
end

function goto_yuegedao()
	if CalcItemCount(3, 6, 1, 2908, -1) <= 0 then
		Msg2Player("Ngươi không có <color=yellow>Nguyệt Ca Lệnh")
		return
	end
	local task15xvalue = GetTask(2885)
	if task15xvalue < 100 then
		SetTask(2885, task15xvalue + 100)
		Msg2Player("Bắt đầu nhiệm vụ đi <color=yellow>Nguyệt Ca đảo")
	end
	NewWorld(968, 1436, 3179)
end
---------------------------------------------------------------
function  OnCancel()

   Say("Không có tiền ngồi thuyền thì ngươi đi bộ vậy! ",0)

end;

---------------------------------------------------------------
function go_thd()
	nRet = aexp_gotothd(236);
	-- if (nRet == 1) then
	--	Msg2Player("船夫：最近去桃花岛的人可真多。好吧，你坐好喽！")
	if (nRet == -1) then
		Talk(1,"","Phí đi thuyền đến Đào Hoa Đảo "..AEXP_TICKET.."Lượng, ngươi có đủ không? ")
	end
end
---------------------------------------------------------------
