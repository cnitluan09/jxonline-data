-- ====================== 文件信息 ======================

-- 剑侠情缘网络版一镇派灵丹
-- 食用后能提升１点技能点
-- 与镇派灵药共用变量，第一个Byte记录灵丹使用次数，第二个Byte记录灵药使用次数

-- Edited by 子非魚
-- 2008/03/03 23:29

-- ======================================================
Include("\\script\\lib\\gb_modulefuncs.lua")


TSK_ZHENPAILINGDAN_USECNT	=	1882;
TSK_TOUSHI_FLAG				=	1881						-- “带艺投师”退出门派的标记
														--	 0：未申请转投门派或转投门派成功（与转职次数一起决定）；1：成功申请转投门派；
TSK_TOUSHI_COUNT			=	1883						-- “带艺投师”转职的次数

function main(nItemIdx)
--	if (gb_GetModule("SWITH_DAIYITOUSHI") ~= 1) then
--		Say("Xin lỗi, công năng này tạm thời đã bị đóng, thời gian mở lại sẽ đựoc thông báo sau ", 0);
--		return 1;
--	end
	
	local nValue	= GetTask(TSK_ZHENPAILINGDAN_USECNT);
	local nTimes = GetByte(nValue, 1);
	local str={
		"Nghiên cứu một hồi trấn phái linh đơn mà vẫn không biết cách sử dụng. (chưa chuyển môn phái không thể sử dụng)",
		"Vừa mới uống xong trấn phái linh đơn cảm thấy một luồng sinh lực chạy quanh người (Tăng 1 điểm kỹ năng)",
		"Tay cầm lấy trấn phái linh đơn mà phát hiện ra rằng nó không còn tác dụng gì nữa (đã sử dụng đến số lần giới hạn cao nhất)"
		}
	if(nTimes >= 15) then              	-- 使用次数已达到上限
		Msg2Player(str[3])
		return 1;
	elseif (GetTask(TSK_TOUSHI_FLAG) == 0 and GetTask(TSK_TOUSHI_COUNT) <= 0) then     	-- 转投门派成功才可使用
		Msg2Player(str[1])
		return 1;
	else                            	-- 奖励1点技能点
		AddMagicPoint(1);
		SetTask(TSK_ZHENPAILINGDAN_USECNT, SetByte(nValue, 1, nTimes + 1));
		Msg2Player(str[2]);
		WriteLog(format("[%s]\t%s\tName:%s\tAccount:%s\tAdd MagicPoint 1 by ZhenPaiLingDan",
						"Trấn phái linh đơn",
						GetLocalDate("%Y-%m-%d %X"),
						GetName(), GetAccount()));
		return 0;
	end
end
