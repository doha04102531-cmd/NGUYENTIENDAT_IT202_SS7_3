-- cơ chế short-circuit giúp lệnh dừng ngay lập tức khi tìm thấy dòng đầu tiên thỏa mãn mà không cần quét hết toàn bộ bảng
-- bạn b thắng vì not exists không phải nạp danh sách hàng triệu giá trị vào bộ nhớ để so sánh như cách dùng not in
-- với 5 triệu dòng not exists tận dụng chỉ mục để kiểm tra sự tồn tại nhanh hơn giúp hệ thống xử lý mượt mà không bị treo


select s.email
from Students s
where not exists (
    select 1 
    from Payments p 
    where p.student_id = s.id 
	and year(p.payment_date) = 2024
);