--武林大会药贩 对话脚本
--lixin 2005-04-11

function main()
	Say("Hoan nghênh các bạn đến xem thi đấu kiệt xuất, ta là nhà cung cấp độc quyền dược phẩm cho thi đấu kiệt xuất - Chủ dược điếm Lâm An. Mọi người ai có nhu cầu, xin cứ tự nhiên!", 2,"Mua dược phẩm/buy_medicine","Tạm thời không dùng/no");
end

function buy_medicine()
	Sale(53);
end;

function no()
end;