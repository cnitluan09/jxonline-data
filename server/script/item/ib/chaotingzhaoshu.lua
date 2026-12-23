function main(nItemIdx) 
if (GetPK() == 0) then 
Say("Ngươi không có tội trạng gì sao cần phải Thư Đặc Xá.", 0); 
Msg2Player("Hiện thời PK bạn là 0 nên không thể sử dụng Thư Đặc Xá."); 
return 1; 
end; 
SetPK(0); 
Say("Ngươi đã sử dụng<color=yellow> Thư Đặc Xá Triều Đình<color>, Giá trị pk đã trở về 0.", 0); 
Msg2Player("Ngươi đã sử dụng<color=yellow> Thư Đặc Xá Triều Đình<color>, Giá trị pk đã trở về 0. "); 
if (GetWorldPos() == 208) then 
SetTask(96,100) 
end; 
end; 