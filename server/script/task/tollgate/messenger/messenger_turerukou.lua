-------------------------------------------------------------------------
-- FileName		:	messenger_turerukou.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-08-31 22:21:14
-- Desc			:   千宝库入口
-------------------------------------------------------------------------

Include("\\script\\task\\tollgate\\killbosshead.lua") --包含了图象调用
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\tollgate\\messenger\\posthouse.lua") --包含玩家任务数据表格的类
Include("\\script\\event\\birthday_jieri\\200905\\message\\message.lua");

Include("\\script\\task\\tollgate\\messenger\\qianbaoku\\messenger_baoxiangtask.lua")--开宝箱工具函数

Include("\\script\\lib\\common.lua");

Include("\\script\\activitysys\\functionlib.lua")--引用lib:DoFunByPlayer

function main()
	local tbDialog =
	{
		--"接受任务/ture_gettask",
		"Bắt đầu nhiệm vụ /ture_try_starttask",
		"Tiếp tục nhiệm vụ/ture_continuetask",
	  	"Rời khỏi khu vực/ture_movecity",
	  	"Lát nữa quay lại /no",
	}
--	if (tbBirthday0905:IsActDate() == 1) then
--		tinsert(tbDialog, 3, "在千宝库地图的任务/birthday0905_ture");
--	end
	 Describe(DescLink_YiGuan..": Từ chổ của ta đây bắt đầu phân công nhiệm vụ cụ thể cho ngươi, cố lên nhé. Tổ đội do đội trưởng bắt đầu nhiệm vụ thì càng dễ hoàn thành nhiệm vụ hơn. Bây giờ ngươi muốn làm gì đây ?",getn(tbDialog), unpack(tbDialog))
end

--function ture_gettask()
--	local Uworld1204 = nt_getTask(1204)  --记录玩家的任务变量，每次任务结束时清空
--	local Uworld1028 = nt_getTask(1028)  --任务链任务变量
--
--	if ( GetLevel() < 120 ) then
--		Describe(DescLink_YiGuan.."：对不起，您当前等级没有达到最小的120级要求。请达到等级再来找我吧。",1,"结束对话/no")	
--	elseif ( Uworld1204 ~= 0 )  then
--		Describe(DescLink_YiGuan.."：对不起，您当前的信使任务未完成，不能接同样的任务，请先完成该任务，谢谢。",1,"结束对话/no")
--	elseif (  messenger_givetime() == 10 ) then  --查看今日是否还有关卡时间
--		Describe(DescLink_YiGuan.."：对不起，您今天在信使任务中的时间已耗尽，请明日再来,谢谢。",1,"结束对话/no")
--	else
--		nt_setTask( 1204,1 )
--		nt_setTask( 1203,10) --设置信使任务的步骤
--	end
--end

--function ture_starttask()
--	if ( nt_getTask(1203) == 10 ) then
--		nt_setTask(1211,GetGameTime())              --:设置任务开始时间
--		nt_setTask(1203,20)
--		DisabledUseTownP(1)			--禁用回城符				--1：禁用	--0：启用
--		SetFightState(1);			--打开战斗状态				--1：打开	--0：关闭
--		SetLogoutRV(1);				--断线和死亡不为一个重生点		--1：断线和死亡为一个重生点	--0：断线和死亡不为一个重生点
--		SetPunish(0);				--关闭死亡惩罚					--1：有死亡惩罚		--0：没有死亡惩罚
--		SetCreateTeam(1);			--允许组队					--1：允许组队		--0：不允许组队
--		ForbidChangePK(1);   		--不能更改pk状态		--1：不能更改pk状态		--0:可以更改pk状态
--		SetPKFlag(0);               --设置为练功模式            
--		SetDeathScript("\\script\\task\\tollgate\\messenger\\playerdead_tollgate.lua");
--		SetPos(1414,3191);
--		Msg2Player("任务开始计时了")
--	elseif ( nt_getTask(1203) == 20 ) then
--		Describe(DescLink_YiGuan.."：你已经开始了任务，无需再开始勒。",1,"结束对话/no")
--	elseif ( nt_getTask(1203) == 25 or nt_getTask(1203) == 30 ) then
--		Describe(DescLink_YiGuan.."：你已经完成了任务，怎么还要开始任务呢？速速离开吧。",1,"结束对话/no")
--	elseif ( nt_getTask(1203) == 0 ) then
--		Describe(DescLink_YiGuan.."：你的信使任务已经失败，请速速离开。",1,"结束对话/no")
--	end
--end

function ture_try_starttask()
	if ( nt_getTask(1203) == 10 ) then
		--自己开始任务
		local nTeamSize = GetTeamSize();
		if nTeamSize > 1 and IsCaptain() ~= 1 then
			Describe(DescLink_YiGuan..": Ngươi không phải đội trưởng, không thể bắt đầu nhiệm vụ.",1,"Kết thúc đối thoại/no")
			return
		end
		
		local nTaskCode,_ = %get_task_order()
		ture_real_starttask_one(nTaskCode);
		
    	if (nTeamSize > 1) then
    		--所有队员开始任务
    		for i=1,nTeamSize do
    			local nMemberIndex = GetTeamMember(i)
    			print(format("nMemberIndex:%d", nMemberIndex))
    			if nMemberIndex >= 0 then
    			
