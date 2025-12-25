-- 1. Tạo bảng (10 điểm) Tạo 4 bảng Customer, Room, Booking, Payment với cấu trúc và kiểu dữ liệu
-- hợp lý. Đảm bảo có các khóa chính (PK) và khóa ngoại (FK) để liên kết các bảng

CREATE TABLE Customer(
    customer_id varchar(5) primary key not null ,
    customer_full_name varchar(100) not null ,
    customer_email varchar(100) not null unique ,
    customer_phone varchar(15) not null ,
    customer_address varchar(255) not null
);

CREATE TABLE Room(
    room_id varchar(5) primary key not null ,
    room_type varchar(50) not null ,
    room_price DECIMAL(10,2) not null ,
    room_status varchar(20) not null ,
    room_area int not null
);

CREATE TABLE Booking(
    booking_id serial primary key not null ,
    customer_id varchar(5) not null ,
    CONSTRAINT fk1 FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    room_id varchar(5) not null ,
    CONSTRAINT fk2 FOREIGN KEY (room_id) REFERENCES Room(room_id),
    check_in_date date not null ,
    check_out_date date not null ,
    total_amount decimal(10,2)
);

CREATE TABLE Payment(
    payment_id serial primary key not null ,
    booking_id int not null ,
    CONSTRAINT fk FOREIGN KEY(booking_id) REFERENCES Booking(booking_id),
    payment_method varchar(50) not null ,
    payment_date date not null ,
    payment_amount decimal(10,2) not null
);
-- 2.  Chèn dữ liệu (8 điểm) Thêm dữ liệu vào 4 bảng đã tạo:

INSERT INTO Customer(CUSTOMER_ID, CUSTOMER_FULL_NAME, CUSTOMER_EMAIL, CUSTOMER_PHONE, CUSTOMER_ADDRESS)
VALUES
('C001','Nguyen Anh Tu','tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam');

INSERT INTO Room(ROOM_ID, ROOM_TYPE, ROOM_PRICE, ROOM_STATUS, ROOM_AREA)
VALUES
                ('R001','Single',100.0,'Available',25),
                ('R002','Double',150.0,'Booked',40),
                ('R003','Suite',250.0,'Available',60),
                ('R004','Single',120.0,'Booked',30),
                ('R005','Double',160.0,'Available',35);

INSERT INTO Booking(CUSTOMER_ID, ROOM_ID, CHECK_IN_DATE, CHECK_OUT_DATE, TOTAL_AMOUNT)
VALUES
('C001','R001','2025-03-01','2025-03-05',400.0),
('C002','R002','2025-03-02','2025-03-06',600.0),
('C003','R003','2025-03-03','2025-03-07',1000.0),
('C004','R004','2025-03-04','2025-03-08',480.0),
('C005','R005','2025-03-05','2025-03-09',800.0);

INSERT INTO Payment(BOOKING_ID, PAYMENT_METHOD, PAYMENT_DATE, PAYMENT_AMOUNT)
VALUES
(1,'Cash','2025-03-05',400.0),
(2,'Credit Card','2025-03-06',600.0),
(3,'Bank Transfer','2025-03-07',1000.0),
(4,'Cash','2025-03-08',480.0),
(5,'Credit Card','2025-03-09',800.0);

-- 3. Cập nhật dữ liệu (6 điểm) Viết câu lệnh UPDATE để cập nhật lại total_amount trong bảng Booking theo
-- công thức: total_amount = total_amount * 0.9 cho những bản ghi có ngày check_in trước ngày 3/3/2025.
UPDATE Booking
SET total_amount = total_amount * 0.9
WHERE check_in_date < '2025-03-03';

SELECT * FROM Booking;

-- 4. Xóa dữ liệu (6 điểm) Viết câu lệnh DELETE để xóa các thanh toán trong bảng Payment nếu:
--   - Phương thức thanh toán (payment_method) là "Cash".
--   - Và tổng tiền thanh toán (payment_amount) nhỏ hơn 500.

DELETE FROM Payment
WHERE payment_method = 'Cash' AND payment_amount < 500 ;

SELECT * FROM Payment;

-- 5.(3 điểm) Lấy thông tin khách hàng gồm: mã khách hàng, họ tên, email, số điện thoại được sắp xếp
-- theo họ tên khách hàng giảm dần.

SELECT customer_id,customer_full_name,customer_email,customer_phone FROM Customer
ORDER BY customer_full_name DESC ;

-- 6. (3 điểm) Lấy thông tin các phòng khách sạn gồm: mã phòng, loại phòng, giá phòng và diện tích phòng,
-- sắp xếp theo diện tích phòng tăng dần.

SELECT room_id,room_type,room_price,room_area FROM Room
ORDER BY room_area ASC ;

