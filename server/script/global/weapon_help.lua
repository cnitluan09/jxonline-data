-- 职能　铁匠
-- byÊºLi_Xin(2004-07-26)


function help()
        Say("Gần đây trong giang hồ xuất hiện vài quyển đồ phổ vũ khí, theo hướng dẫn có thể nâng cao đẳng cấp vũ khí. Ta có một vài manh mối đây, ngươi có muốn biết không? ",11,"Quá trình thăng cấp đồ phổ vũ khí /onhelp","Lăng Vương Thượng Đoạn Tạo Tàn biên/onhelp","Huyền Vũ Chùy Chi Đúc Tạo thuật /onhelp","Long Ngâm Kiếm Đoạn Tạo đồ /onhelp","Gia Cát Cơ Quát Mật yếu /onhelp","Liễu Diệp Toái Phong Đao. Tụy Thú biên/onhelp","Huyền Nguyệt đao Tử Kinh bảo lục /onhelp","Thiên Cơ Côn đồ phổ /onhelp","ám Khí Tổng phổ. Quyển 1/onhelp","Uyên Ương đao. Khai Quang  biên/onhelp","Không muốn biết gì hết/no")
end;

function onhelp(nSel)
        if(nSel == 0) then
        	Talk(1,"","Để ta giải thích cho ngươi về cách sử dụng đồ phổ vũ khí. Đem vũ khí cần thăng cấp đặt vào vị trí khảm nạm, đồ phổ đặt vào hàng đẳng cấp. Nếu phù hợp điều kiện thì ta có thể giúp ngươi thăng đẳng cấp vũ khí.")
        elseif(nSel == 1) then
        	Talk(1,"","Lăng Vương Thương Đoạn Tạo Tàn Biên là đồ phổ dùng để nâng cấp các loại thương. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 2) then
        	Talk(1,"","Huyền Vũ Chùy Chi Đúc Tạo Thuật là đồ phổdùng để nâng cấp các loại Chùy. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 3) then
        	Talk(1,"","Long Ngâm Kiếm Đoạn Tạo đồ là đồ phổ dùng để nâng cấp các loại Kiếm. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 4) then
        	Talk(1,"","Gia Cát Cơ Quát Mật Yếu là đồ phổ dùng để nâng cấp các loại Nỏ. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 5) then
        	Talk(1,"","Liễu Diệp Toái Phong Đao. Tụy Thú biên là đồ phổ dùng để nâng cấp các loại phi đao. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 6) then
        	Talk(1,"","Huyền Nguyệt đao tử Kinh bảo lục là đổ phổ dùng để nâng cấp các loại đao. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 7) then
        	Talk(1,"","Thiên Cơ Côn đồ phổ là đồ phổ dùng để nâng cấp các loại côn. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 8) then
        	Talk(1,"","ám Khí Tổng phổ. Quyển 1 là đồ phổ vũ dùng để nâng cấp các loại ám khí. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        elseif(nSel == 9) then
        	Talk(1,"","Uyên Ương đao. Khai Quang biên là đồ phổ dùng để nâng cấp các loại Song đao. Nghe nói hiện đang ở trong tay của Thần Bí thương nhân ở Lâm An")
        end;
end;
   	
       