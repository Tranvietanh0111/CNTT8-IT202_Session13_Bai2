update appointments 
set status = 'completed' 
where appointment_id = 104;

/*
phải dùng đối tượng old
old đại diện cho trạng thái dữ liệu trước khi bị thay đổi.
 dùng new vô tình đi kiểm tra giá trị sắp sửa thay đổi, yêu cầu chuyển trạng thái sang Completed đều bị chặn đứng
*/
drop trigger if exists preventstatusrevert;
delimiter //
create trigger preventstatusrevert
before update on appointments
for each row
begin
    if old.status = 'completed' then
        signal sqlstate '45000'
        set message_text = 'lỗi: không được phép thao tác hoặc thay đổi trên lịch khám đã hoàn thành!';
    end if;
end //

delimiter ;