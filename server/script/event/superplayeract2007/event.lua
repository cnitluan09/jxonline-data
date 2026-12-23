-- 超级玩家活动（送天山雪莲）
-- By: Feimingzhi(2007-05-08)
-- Content:
--活动期间，凡在2007年06月01日服务器维护至2007年07月01日24点之间新建的角色，有资格参加《超级玩家活动》。 在活动期间内，创建的新角色并等级达到90级， 并完成116个野叟任务链（无间断地完成任务）就可以在新手村和各大城市的礼官处获得一个天山雪莲。记录LOG。
--一个角色只能领取一次。
--90级以及90级以下的玩家，使用天山雪莲，立即升到120 级。
--
-- 	礼官对话设计
--只有在2007年06月01日服务器维护至2007年07月01日24点之间才会出现“超级玩家活动”选项。

SUPERPLAYERACT_BIGENTIME = 20070601     --超级玩家活动开始日期
SUPERPLAYERACT_ENDTIME = 20070701       --超级玩家活动结束日期
SUPERPLAYERACT_LevRequest = 90          --超级玩家活动角色所需等级
SUPERPLAYERACT_TaskTime = 116             --要求野叟任务最少多少次
SUPERPLAYERACT_TaskDataKey = 1044       --存储野叟任务次数的数据key
TSK_SUPERPLAYERACT = 1816               --存储是否领取奖励。
TSXL_ITEM_ID = 1431                     --天山雪莲的物品ID
SUPERPLAYERACT_ExtPoint = 4             --要求新建帐号
Include("\\script\\task\\newtask\\tasklink\\tasklink_head.lua")    --包含野叟任务

function SuperPlayerAct2007()
    local tDiaStr = 
    {
        "Tài khoản được tạo mới trong khoảng thời gian từ <color=green>01-06-2007<color> đến <color=green>01-07-2007<color> ",
        format("sẽ có cơ hội tham gia 'Hoạt động người chơi siêu cấp'. Trong thời gian hoạt động, khi nhân vật mới (trong tài khoản mới tạo) đạt đến cấp <color=yellow>%s<color> và hoàn thành <color=yellow>",SUPERPLAYERACT_LevRequest),
        format("%s<color> nhiệm vụ Dã Tẩu (chuỗi nhiệm vụ) sẽ có thể đến Lễ Quan tại các thành thị và Tân thủ thôn để nhận 1 <yellow=color>Thiên Sơn Tuyết Liên<color>.",	SUPERPLAYERACT_TaskTime)
    }
   Say( format("%s%s%s",tDiaStr[1],tDiaStr[2],tDiaStr[3]),
   		3,
   		"Nhận Thiên Sơn Tuyết Liên/SuperPlayerAct_WinMedal",
   		"Thiên Sơn Tuyết Liên là gì?/SuperPlayerAct_ItemDes",
   		"Kết thúc đối thoại/OnCancel")
end
--
function SuperPlayerAct_WinMedal()

	local nDay = tonumber(GetLocalDate("%Y%m%d"))
    local szMsg = "";
    if nDay < SUPERPLAYERACT_BIGENTIME and nDay > SUPERPLAYERACT_ENDTIME then
        Msg2Player("Thật đáng tiếc, thời gian hoạt động đã kết thúc.")
        return 0;
    end;
     
    if GetExtPoint(SUPERPLAYERACT_ExtPoint) ~= 1 then
    	szMsg = "Thật đáng tiếc, không phải là tài khoản mới tạo, không thể tham gia hoạt động này!";
        Say(szMsg,
        	2,
        	"Trở lại/main",
        	"Kết thúc đối thoại/OnCancel")
        Msg2Player(szMsg)
        return 0
    end
    
    local nLev = GetLevel()
    if nLev < SUPERPLAYERACT_LevRequest then
    	szMsg = format("Chưa đủ cấp %s, hãy đạt đến cấp %s rồi hãy đến tìm ta.",SUPERPLAYERACT_LevRequest,SUPERPLAYERACT_LevRequest)
        Say(szMsg,
        	2,
        	"Trở lại/main",
        	"Kết thúc đối thoại/OnCancel")
        Msg2Player(szMsg)
        return 0
    end
    
    local nTaskEDTime = GetTask(SUPERPLAYERACT_TaskDataKey)
    --local nTaskEDTime = tl_counttasklinknum(1)
    
    if nTaskEDTime < SUPERPLAYERACT_TaskTime then
    	szMsg = format("Thật đáng tiếc, chưa hoàn thành một chuỗi %s nhiệm vụ Dã Tẩu, không thể nhận Thiên Sơn Tuyết Liên.",SUPERPLAYERACT_TaskTime)
        Say(szMsg,2,"Trở lại/main","Kết thúc đối thoại/OnCancel")
        Msg2Player(szMsg)
        return 0
    end
    if  GetTask( TSK_SUPERPLAYERACT ) > 0 then
        Say("Thật đáng tiếc, nhân vật này đã nhận phần thưởng rồi.",2,"Trở lại/main","Kết thúc đối thoại/OnCancel")
        return 0
    end
    local nItemIdx = AddItem( 6, 1, TSXL_ITEM_ID, 1, 0, 0 )
    if nItemIdx > 0 then
        SetTask( TSK_SUPERPLAYERACT, 1 )
        Say("Thiên Sơn Tuyết Liên đây! Hãy cất giữ cẩn thận!",0)
        Msg2Player("Bạn nhận được 1 Thiên Sơn Tuyết Liên.")
        WriteLog(format("[Hoạt động người chơi siêu cấp] \t%s\tName:%s\tAccount:%s\t nhận được một Thiên Sơn Tuyết Liên",
		GetLocalDate("%Y-%m-%d %H:%M"),GetName(), GetAccount()));
    else
        Say("Hành trang đã đầy, không thể nhận vật phẩm!",2,"Trở lại/main","Kết thúc đối thoại/OnCancel")
    end
end
--
function SuperPlayerAct_ItemDes()
    Say("Thiên Sơn Tuyết Liên: <enter>Nhân vật cấp độ từ 50 đến 90 (bao gồm cấp 50 và 90) sử dụng sẽ nhanh chóng nâng cao đẳng cấp của mình.",2,"Trở lại/SuperPlayerAct2007","Kết thúc đối thoại/OnCancel")
end
--
function OnCancel()
end