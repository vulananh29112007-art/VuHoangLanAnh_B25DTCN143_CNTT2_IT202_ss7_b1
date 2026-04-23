SELECT title, price
FROM Courses
-- WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

/* Nỗi đau: Ngày hôm qua code chạy bình thường. Hôm nay ông A vừa mở bán thêm 2 khóa học mới với các mức giá khác nhau. 
 Thế là toàn bộ màn hình của Kế toán bị sập kèm dòng lỗi đỏ chót: "Subquery returns more than 1 row".
 bởi vì ở where, price được cho "=" với mức giá của các khóa học do giảng viên 'Trần Văn A' (có instructor_id = 5) giảng dạy.
 course của trần văn a có thể có nhiều mức giá khác nhau vì vậy kết quả lấy ra được là nhiều giá trị
 nên phải dùng 'in' chứ không được dùng "="
 */
 
 WHERE price in (SELECT price FROM Courses WHERE instructor_id = 5);
