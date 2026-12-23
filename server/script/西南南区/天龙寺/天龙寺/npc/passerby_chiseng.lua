-- 天龙寺痴僧对话脚本

Include("\\script\\task\\newtask\\branch\\zhengpai\\branch_zhengpaitasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")

function main()
	Uworld1050 = nt_getTask(1050)
	if ( Uworld1050 ~= 0 ) then
		branch_chiseng()
	else
		Talk(1,"","Mấy năm gần đây đệ tử các nơi khác đến ngày một ít, phương trượng thì không lo lắng việc trong tự, chỉ lo tịnh tu. Đệ tử ai cũng hoang mang, hiện đã xuống núi chiêu mộ các đệ tử mới. Thí chủ một thời gian sau hãy tới đi!");
	end
end
