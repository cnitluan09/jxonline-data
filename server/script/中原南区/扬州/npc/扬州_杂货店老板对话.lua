--中原南区 扬州府 杂货店老板对话
Include("\\script\\global\\global_zahuodian.lua");

function main(sel)
	local Buttons = store_sel_extend();
	Say("Đường thủy Dương Châu của chúng ta thông ra bốn ngã, là nơi có đủ hàng hóa từ Nam tới Bắc, vì thế vật phẩm chúng tôi có đủ Đông Tây Nam Bắc, thứ gì cũng có, mua một ít gì đi?", getn(Buttons), Buttons);

end;


function yes()
Sale(5);  			--弹出交易框
end;

function BuyChristmasCard()
	Sale(97);
end


function no()
end;