--    			if(CallPlayerFunction(nMemberIndex, IsCaptain)~=1)then
--    				CallPlayerFunction(nMemberIndex, ture_real_starttask_member, nTaskCode)
--    			end
        			if(lib:DoFunByPlayer(nMemberIndex, IsCaptain)~=1)then
    					lib:DoFunByPlayer(nMemberIndex, ture_real_starttask_member, nTaskCode);
    				end
    			else
    				print(format("nMemberIndex:%d error", nMemberIndex))
				end
    		end
    	end
    	
    	WriteLog(format("Account:%s[Name:%s] bắt đầu nhiệm vụ Tín Sứ, nhân số tổ đội là [%d]",
			GetAccount(),
			GetName(),
			nTeamSize
			)
		);
	elseif ( nt_getTask(1203) == 20 or nt_getTask(1203) == 21 ) then
		Describe(DescLink_YiGuan..": Ngươi đã bắt đàu nhiệm vụ, không cần phải lại bắt đầu nữa.",1,"Kết thúc đối thoại/no")
	elseif ( nt_getTask(1203) == 25 or nt_getTask(1203) == 30 ) then
		Describe(DescLink_YiGuan..": Nhiệm vụ của ngươi đã hoàn thành, sao lại phải bắt đầu nữa ? Nhanh chân rời khỏi đây đi.",1,"Kết thúc đối thoại/no")
	elseif ( nt_getTask(1203) == 0 ) then
		Describe(DescLink_YiGuan..": Ngươi đã hoàn thành nhiệm vụ Tín sứ rồi! Nhanh chân rời khỏi đây đi!",1,"Kết thúc đối thoại/no")
	end
end

function ture_real_starttask_one(nTaskCode)
	nt_setTask(1202,0)--清空当前任务进度
	ture_real_starttask(nTaskCode)
	
	local szMsg,nCount = get_task_string(nTaskCode)
	szMsg = format("Ngươi bắt đầu nhiệm vụ Thiên Bảo Khố Đưa Tin, hãy nắm bắt thời gian đi mở 5 Bảo Rương hoàn thành nhiệm vụ đi, hãy chú ý mở đúng thứ tự: <color=yellow>%s<color>", szMsg)
	Msg2Player(szMsg)
end

function ture_real_starttask_member(nTaskCode)
	local nMapId, nX, nY = GetWorldPos()
	if nMapId == 395 then
    	if ( nt_getTask(1203) == 10 ) then
    		nt_setTask(1202,0)--清空当前任务进度
    		ture_real_starttask(nTaskCode)
    		
    		local szMsg,nCount = get_task_string(nTaskCode)
    		szMsg = format("Đội trưởng của ngươi đã bắt đầu nhiệm vụ Thiên Bảo Khố Đưa Tin, hãy nắm bắt thời gian đến bản đồ <color=yellow> Thiên Bảo Khố<color> mở Bảo Rương hoàn thành nhiệm vụ đI, hãy chú ý mở rương đúng thứ tự: <color=yellow>%s<color>", szMsg)
    		Msg2Player(szMsg)
    		return
    	elseif ( nt_getTask(1203) == 20 or nt_getTask(1203) == 21 ) then
    		Msg2Player("Đội trưởng của ngươi đã bắt đầu nhiệm vụ Thiên Bảo Khố Đưa Tin, nhiệm vụ của ngươi không giống với đội ngũ, hãy tự mình hoàn thành nhé")
    	elseif ( nt_getTask(1203) == 25 or nt_getTask(1203) == 30 ) then
    		Msg2Player("Đội trưởng của ngươi đã bắt đầu nhiệm vụ Thiên Bảo Khố Đưa Tin, nhiệm vụ của ngươI đã hoàn thành, không giống với đội ngũ, hãy rời đội đi giao nhiệm vụ đi")
    	elseif ( nt_getTask(1203) == 0 ) then
    		Msg2Player("Đội trưởng của ngươi đã bắt đầu nhiệm vụ Thiên Bảo Khố Đưa Tin, ngươI vẫn chưa tiếp nhận nhiệm vụ này, hãy rời khỏi đội ngũ đi")
    	end
    else
    	Msg2Player("Đội trưởng của ngươi đã bắt đầu nhiệm vụ Thiên Bảo Khố Đưa Tin, ngươi không ở bản đồ<color=yellow>Thiên Bảo Khố<color>, xin hãy tự mình hoàn thành")
	end
	
	Msg2Team(format("<color=yellow>%s<color>Tiến độ nhiệm vụ không giống với đội ngũ", GetName()))
end

