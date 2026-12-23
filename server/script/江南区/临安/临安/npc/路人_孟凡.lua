-------------------------------------------------------------------------
-- FileName		:	路人_孟凡.lua
-- Author		:	xiaoyang
-- CreateTime	:	2004-12-27 23:03:31
-- Desc			:	
-------------------------------------------------------------------------
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\master\\zhengpai\\zhengpaitasknpc.lua")

function main()
	Uworld1001 = nt_getTask(1001)
	if ( Uworld1001 ~= 0 ) then
		mengfan()
	end
end
