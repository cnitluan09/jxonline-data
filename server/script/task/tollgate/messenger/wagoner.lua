-------------------------------------------------------------------------
-- FileName		:	posthouse.lua
-- Author		:	xiaoyang
-- CreateTime	:	2005-04-05 16:28:14
-- Desc			:	送信任务车夫脚本
-------------------------------------------------------------------------
Include("\\script\\task\\tollgate\\messenger\\posthouse.lua") --包含玩家任务数据表格的赖
Include("\\script\\task\\newtask\\newtask_head.lua") --调用 nt_getTask 同步变量到客户端的赖
Include("\\script\\task\\tollgate\\messenger\\playerdead_tollgate.lua") --包含玩家死亡脚本
Include("\\script\\task\\tollgate\\messenger\\messenger_timeer.lua")    --调用计时器

function messenger_wagoner()
	Uworld1201 = nt_getTask(1201)
	Uworld1202 = nt_getTask(1202)
	Uworld1203 = nt_getTask(1203)
	Uworld1204 = nt_getTask(1204)	
	if ( messenger_gettime() == 10 ) then
		Msg2Player("Xin lỗi, nhiệm vụ tín sứ của ngài đã quá hạn.")
		return
	end

	if ( Uworld1201 ~= 0 ) then
		if ( Uworld1201 == 10 ) then
			Say("Tiến vào bản đồ sao ?",2,"Muốn/messenger_flywagoner","Không/no")
		elseif ( Uworld1201 == 30 ) then
			for i=1,getn(citygo) do 
				if ( Uworld1204 == citygo[i][2]) then
					Msg2Player("Thật xin lỗi, ngươi còn có nhiệm vụ tín sứ chưa hoàn thành, xin mời đi đến "..citygo[i][4].." Dịch Trạm để thoát nhiệm vụ")
				end
			end
		end
	elseif ( Uworld1202 ~= 0 ) then
		if ( Uworld1202 == 10 ) then
			Say("Bạn muốn vào khu vực",2,"Muốn/messenger_templewagoner","Không/no")
		elseif ( Uworld1202 == 30 ) then
			for i=1,getn(citygo) do   --表格应该有所不同？？
				if ( Uworld1204 == citygo[i][2]) then   --Ê¿Ê¿
					Msg2Player("Thật xin lỗi, ngươi còn có nhiệm vụ tín sứ chưa hoàn thành, xin mời đi đến "..citygo[i][4].." Dịch Trạm để thoát nhiệm vụ")
				end
			end
		end
	elseif ( Uworld1203 ~= 0 ) then
		if ( Uworld1203 == 10 or Uworld1203 == 20 or Uworld1203 == 21 ) then
			Say("Tiến vào bản đồ sao ?",2,"Muốn/messenger_storewagoner","Không/no")
		elseif ( Uworld1203 == 30 ) then
			for i=1,getn(citygo) do   --表格应该有所不同？？
				if ( Uworld1204 == citygo[i][2]) then   --Ê¿Ê¿
					Msg2Player("Thật xin lỗi, ngươi tín cho nhiệm vụ đã hoàn thành, nhưng là còn chưa giao về, xin ngươi giao về nhiệm vụ"..citygo[i][4].."ở dịch trạm thoát nhiệm vụ") --Ê¿Ê¿
				end
			end
		end
	else
		Msg2Player("Thật xin lỗi, ngươi như cũ còn chưa đạt được đưa tín sứ nhiệm vụ , xin mời tìm dịch quan tiếp nhận vụ.")
	end
end
function messenger_flywagoner()
	SetRevPos(80,40)
	if ( GetLevel() >=60 ) and ( GetLevel() <= 89 ) then
		NewWorld(387,1582,3137)
	elseif ( GetLevel() >=90 ) and ( GetLevel() <= 119 ) then
		NewWorld(388,1582,3137)
	elseif ( GetLevel() >= 120 ) then
		NewWorld(389,1582,3137)
	end
end
function messenger_templewagoner()
	SetRevPos(176,70)
	if ( GetLevel() >=60 ) and ( GetLevel() <= 89 ) then
		NewWorld(390,1312,3198)
	elseif ( GetLevel() >=90 ) and ( GetLevel() <= 119 ) then
		NewWorld(391,1312,3198)
	elseif ( GetLevel() >= 120 ) then
		NewWorld(392,1312,3198)
	end
end

function messenger_storewagoner()
	--SetRevPos(11,10)
	
	--NewWorld(395,1417,3207)
	
	if ( GetLevel() >=60 ) and ( GetLevel() <= 89 ) then
		NewWorld(393,1417,3207)
	elseif ( GetLevel() >=90 ) and ( GetLevel() <= 119 ) then
		NewWorld(394,1417,3207)
	elseif ( GetLevel() >= 120 ) then
		NewWorld(395,1417,3207)
	end

end