function ture_real_starttask(nTaskCode)
	nt_setTask(1211,GetGameTime())              --:设置任务开始时间
	nt_setTask(1203,20)
	nt_setTask(1201,nTaskCode)
	DisabledUseTownP(1)			--禁用回城符				--1：禁用	--0：启用
	SetFightState(1);			--打开战斗状态				--1：打开	--0：关闭
	SetLogoutRV(1);				--断线和死亡不为一个重生点		--1：断线和死亡为一个重生点	--0：断线和死亡不为一个重生点
	SetPunish(1);				--打开死亡惩罚					--1：有死亡惩罚		--0：没有死亡惩罚
	--SetCreateTeam(1);			--允许组队					--1：允许组队		--0：不允许组队
	ForbidChangePK(0);   		--允许更改pk状态		--1：不能更改pk状态		--0:可以更改pk状态
	SetPKFlag(0);               --设置为练功模式            
	SetDeathScript("\\script\\task\\tollgate\\messenger\\playerdead_tollgate.lua");
	SetPos(1414,3191);
	--Cho bất tử 3 giây, tráh bị đồ sát - Modifiec by DinhHQ - 20110502
	SetProtectTime(3*18)
	AddSkillState(963, 1, 0, 18*3) 	
end

function ture_movecity()
--Fix bug vẫn pk đc trong thành nếu dịch chuyển bằng npc Dịch Quan khi hoàn thành nhiệm vụ tín sứ - Modified by DinhHQ - 20110518
	DisabledUseTownP(0)
	SetFightState(0)	
	SetPunish(1)
	SetCreateTeam(1);
	SetPKFlag(0)
	ForbidChangePK(0);
	SetDeathScript("");
	local name = GetName()
	if ( nt_getTask(1203) == 25 or nt_getTask(1203) == 30 ) then
		for i=1,getn(citygo) do
			if ( nt_getTask(1204) == citygo[i][2] ) then
				SetLogoutRV(0);
				NewWorld(citygo[i][7], citygo[i][8], citygo[i][9])
				Msg2Player("Dịch trạm Thiên  Bảo khu"..name.."Đại nhân đến"..citygo[i][4].."Dịch trạm!")
			end
		end	
	elseif ( nt_getTask(1203) == 10 ) or ( nt_getTask(1203) == 0 ) or ( nt_getTask(1203) == 20) or ( nt_getTask(1203) == 21 ) then
		SetLogoutRV(0);
		NewWorld(11,3021,5090)
	end
end

function birthday0905_ture()
	tbBirthday0905.tbTask:reset_task();
	Say("Dịch Quan: Từ ngày 19/06/2009 đến 24h ngày 19/07/2009 , nếu đại hiệp có thể vượt qua được một trong những thử thách sau đây thì đại hiệp sẽ nhận được một trong bốn tín vật vô cùng quý giá là “Thiên Tàn Đao”. Đại hiệp có bằng lòng tham gia thử thách không?", 8, 
		"Nhận nhiệm vụ Mở 100 bảo rương./#birthday0905_settask_message(4)",
		"Nhận nhiệm vụ Tiêu diệt 1 Đạo tặc./#birthday0905_settask_message(5)",
		"Nhận nhiệm vụ Tìm 1 Thiếu nữ bị thất lạc./#birthday0905_settask_message(6)",
		"Ta đã hoàn thành nhiệm vụ Mở 100 bảo rương./#birthday0905_gettask_message(4)",
		"Ta đã hoàn thành nhiệm vụ Tiêu diệt 1 Đạo tặc./#birthday0905_gettask_message(5)",
		"Ta đã hoàn thành nhiệm vụ Tìm 1 Thiếu nữ bị thất lạc./#birthday0905_gettask_message(6)",
		"Ta muốn hủy nhiệm vụ hiện tại/birthday0905_cancel_message",
		"Ta có chuyện gấp, sẽ quay lại sau./no");
end

function no()
end

function ture_continuetask()
	if ( nt_getTask(1203) == 10 ) then
		Describe(DescLink_YiGuan..": Nhiệm vụ của ngươi vẫn chưa bắt đầu, không thể tiếp tục nhiệm vụ.",1,"Kết thúc đối thoại/no")
	elseif ( nt_getTask(1203) == 20 ) then
		Describe(DescLink_YiGuan..": Nhiệm vụ của ngươi đã bắt đầu, hãy nhanh chóng đi mở 5 Bảo Rương đi.",1,"Kết thúc đối thoại/no")
	elseif ( nt_getTask(1203) == 21 ) then
		ture_real_starttask(nt_getTask(1201))
		Msg2Player("Nhiệm vụ của ngươi có thể tiếp tục")
	elseif ( nt_getTask(1203) == 25 or nt_getTask(1203) == 30 ) then
		Describe(DescLink_YiGuan..": Nhiệm vụ của ngươi đã hoàn thành, không cần phải tiếp tục nữa.",1,"Kết thúc đối thoại/no")
	elseif ( nt_getTask(1203) == 0 ) then
		Describe(DescLink_YiGuan..": Nhiệm vụ của ngươi đã thất bại, nhanh chóng rời khỏi đây.",1,"Kết thúc đối thoại/no")
	end
end

