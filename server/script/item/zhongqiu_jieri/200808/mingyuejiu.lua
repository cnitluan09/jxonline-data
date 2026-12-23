--zhongchaolong
--明月酒
--角色使用明月酒后会两倍扩展通过2中月饼【 见月月饼 】和【 赏月月饼 】的经验限制 （从15亿到30亿经验。
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\event\\zhongqiu_jieri\\200808\\taskctrl.lua")
function main()
	zhongqiu0808_ResetTask()
	local nDate = tonumber(GetLocalDate("%y%m%d"))
	if nDate > zhongqiu0808_ItemEndTime then
		Say("Vật phẩm này đã quá hạn.",0)
		return 0;
	end
	if zhongqiu0808_PlayerLimit() ~= 1 then
		
		Say("Yêu cầu đăng cấp phải trên 50 và đã qua nạp thẻ.", 0)
		return 1
	end
	if GetTask(zhongqiu0808_TSK_mingyuejiu) == 1 then
		Say("Bạn đã sử dụng đạo cụ này rồi.")
		return 1
	end
	
	SetTask(zhongqiu0808_TSK_mingyuejiu, 1)
	Msg2Player("Sau khi sử dụng Minh Nguyệt tửu, mức giới hạn kinh nghiệm từ 2 loại bánh Trung thu Kiến Nguyệt và bánh Trung thu Thưởng Nguyệt sẽ tăng lên mức 3 tỷ điểm.")
end