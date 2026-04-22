CREATE DATABASE lession_3;
USE lession_3;

/*
NOT IN 
Phải materialize toàn bộ subquery (tạo tập kết quả trung gian)
Không dừng sớm → phải xử lý hết
Nếu có NULL trong subquery → kết quả có thể sai hoàn toàn (trả về rỗng)
NOT EXISTS
Dừng ngay khi tìm thấy bản ghi đầu tiên
🔹 Không cần load toàn bộ tập con
🔹 Tận dụng tốt index (student_id, payment_date)
🔹 Không bị lỗi logic với NULL

*/

SELECT s.email
FROM Students AS s
WHERE NOT EXISTS (
    SELECT  1 -- xem có tồn tại ko
    FROM Payments AS p
    WHERE p.student_id = s.student_id
      AND p.payment_date >= '2024-01-01' AND p.payment_date < '2025-01-01'
);