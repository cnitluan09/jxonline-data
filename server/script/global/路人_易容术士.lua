-- 用铜钱出售易容物品的NPC
-- Fanghao Wu
-- 2004.11.1

function main()

	Say("Khách quan muốn bảo vật gì có thể trực tiếp đến <color=yellow>Kỳ Trân Các<color> chọn mua là được, lão phu cuối cùng cũng được nghỉ ngơi rồi! Sao? Không biết đường đến <color=yellow>Kỳ Trân Các<color> ư?   Nhấn trực tiếp <color=green>vào hình tròn ở dưới bên tay phải<color> là được rồi.", 0);
	return
	
	-- Say ( "易容术士：想学易容术？其实很简单，在我这买一个特制的易容面具我就可以教你。不同的面具可以易容成不同的样子，大侠要不要看一看？", 3, "购买/OnBuy", "暂时不买了/OnCancel", "关于易容面具/OnAbout" );
end

function OnBuy()
	Sale( 95, 3 );
end

function OnCancel()
end

function OnAbout()
	Say( "Đem trang bị Mặt nạ bất kì đặt vào nơi trang bị<color=yellow> Mặt nạ <color>, nhân vật  khi mang vào lập tức biến thành NPC, tên nhân vật và tất cả thuộc tính đều<color=yellow> không thay đổi <color>, cũng<color=yellow> không ảnh hưởng <color>đến các dụng cụ trang bị và công năng của nhân vật thường dùng. Lúc ta cởi bỏ Mặt nạ trong ô trang bị ra, nhân vật sẽ trở lại ban đầu, số lần sử dụng Mặt nạ<color=yellow> giảm đi một lần<color>.", 0 );
end