-- 7. (3 điểm) Lấy thông tin khách hàng và phòng khách sạn đã đặt gồm: họ tên khách hàng, mã phòng,
-- ngày nhận phòng và ngày trả phòng.

SELECT C.customer_full_name, R.room_id, B.check_in_date, B.check_out_date FROM Customer C
JOIN Booking B on C.customer_id = B.customer_id
JOIN Room R on R.room_id = B.room_id;

-- 8. (3 điểm) Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên
-- khách hàng, phương thức thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán tăng dần.

SELECT C.customer_id, C.customer_full_name, P.payment_method, P.payment_amount FROM Customer C
JOIN Booking B on C.customer_id = B.customer_id
JOIN Payment P on B.booking_id = P.booking_id
ORDER BY P.payment_amount ASC ;

-- 9. (3 điểm) Lấy tất cả thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp
-- theo tên khách hàng (Z-A).

SELECT * FROM Customer
ORDER BY customer_full_name DESC
LIMIT 3
OFFSET 1;

-- 10. (5 điểm) Lấy danh sách khách hàng đã đặt ít nhất 2 phòng gồm : mã khách hàng, họ tên khách hàng
-- và số lượng phòng đã đặt.
INSERT INTO Booking(CUSTOMER_ID, ROOM_ID, CHECK_IN_DATE, CHECK_OUT_DATE, TOTAL_AMOUNT)
VALUES
('C002','R004','2025-03-04','2025-03-08',400.0);

SELECT C.customer_id, C.customer_full_name, count(B.room_id) AS "Số Lượng Phòng Đã Đặt" FROM Customer C
JOIN Booking B on C.customer_id = B.customer_id
GROUP BY C.customer_id, C.customer_full_name
HAVING count(B.room_id) >=2 ;

-- 11. (5 điểm) Lấy danh sách các phòng từng có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng,
-- giá phòng và số lần đã đặt.
INSERT INTO Booking(CUSTOMER_ID, ROOM_ID, CHECK_IN_DATE, CHECK_OUT_DATE, TOTAL_AMOUNT)
VALUES
    ('C004','R002','2025-03-04','2025-03-08',400.0),
    ('C005','R002','2025-03-04','2025-03-08',400.0);

SELECT R.room_id, R.room_type, R.room_price, count(B.customer_id) AS "Số Lần Đã Đặt" FROM Room R
JOIN Booking B on R.room_id = B.room_id
GROUP BY R.room_id, R.room_type, R.room_price
HAVING count(B.customer_id) >= 3;

-- 12. (5 điểm) Lấy danh sách các khách hàng có tổng số tiền đã thanh toán lớn hơn 1000, gồm mã khách hàng,
-- họ tên khách hàng, mã phòng, tổng số tiền đã thanh toán.
INSERT INTO Booking(CUSTOMER_ID, ROOM_ID, CHECK_IN_DATE, CHECK_OUT_DATE, TOTAL_AMOUNT)
VALUES
    ('C004','R002','2025-03-04','2025-03-08',601.0);

SELECT C.customer_id,C.customer_full_name, B.room_id, sum(B.total_amount) FROM Customer C
JOIN Booking B on C.customer_id = B.customer_id
GROUP BY C.customer_id, C.customer_full_name, B.room_id
HAVING sum(B.total_amount) > 1000 ;

-- 13. (6 điểm) Lấy danh sách các khách hàng gồm : mã KH, Họ tên, email, sđt có họ tên chứa chữ "Minh"
-- hoặc địa chỉ ở "Hanoi". Sắp xếp kết quả theo họ tên tăng dần.
SELECT customer_id,customer_full_name,customer_email,customer_phone FROM Customer
WHERE customer_full_name ILIKE '%Minh%' OR customer_address = 'Hanoi, Vietnam'
ORDER BY customer_full_name ASC ;

-- 14. (4 điểm)  Lấy danh sách thông tin các phòng gồm : mã phòng, loại phòng, giá , sắp xếp theo giá phòng
-- giảm dần.Chỉ lấy 5 phòng và bỏ qua 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2,
-- biết mỗi trang có 5 phòng).
SELECT room_id,room_type,room_price FROM Room
ORDER BY room_price DESC
LIMIT 5
OFFSET 5;

-- 15. (5 điểm) Hãy tạo một view để lấy thông tin các phòng và khách hàng đã đặt, với điều kiện ngày nhận
-- phòng nhỏ hơn ngày 2025-03-04. Cần hiển thị các thông tin sau: Mã phòng, Loại phòng, Mã khách hàng,
-- họ tên khách hàng
CREATE VIEW view_cau_15 AS
SELECT R.room_id,R.room_type,C.customer_id,C.customer_full_name FROM Room R
JOIN Booking B on R.room_id = B.room_id
JOIN Customer C on C.customer_id = B.customer_id
WHERE B.check_in_date < '2025-03-04';

SELECT * FROM view_cau_15;

