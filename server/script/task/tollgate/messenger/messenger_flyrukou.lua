-------------------------------------------------------------------------
-- FileName		:	messenger_flyrukou.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-08-31 22:21:14
-- Desc			:   风之骑入口
-------------------------------------------------------------------------
Include("\\script\\task\\tollgate\\killbosshead.lua") --包含了图象调用
Include("\\script\\task\\newtask\\newtask_head.lua");
Include("\\script\\task\\tollgate\\messenger\\posthouse.lua"); 	--包含玩家任务数据表格的赖
Include("\\script\\event\\birthday_jieri\\200905\\class.lua");	-- 越南资料片生日活动
Include("\\script\\event\\birthday_jieri\\200905\\message\\message.lua");
Include("\\script\\lib\\common.lua");

function main()
	local tbDialog =
	{
		"Bắt đầu nhiệm vụ/fly_starttask", 
		"Rời đi khu vực/fly_movecity", 
		"Sau này trở lại/no",
	}
	if (tbBirthday0905:IsActDate() == 1) then
--		tinsert(tbDialog, 3, "Map Phong Kỳ trên bản đồ đích nhiệm vụ/birthday0905_fly");
	end
	 Describe(DescLink_YiGuan..": Đã mở mới tính toán xông quan thời gian, cố gắng lên nha ! Bây giờ ngươi nghĩ làm cái gì ?",getn(tbDialog), unpack(tbDialog))
end

function fly_starttask()
	if ( nt_getTask(1201) == 10 ) then
		nt_setTask(1211,GetGameTime())              --:设置任务开始时间
		nt_setTask(1201,20)
		DisabledUseTownP(1)			--禁用回城符				--1：禁用	--0：启用
		SetFightState(1);			--打开战斗状态				--1：打开	--0：关闭
		SetLogoutRV(1);				--断线和死亡不为一个重生点		--1：断线和死亡为一个重生点	--0：断线和死亡不为一个重生点
		SetPunish(0);				--关闭死亡惩罚					--1：有死亡惩罚		--0：没有死亡惩罚
		SetCreateTeam(1);			--允许组队					--1：允许组队		--0：不允许组队
		ForbidChangePK(1);   		--不能更改pk状态		--1：不能更改pk状态		--0:可以更改pk状态
		SetPKFlag(0);               --设置为练功模式            
		SetDeathScript("\\script\\task\\tollgate\\messenger\\playerdead_tollgate.lua");
		SetPos(1559,3113);
		Msg2Player("Đã mở mới tính toán thời gian làm nhiệm vụ")
	elseif ( nt_getTask(1201) == 20 ) then
		Describe(DescLink_YiGuan.."Ngươi đã hoàn thành nhiệm vụ, không cần tiếp tục nhận !",1,"Kết thúc đối thoại/no")
	elseif ( nt_getTask(1201) == 25 or nt_getTask(1201) == 30 ) then
		Describe(DescLink_YiGuan..": Ngươi đã hoàn thành nhiệm vụ, còn muốn tiếp tục làm nhiệm vụ sao? Hãy nhanh chân rời khỏi nơi này đi!",1,"Kết thúc đối thoại/no")
	elseif ( nt_getTask(1201) == 0 ) then
		Describe(DescLink_YiGuan..": Ngươi đã hoàn thành nhiệm vụ tín sứ, xin nhanh lên một chút rời đi đi!",1,"Kết thúc đối thoại/no")
	end
end

function fly_movecity()
	local name = GetName()
	if ( nt_getTask(1201) == 25 or nt_getTask(1201) == 30 ) then
		for i=1,getn(citygo) do
			if ( nt_getTask(1204) == citygo[i][2] ) then
				SetLogoutRV(0);
				NewWorld(citygo[i][7], citygo[i][8], citygo[i][9])
				Msg2Player("Phong kỵ dịch trạm cung tiễn "..name.." đại nhân đến "..citygo[i][4].." dịch trạm !")
			end
		end	
	elseif ( nt_getTask(1201) == 10 ) or ( nt_getTask(1201) == 0 ) then
		SetLogoutRV(0);
		NewWorld(37,1601,3001)
	end
end

function birthday0905_fly()
	tbBirthday0905.tbTask:reset_task();
	Say("Dịch quan : từ 19/06/2009 đến 19/07/2009 24 lúc , nếu như đại hiệp có thể xuyên qua phía dưới một cái trong đó khiêu chiến , đại hiệp đem đạt được 4 cá bảo vật trung đích một , là bá vương súng . đại hiệp muốn tham gia khiêu chiến sao ?", 8, 
         "Nhận tiêu diệt 500 kim quốc gián điệp nhiệm vụ /#birthday0905_settask_message(1)", 
         "Nhận tiêu diệt 6 cá hổ báo kỵ nhiệm vụ /#birthday0905_settask_message(2)", 
         "Tiếp nhận tiếp xúc 100 cá tọa độ nhiệm vụ./#birthday0905_settask_message(3)", 
         "Ta đã hoàn thành tiêu diệt 500 kim quốc gián điệp nhiệm vụ/#birthday0905_gettask_message(1)", 
         "Ta đã hoàn thành tiêu diệt 6 cá hổ báo kỵ nhiệm vụ/#birthday0905_gettask_message(2)", 
         "Ta đã hoàn thành tiếp xúc 100 cá tọa độ nhiệm vụ./#birthday0905_gettask_message(3)", 
         "Ta muốn buông tha cho trước mắt nhiệm vụ/birthday0905_cancel_message", 
         "Ta có việc gấp , chờ một chút trở lại./no");
end

function no()
	
end
