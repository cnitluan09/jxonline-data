-------------------------------------------------------------------------
-- FileName		:	enemy_cangbaoke.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-25 15:04:14
-- Desc			:	战斗_藏宝客
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\lib_setmembertask.lua")

function OnDeath()
Uworld1050 = nt_getTask(1050)
	if ( Uworld1050 == 40 ) then
		AddEventItem(504)
		Msg2Player("Bạn nhận được một quyển Kỳ phổ Thiên Tàn Địa Khuyết.")
	end
	if ( GetItemCount(504) >= 5 ) then
		Talk(1,"","Bạn lấy được 5 quyển Thiên Tàn Địa Khuyết kỳ phổ, hãy tha cho Tàng Bảo Khách.")
	end
end