-- 16. (5 điểm) Hãy tạo một view để lấy thông tin khách hàng và phòng đã đặt, với điều kiện diện tích
-- phòng lớn hơn 30 m². Cần hiển thị các thông tin sau: Mã khách hàng, Họ tên khách hàng, Mã phòng,
-- Diện tích phòng, Ngày nhận phòng
CREATE VIEW view_cau_16 AS
SELECT C.customer_id, C.customer_full_name, R.room_id, R.room_area, B.check_in_date FROM Customer C
JOIN Booking B on C.customer_id = B.customer_id
JOIN Room R on R.room_id = B.room_id
WHERE R.room_area > 30 ;

SELECT * FROM view_cau_16;

-- 17. (5 điểm) Hãy tạo một trigger check_insert_booking để kiểm tra dữ liệu mối khi chèn vào bảng Booking.
--Kiểm tra nếu ngày đặt phòng mà sau ngày trả phòng thì thông báo lỗi với nội dung “Ngày đặt phòng không
-- thể sau ngày trả phòng được !” và hủy thao tác chèn dữ liệu vào bảng.

CREATE OR REPLACE FUNCTION check_insert()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.check_in_date > NEW.CHECK_OUT_DATE THEN
        RAISE EXCEPTION 'Ngày đặt phòng không thể sau ngày trả phòng được !';
    end if;
    RETURN NEW;
end;
$$ LANGUAGE plpgsql;

CREATE TRIGGER check_insert_booking
BEFORE INSERT ON Booking
FOR EACH ROW
EXECUTE FUNCTION check_insert();

INSERT INTO Booking(CUSTOMER_ID, ROOM_ID, CHECK_IN_DATE, CHECK_OUT_DATE, TOTAL_AMOUNT)
VALUES
('C002','R004','2025-03-06','2025-03-04',400.0);

-- [2025-12-25 20:39:15] [P0001] ERROR: Ngày đặt phòng không thể sau ngày trả phòng được !
-- [2025-12-25 20:39:15] Where: PL/pgSQL function check_insert() line 4 at RAISE

-- 18. (5 điểm) Hãy tạo một trigger có tên là update_room_status_on_booking để tự động cập nhật trạng thái
-- phòng thành "Booked" khi một phòng được đặt (khi có bản ghi được INSERT vào bảng Booking).
CREATE OR REPLACE FUNCTION check_update()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE Room
    SET room_status = 'Booked'
    WHERE room_id = NEW.room_id;
    RETURN NEW;
end;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_room_status_on_booking
AFTER INSERT ON Booking
FOR EACH ROW
EXECUTE FUNCTION check_update();

INSERT INTO Booking(CUSTOMER_ID, ROOM_ID, CHECK_IN_DATE, CHECK_OUT_DATE, TOTAL_AMOUNT)
VALUES
    ('C005','R005','2025-03-02','2025-03-04',400.0);

SELECT * FROM Room;
-- 19. (5 điểm) Viết store procedure có tên add_customer để thêm mới một khách hàng với đầy đủ các thông
-- tin cần thiết.
CREATE OR REPLACE PROCEDURE add_customer(p_customer_id varchar(5) ,
                                         p_customer_full_name varchar(100),
                                         p_customer_email varchar(100) ,
                                         p_customer_phone varchar(15) ,
                                         p_customer_address varchar(255))
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Customer(CUSTOMER_ID, CUSTOMER_FULL_NAME, CUSTOMER_EMAIL, CUSTOMER_PHONE, CUSTOMER_ADDRESS)
    VALUES (p_customer_id,p_customer_full_name,p_customer_email,p_customer_phone,p_customer_address);
end;
$$;

call add_customer('C006','Tran Le Anh Khoa','khoa.tran@example.com','0912345678','HCM, Vietnam');
SELECT * FROM Customer;

-- 20. (5 điểm) Hãy tạo một Stored Procedure  có tên là add_payment để thực hiện việc thêm một thanh
-- toán mới cho một lần đặt phòng.
-- Procedure này nhận các tham số đầu vào:
-- - p_booking_id: Mã đặt phòng (booking_id).
-- - p_payment_method: Phương thức thanh toán (payment_method).
-- - p_payment_amount: Số tiền thanh toán (payment_amount).
-- - p_payment_date: Ngày thanh toán (payment_date).
 CREATE OR REPLACE PROCEDURE add_payment(p_booking_id int,
                                         p_payment_method varchar(50),
                                         p_payment_date date,
                                         p_payment_amount decimal(10,2))
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Payment(BOOKING_ID, PAYMENT_METHOD, PAYMENT_DATE, PAYMENT_AMOUNT) VALUES
(p_booking_id,p_payment_method,p_payment_date,p_payment_amount);
end;
$$;

call add_payment(6, 'Credit Card','2025-04-09',400.0);
SELECT * FROM Payment;