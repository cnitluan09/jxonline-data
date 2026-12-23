
-- ====================== 文件信息 ======================

-- 剑侠情缘online 转生任务 北斗长生术基础篇 道具
-- FileName: jiayi_shengong.lua
-- Edited: 子非鱼
-- 2007-03-30	20:14:00

-- ======================================================

-- [stripped post-SHXT] Include("\\script\\task\\metempsychosis\\task_func.lua")

function main()
	
	if (check_zhuansheng_level() == 1) then
		
		if (GetTask(TSK_ZHUANSHENG_FLAG) == 0) then
			Msg2Player(format("Đã học được %s, và cần phải học %s mới có thể công thành danh toại được.", "<Bắc Đẩu Trường Sinh Thuật - Cơ Sở Thiên>", "<Bắc Đẩu Trường Sinh Thuật - Tâm Pháp Thiên>"));
			Say(format("Đã học được %s,  nhưng võ công vẫn chưa được nâng cấp, xem ra trong đây vẫn có điều  bí ẩn vẫn chưa khám phá ra. Có thể đến %s<color=yellow> %s<color> tìm hiểu tin tức thử xem.", 
							"<Bắc Đẩu Trường Sinh Thuật - Cơ Sở Thiên>", "Minh Nguyệt Trấn", "Bắc Đẩu Lão Nhân"), 0);
			
			SetTask(TSK_ZHUANSHENG_FLAG,1);
			
			WriteLog(format("[Nhiệm vụ trùng sinh]\t%s\tName:%s\tAccount:%s\t Cấp bậc học:%d, Môn phái:%d",
						GetLocalDate("%Y-%m-%d %X"),GetName(), GetAccount(),
						GetLevel(), GetLastFactionNumber()));
			return 0;
		else
			Msg2Player("Đã học <Bắc Đẩu Trường Sinh Thuật - Cơ Sở Thiên> rồi, chỉ cần học thêm <Bắc Đẩu Trường Sinh Thuật - Tâm Pháp Thiên> là có thể công thành danh toại được rồi.");
			return 1;
		end
	
	end
	return 1;
end
