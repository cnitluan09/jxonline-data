--zero 20070713 铜牌召唤
--任务变量 前16bit做木牌 前8bit做日期，记录日，后8bit记录次数
--           后16bit做铜牌 前8bit做日，后8bit次数
--           
--           使用GetByte(TaskValue,1)取木牌的日期
--               GetByte(TaskValue,2)取木牌使用次数
--               GetByte(TaskValue,3)取铜牌日期
--               GetByte(TaskValue,4)取铜牌使用次数
--设置任务变量方法
--               SetByte(TaskValue,i,n) 其中i表示第几字节，n表示日期或次数 10进制
Include( "\\script\\event\\mengjiang2007\\callboss.lua" )
Include("\\script\\lib\\pay.lua");
tongpai_Task=1826;
function main( nItemIdx )
	local TaskValue=GetTask(tongpai_Task);
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	if(nDate>20070820) then
		Say("Lệnh bài đã quá hạn sử dụng, bị mất hiệu lực!",0)
		return 0;
	end
	if( IsCharged() == 0) then
		Say("Thật đáng tiếc, chỉ có người chơi đã nạp thẻ mới có thể sử dụng.",0);
		return 1; 
	end
	if( GetLevel() <90 ) then
		Say("Thật đáng tiếc, chỉ có người chơi cấp 90 trở lên mới có thể sử dụng.",0);
		return 1;
	end
	nDate = tonumber(GetLocalDate("%d"));
	if(nDate ~= GetByte(TaskValue,3) ) then --不是今天次数恢复
		TaskValue=SetByte(TaskValue,3,nDate); --设置铜牌日期 第3字节
		TaskValue=SetByte(TaskValue,4,10);    --恢复铜牌次数10 第4字节
		SetTask(tongpai_Task,TaskValue); -- 设置任务任务变量
	end
	local temp_count=GetByte(TaskValue,4);--获得使用次数
	if(temp_count > 0 ) then --次数大于0次
		if( CallBoss(2) == 0) then
			TaskValue=SetByte(TaskValue,4,temp_count-1); --使用次数-1
			SetTask(tongpai_Task,TaskValue); -- 设置任务任务变量
			return 0;
		else
			return 1;
		end	
	else
		Say("Hôm nay đã sử dụng 10 Đồng Bài rồi! Hãy đợi ngày mai mới có thể tiếp tục sử dụng!",0);
		return 1;
	end
	
end

function GetDesc(nItem)
end