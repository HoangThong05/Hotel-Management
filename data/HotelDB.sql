USE [master];
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'HotelBookingDB')
    CREATE DATABASE [HotelBookingDB];
GO

CREATE DATABASE [HotelBookingDB];
GO

USE [HotelBookingDB];
GO

/* =========================
   USERS
========================= */

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    password NVARCHAR(255) NOT NULL,
    phone NVARCHAR(20),
    cccd NVARCHAR(20),
    role NVARCHAR(20) NOT NULL,
    status BIT NOT NULL DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE()
);

/* =========================
   CUSTOMERS
========================= */

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    address NVARCHAR(255),
    note NVARCHAR(MAX),

    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
GO

/* Trigger tạo Customer khi User có role CUSTOMER */

CREATE TRIGGER trg_CreateCustomerAfterUserInsert
ON Users
AFTER INSERT
AS
BEGIN
    INSERT INTO Customers(UserID)
    SELECT UserID
    FROM inserted
    WHERE role = 'CUSTOMER';
END;
GO

/* =========================
   DESTINATIONS
========================= */

CREATE TABLE Destinations (
    DestinationID INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(150) NOT NULL,
    city NVARCHAR(100),
    country NVARCHAR(100),
    description NVARCHAR(MAX),
    image_url NVARCHAR(500)
);

/* =========================
   ENTERTAINMENT
========================= */

CREATE TABLE Entertainment (
    EntertainmentID INT IDENTITY(1,1) PRIMARY KEY,
    DestinationID INT NOT NULL,

    name NVARCHAR(200) NOT NULL,
    address NVARCHAR(255),

    description NVARCHAR(255),

    feature1 NVARCHAR(255),
    feature2 NVARCHAR(255),

    price DECIMAL(10,2) NOT NULL,

    rating FLOAT DEFAULT 0,
    reviewCount INT DEFAULT 0,
    bookedCount INT DEFAULT 0,

    image_url NVARCHAR(500),

    createdAt DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (DestinationID) REFERENCES Destinations(DestinationID)
);
CREATE TABLE TicketBookings (
    TicketBookingID INT IDENTITY(1,1) PRIMARY KEY,
    UserID          INT NOT NULL,
    EntertainmentID INT NOT NULL,
    visitDate       DATE NOT NULL,
    quantity        INT NOT NULL DEFAULT 1,
    totalPrice      DECIMAL(10,2) NOT NULL,
    paymentMethod   NVARCHAR(50) DEFAULT 'CASH',
    status          NVARCHAR(50) DEFAULT 'PENDING',
    createdAt       DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (EntertainmentID) REFERENCES Entertainment(EntertainmentID)
);
ALTER TABLE Entertainment
ADD discount_type    NVARCHAR(20) NULL,
    discount_percent INT          NULL,
	combo_description NVARCHAR(500) NULL;
GO
/* =========================
   STAFF
========================= */

CREATE TABLE Staff (
    StaffID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    position NVARCHAR(100),
    salary DECIMAL(10,2),

    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

/* =========================
   HOTELS
========================= */

CREATE TABLE Hotels (
    HotelID INT IDENTITY(1,1) PRIMARY KEY,
    DestinationID INT,
    name NVARCHAR(150) NOT NULL,
    address NVARCHAR(255) NOT NULL,
    city NVARCHAR(100) NOT NULL,
    description NVARCHAR(MAX),
    rating FLOAT,
    imageUrl NVARCHAR(255),
    stars INT DEFAULT 3,
    pricePerNight DECIMAL(18,0),
    reviewCount INT DEFAULT 0,
    amenities NVARCHAR(500) DEFAULT 'wifi',
    FOREIGN KEY (DestinationID) REFERENCES Destinations(DestinationID)
);

/* =========================
   ROOM TYPES
========================= */

CREATE TABLE Room_types (
    RoomTypeID INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL,
    description NVARCHAR(MAX)
);

/* =========================
   ROOMS
========================= */

CREATE TABLE Rooms (
    RoomID INT IDENTITY(1,1) PRIMARY KEY,
    HotelID INT NOT NULL,
    RoomTypeID INT NOT NULL,
    room_number NVARCHAR(20) NOT NULL,
	imageUrl NVARCHAR(100)NOT NULL,
    status NVARCHAR(20) NOT NULL,

    UNIQUE (HotelID, room_number),

    FOREIGN KEY (HotelID) REFERENCES Hotels(HotelID),
    FOREIGN KEY (RoomTypeID) REFERENCES Room_types(RoomTypeID)
);

/* =========================
   BOOKINGS
========================= */

CREATE TABLE Bookings (
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    RoomID INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status NVARCHAR(20) NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID),

    CHECK (check_out > check_in)
);

/* =========================
   PAYMENTS
========================= */

CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    BookingID INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method NVARCHAR(50) NOT NULL,
    payment_status NVARCHAR(20) NOT NULL,
    payment_date DATETIME,

    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);

/* =========================
   SERVICES
========================= */

CREATE TABLE Services (
    ServiceID INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description NVARCHAR(MAX)
);

/* =========================
   BOOKING SERVICES
========================= */

CREATE TABLE Booking_Services (
    BookingServiceID INT IDENTITY(1,1) PRIMARY KEY,
    BookingID INT NOT NULL,
    ServiceID INT NOT NULL,
    quantity INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID),
    FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID),

    CHECK (quantity > 0)
);

GO
CREATE TABLE dbo.SupportRequests (
    RequestID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    BookingID INT NULL,
    Category NVARCHAR(100) NOT NULL,
    Subject NVARCHAR(255) NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    Status NVARCHAR(50) DEFAULT 'PENDING',
    CreatedAt DATETIME DEFAULT GETDATE()
);
CREATE TABLE dbo.SupportReplies (
    ReplyID INT IDENTITY(1,1) PRIMARY KEY,
    RequestID INT NOT NULL,
    UserID INT NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);

/* =========================
   SEED USERS (SỬA LỖI)
========================= */
INSERT INTO Users(name,email,password,phone,cccd,role,status) VALUES
(N'Administrator','admin@gmail.com','1','0900000001','000000000001','ADMIN',1),
(N'Manager','manager@gmail.com','1','0900000002','000000000002','MANAGER',1),
(N'Staff01','staff1@gmail.com','1','0900000003','000000000003','STAFF',1),
(N'Customer01','customer1@gmail.com','1','0900000004','000000000004','CUSTOMER',1),
(N'Customer02','customer2@gmail.com','1','0900000005','000000000005','CUSTOMER',1);

/* =========================
   DESTINATIONS
========================= */

INSERT INTO Destinations(name,city,country,description,image_url) VALUES

(N'TP Hồ Chí Minh',N'Hồ Chí Minh',N'Việt Nam',N'Trung tâm kinh tế lớn nhất Việt Nam','hcm.jpg'),

(N'Nha Trang',N'Khánh Hòa',N'Việt Nam',N'Thành phố biển du lịch nổi tiếng','nhatrang.jpg'),

(N'Hạ Long',N'Quảng Ninh',N'Việt Nam',N'Di sản thiên nhiên thế giới Vịnh Hạ Long','halong.jpg'),

(N'Đà Nẵng',N'Đà Nẵng',N'Việt Nam',N'Thành phố du lịch miền Trung','danang.jpg'),

(N'Phú Quốc',N'Kiên Giang',N'Việt Nam',N'Đảo ngọc du lịch nghỉ dưỡng','phuquoc.jpg'),

(N'Đà Lạt',N'Lâm Đồng',N'Việt Nam',N'Thành phố du lịch khí hậu mát mẻ','dalat.jpg'),

(N'Phú Yên',N'Phú Yên',N'Việt Nam',N'Du lịch biển hoang sơ','phuyen.jpg'),

(N'Huế',N'Thừa Thiên Huế',N'Việt Nam',N'Cố đô di sản văn hóa','hue.jpg'),

(N'Sapa',N'Lào Cai',N'Việt Nam',N'Du lịch núi Tây Bắc','sapa.jpg'),

(N'Cần Thơ',N'Cần Thơ',N'Việt Nam',N'Du lịch miền Tây sông nước','cantho.jpg'),

(N'Ninh Bình',N'Ninh Bình',N'Việt Nam',N'Du lịch sinh thái và hang động','ninhbinh.jpg'),

(N'Quy Nhơn',N'Bình Định',N'Việt Nam',N'Thành phố biển yên bình','quynhon.jpg'),

(N'Vũng Tàu',N'Bà Rịa Vũng Tàu',N'Việt Nam',N'Du lịch biển gần TP.HCM','vungtau.jpg'),

(N'Phan Thiết',N'Bình Thuận',N'Việt Nam',N'Thành phố resort và Mũi Né','phanthiet.jpg'),

(N'Hà Giang',N'Hà Giang',N'Việt Nam',N'Du lịch cao nguyên đá','hagiang.jpg'),

(N'Mộc Châu',N'Sơn La',N'Việt Nam',N'Cao nguyên chè và hoa','mocchau.jpg'),

(N'Hà Nội',N'Hà Nội',N'Việt Nam',N'Thủ đô Việt Nam','hanoi.jpg'),

(N'Quảng Bình',N'Quảng Bình',N'Việt Nam',N'Vương quốc hang động','quangbinh.jpg'),

(N'Hội An',N'Quảng Nam',N'Việt Nam',N'Phố cổ di sản UNESCO','hoian.jpg'),

(N'Côn Đảo',N'Bà Rịa Vũng Tàu',N'Việt Nam',N'Đảo du lịch tâm linh và nghỉ dưỡng','condao.jpg'),
(N'Cao Bằng',N'Cao Bằng',N'Việt Nam',N'Du lịch thác Bản Giốc','caobang.jpg'),

(N'Thanh Hóa',N'Thanh Hóa',N'Việt Nam',N'Di sản Thành Nhà Hồ','thanhhoa.jpg'),

(N'Đồng Tháp',N'Đồng Tháp',N'Việt Nam',N'Du lịch miền Tây sinh thái','dongthap.jpg'),

(N'Ninh Thuận',N'Ninh Thuận',N'Việt Nam',N'Vùng đất nắng gió','ninhthuan.jpg'),

(N'Đắk Lắk',N'Đắk Lắk',N'Việt Nam',N'Thủ phủ cà phê Việt Nam','daklak.jpg'),

(N'An Giang',N'An Giang',N'Việt Nam',N'Du lịch tâm linh miền Tây','angiang.jpg');

/* =========================
   ENTERTAINMENT
========================= */

INSERT INTO Entertainment
(name, address, description, feature1, feature2, price, rating, reviewCount, bookedCount, DestinationID, image_url, discount_type, discount_percent, combo_description)
VALUES
 
-- 1. Nha Trang - không khuyến mãi
(N'Vé Công Viên VinWonders Nha Trang',
 N'Đảo Hòn Tre, Nha Trang, Khánh Hòa',
 N'Công viên giải trí lớn nhất Nha Trang',
 N'Xác nhận đơn hàng tức thì',
 N'Xuất trình mã QR code tại địa điểm',
 676000, 9.6, 254, 21300, 2, 'vinwondersnhatrang.jpg',
 NULL, NULL, NULL),
 
-- 2. Nha Trang - SALE -20%
(N'Trải Nghiệm Suối Nước Nóng I-Resort',
 N'Tổ 19 Xuân Ngọc, Vĩnh Ngọc, Nha Trang, Khánh Hòa',
 N'Tắm bùn khoáng nóng nổi tiếng',
 N'Không gian spa thư giãn',
 N'Phù hợp cho gia đình và nhóm bạn',
 350000, 9.2, 187, 9400, 2, 'suoinuocnongnhatrang.jpg',
 'SALE', 20, NULL),
 
-- 3. Đà Nẵng - không khuyến mãi
(N'Cáp treo Sun World Bà Nà Hills',
 N'Hòa Ninh, Hòa Vang, Đà Nẵng',
 N'Cáp treo nổi tiếng tại Đà Nẵng',
 N'Tham quan Cầu Vàng nổi tiếng',
 N'Vé điện tử check-in nhanh',
 900000, 9.7, 321, 28400, 4, 'banahill.jpg',
 NULL, NULL, NULL),
 
-- 4. Hạ Long - không khuyến mãi
(N'Vé Sun World Hạ Long Complex',
 N'Bãi Cháy, Hạ Long, Quảng Ninh',
 N'Công viên giải trí lớn tại Hạ Long',
 N'Cáp treo Nữ Hoàng ngắm vịnh',
 N'Nhiều trò chơi cảm giác mạnh',
 550000, 9.5, 412, 30500, 3, 'halong.jpg',
 NULL, NULL, NULL),
 
-- 5. Nha Trang - không khuyến mãi
(N'Vé Lặn Ngắm San Hô Nha Trang',
 N'Vịnh Nha Trang, Nha Trang, Khánh Hòa',
 N'Khám phá rạn san hô tuyệt đẹp dưới lòng biển',
 N'Hướng dẫn viên lặn chuyên nghiệp đi kèm',
 N'Cung cấp đầy đủ thiết bị lặn',
 450000, 9.4, 267, 8700, 2, 'lanbiennhatrang.jpg',
 NULL, NULL, NULL),
 
-- 6. Hạ Long - không khuyến mãi
(N'Vé Kayak Khám Phá Hang Động Hạ Long',
 N'Cảng Tuần Châu, Hạ Long, Quảng Ninh',
 N'Chèo kayak vào hang động bí ẩn giữa vịnh Hạ Long',
 N'Hướng dẫn viên an toàn đi kèm',
 N'Áo phao và thiết bị đầy đủ',
 380000, 9.0, 143, 5600, 3, 'kayakhalong.jpg',
 NULL, NULL, NULL),
 
-- 7. Đà Lạt - không khuyến mãi
(N'Vé Cáp Treo Robin Đà Lạt',
 N'Đường Triệu Việt Vương, Đà Lạt, Lâm Đồng',
 N'Ngắm toàn cảnh thành phố ngàn hoa từ trên cao',
 N'Tham quan thác Datanla hùng vĩ',
 N'Check-in vườn hoa thung lũng Tình Yêu',
 280000, 8.9, 421, 16300, 6, 'captreodalat.jpg',
 NULL, NULL, NULL),
 
-- 8. Phú Quốc - COMBO -20%
(N'Vé VinWonders Phú Quốc',
 N'Bãi Dài, Gành Dầu, Phú Quốc',
 N'Công viên giải trí đẳng cấp quốc tế tại Phú Quốc',
 N'Xác nhận đơn hàng tức thì',
 N'Xuất trình QR code tại cổng vào',
 850000, 9.5, 312, 19800, 5, 'vinwondersphuquoc.jpg',
 'COMBO', 20,
 N'Vé vào cổng + 1 suất ăn buffet hải sản tươi sống + vui chơi không giới hạn'),
 
-- 9. Đà Nẵng - SALE -10%
(N'Vé xem show rối mơ tại nhà hát đó Nha Trang',
 N'Hòa Ninh, Hòa Vang, Đà Nẵng',
 N'Trải nghiệm chương trình nghệ thuật đặc sắc',
 N'Show rối mơ là sự kết hợp giữa rối nước - rối dây - rối bóng',
 N'không gian trình diễn đồng đầu tiên tại việt nam',
 280000, 9.3, 198, 11200, 4, 'showroimo.jpg',
 'SALE', 10, NULL),
 
-- 10. Đà Nẵng - FREE
(N'Vé Tham Quan Phố Cổ Hội An',
 N'Minh An, Hội An, Đà Nẵng',
 N'Khám phá phố cổ di sản thế giới UNESCO',
 N'Tham quan 5 công trình di tích nổi tiếng',
 N'Hướng dẫn viên tiếng Việt đi kèm',
 0, 9.1, 874, 42100, 4, 'hoian.jpg',
 'FREE', NULL, NULL),
 -- 11 PHÚ YÊN
(N'Vé Ghềnh Đá Đĩa Phú Yên',
N'An Ninh Đông, Tuy An, Phú Yên',
N'Danh thắng thiên nhiên độc đáo với đá bazan xếp tầng',
N'Check-in cảnh biển tuyệt đẹp',
N'Tham quan tự do',
50000,9.0,211,8700,7,'ghenhdaidia.jpg',
NULL,NULL,NULL),

-- 12 PHÚ YÊN SALE
(N'Tour Hòn Nưa Phú Yên',
N'Tx Đông Hòa, Phú Yên',
N'Tour khám phá đảo hoang sơ',
N'Lặn biển ngắm san hô',
N'Ăn trưa hải sản',
650000,9.2,144,5300,7,'honnua.jpg',
'SALE',15,NULL),

-- 13 PHÚ YÊN
(N'Hải Đăng Đại Lãnh',
N'Đông Hòa, Phú Yên',
N'Ngắm bình minh đầu tiên tại Việt Nam',
N'Leo núi nhẹ',
N'Chụp hình check-in',
30000,8.9,187,6400,7,'dailanh.jpg',
NULL,NULL,NULL),

-- 14 HUẾ SALE
(N'Vé Đại Nội Huế',
N'Tp Huế',
N'Quần thể di tích triều Nguyễn',
N'Hướng dẫn viên',
N'Di sản UNESCO',
200000,9.3,455,18900,8,'dainoi.jpg',
'SALE',10,NULL),

-- 15 HUẾ
(N'Lăng Khải Định',
N'Huế',
N'Lăng vua nổi tiếng với kiến trúc độc đáo',
N'Nghệ thuật khảm sành',
N'Lịch sử triều Nguyễn',
150000,9.1,288,12000,8,'khaidinh.jpg',
NULL,NULL,NULL),

-- 16 HUẾ COMBO
(N'Ca Nhạc Trên Sông Hương',
N'Sông Hương, Huế',
N'Thưởng thức ca Huế truyền thống',
N'Thuyền rồng',
N'Thả đèn hoa đăng',
250000,9.2,176,9500,8,'cahue.jpg',
'COMBO',15,
N'Vé nghe ca Huế + đèn hoa đăng'),

-- 17 SAPA
(N'Fansipan Legend',
N'Sapa, Lào Cai',
N'Cáp treo chinh phục đỉnh Fansipan',
N'Cảnh núi tuyệt đẹp',
N'Tham quan chùa',
800000,9.6,512,24300,9,'fansipan.jpg',
NULL,NULL,NULL),

-- 18 SAPA SALE
(N'Bản Cát Cát',
N'Sapa',
N'Khám phá bản làng dân tộc',
N'Thác nước',
N'Văn hóa địa phương',
120000,9.0,233,10200,9,'catcat.jpg',
'SALE',10,NULL),

-- 19 SAPA
(N'Trekking Ta Van',
N'Sapa',
N'Trekking ruộng bậc thang',
N'Homestay',
N'Ẩm thực dân tộc',
450000,9.3,167,7600,9,'tavan.jpg',
NULL,NULL,NULL),

-- 20 CẦN THƠ SALE
(N'Chợ Nổi Cái Răng',
N'Cần Thơ',
N'Chợ nổi lớn nhất miền Tây',
N'Ăn sáng trên thuyền',
N'Trái cây tươi',
100000,9.2,344,15600,10,'cairang.jpg',
'SALE',10,NULL),

-- 21 CẦN THƠ
(N'Làng Du Lịch Mỹ Khánh',
N'Cần Thơ',
N'Khu du lịch sinh thái',
N'Đờn ca tài tử',
N'Ẩm thực miền Tây',
180000,8.9,201,8300,10,'mykhanh.jpg',
NULL,NULL,NULL),

-- 22 CẦN THƠ COMBO
(N'Tour Vườn Trái Cây',
N'Phong Điền',
N'Tham quan vườn trái cây',
N'Ăn tại vườn',
N'Giao lưu nông dân',
220000,9.0,155,6200,10,'vuontraicay.jpg',
'COMBO',15,
N'Vé tham quan + ăn trái cây'),

-- 23 NINH BÌNH
(N'Tràng An Boat Tour',
N'Ninh Bình',
N'Du thuyền qua hang động',
N'Phong cảnh đẹp',
N'Di sản UNESCO',
250000,9.5,411,21000,11,'trangan.jpg',
NULL,NULL,NULL),

-- 24 NINH BÌNH SALE
(N'Tam Cốc Boat',
N'Ninh Bình',
N'Ngắm cánh đồng lúa',
N'Hang động tự nhiên',
N'Chèo thuyền',
200000,9.2,298,14700,11,'tamcoc.jpg',
'SALE',10,NULL),

-- 25 NINH BÌNH
(N'Hang Múa Viewpoint',
N'Ninh Bình',
N'Leo núi ngắm toàn cảnh Tam Cốc',
N'500 bậc đá',
N'Check-in đẹp',
120000,9.1,322,13900,11,'hangmua.jpg',
NULL,NULL,NULL),

-- 26 QUY NHƠN SALE
(N'Kỳ Co Beach',
N'Quy Nhơn',
N'Bãi biển đẹp với nước xanh',
N'Cano ra đảo',
N'Lặn biển',
550000,9.4,267,12800,12,'kyco.jpg',
'SALE',15,NULL),

-- 27 QUY NHƠN
(N'Eo Gió',
N'Quy Nhơn',
N'Eo biển nổi tiếng Bình Định',
N'Đường đi bộ ven biển',
N'Ngắm hoàng hôn',
50000,8.8,199,8700,12,'eogio.jpg',
NULL,NULL,NULL),

-- 28 QUY NHƠN COMBO
(N'Cù Lao Xanh Tour',
N'Quy Nhơn',
N'Tour đảo hoang sơ',
N'Lặn biển',
N'Hải sản tươi',
700000,9.3,144,6900,12,'culaoxanh.jpg',
'COMBO',20,
N'Tour + ăn trưa'),

-- 29 ĐÀ LẠT
(N'Hồ Tuyền Lâm Kayak',
N'Đà Lạt',
N'Chèo kayak giữa rừng thông',
N'Không khí mát',
N'Chụp ảnh đẹp',
200000,9.0,122,5400,6,'tuyenlam.jpg',
NULL,NULL,NULL),

-- 30 ĐÀ LẠT SALE
(N'Langbiang Jeep Tour',
N'Đà Lạt',
N'Xe jeep lên núi Langbiang',
N'Ngắm toàn cảnh',
N'Hướng dẫn viên',
300000,9.2,199,8800,6,'langbiang.jpg',
'SALE',10,NULL),
-- 31 VŨNG TÀU
(N'Hồ Mây Park Cable Car',
N'Vũng Tàu',
N'Cáp treo lên công viên Hồ Mây',
N'Cáp treo',
N'Công viên',
400000,9.1,210,9600,13,
'homay.jpg',
NULL,NULL,NULL),

-- 32 PHAN THIẾT
(N'Circus Land NovaWorld',
N'Phan Thiết',
N'Công viên giải trí NovaWorld',
N'Game',
N'Check-in',
350000,8.9,140,5200,14,
'circusland.jpg',
NULL,NULL,NULL),

-- 33 HÀ NỘI
(N'VinKE Aquarium Times City',
N'Hà Nội',
N'Thủy cung Times City',
N'Aquarium',
N'Indoor',
220000,9.0,320,14200,17,
'vinke_aqua.jpg',
NULL,NULL,NULL),

-- 34 HANG SƠN ĐOÒNG (QUẢNG BÌNH)
(N'Son Doong Cave Expedition Permit',
N'Quảng Bình',
N'Vé thám hiểm hang Sơn Đoòng',
N'Adventure',
N'Cave',
3000000,9.9,55,900,19,
'sondoong.jpg',
NULL,NULL,NULL),

-- 35 SALE ĐẢO PHÚ QUÝ
(N'Phu Quy Island Cano Ticket',
N'Bình Thuận',
N'Vé tàu cao tốc ra đảo',
N'Boat',
N'Sea',
850000,9.2,180,7100,14,
'phuquy.jpg',
'SALE',10,NULL),

-- 36 CÔN ĐẢO
(N'Con Dao Speed Boat Ticket',
N'Bà Rịa Vũng Tàu',
N'Vé tàu cao tốc Côn Đảo',
N'Speed boat',
N'Sea',
1200000,9.3,260,8800,13,
'condao.jpg',
NULL,NULL,NULL),

-- 37 SUNWORLD HỘI AN
(N'VinWonders Nam Hoi An Ticket',
N'Hội An',
N'Vé công viên VinWonders',
N'Theme park',
N'Game',
650000,9.5,700,30000,6,
'vinwonder_hoian.jpg',
NULL,NULL,NULL),

-- 38 PHÚ QUỐC
(N'Phu Quoc Coral Diving',
N'Phú Quốc',
N'Lặn ngắm san hô',
N'Diving',
N'Sea',
700000,9.4,222,9700,5,
'diving.jpg',
NULL,NULL,NULL),

-- 39 TP.HCM
(N'Dam Sen Water Park Ticket',
N'TP.HCM',
N'Vé công viên nước Đầm Sen',
N'Water park',
N'Slide',
220000,8.9,310,15000,1,
'damsen.jpg',
NULL,NULL,NULL),

-- 40 SALE TP.HCM
(N'Artinus 3D Museum Ticket',
N'TP.HCM',
N'Vé bảo tàng tranh 3D',
N'Art',
N'Photo',
200000,9.0,190,8300,1,
'artinus.jpg',
'SALE',15,NULL),
-- 41 HẠ LONG
(N'Đảo Mắt Rồng',
N'Hạ Long, Quảng Ninh',
N'Hòn đảo hoang sơ với bãi biển đẹp',
N'Tham quan thiên nhiên',
N'Check-in biển',
120000,9.0,140,5200,3,
'dragon_eye.jpg',
NULL,NULL,NULL),

-- 42 HUẾ COMBO
(N'Vườn Quốc Gia Bạch Mã',
N'Huế',
N'Du lịch sinh thái rừng quốc gia',
N'Trekking',
N'Thác nước',
300000,9.2,120,4300,8,
'bachma.jpg',
'COMBO',15,
N'Vé vào cổng + hướng dẫn viên'),

-- 43 PHÚ QUỐC
(N'Vinpearl Safari Phú Quốc',
N'Phú Quốc',
N'Vườn thú bán hoang dã lớn nhất Việt Nam',
N'Safari bus',
N'Animal show',
650000,9.5,450,21000,5,
'safari.jpg',
NULL,NULL,NULL),

-- 44 NHA TRANG
(N'Viện Hải Dương Học',
N'Nha Trang',
N'Nghiên cứu sinh vật biển',
N'Bảo tàng biển',
N'Giáo dục',
40000,8.8,210,8700,2,
'ocean.jpg',
NULL,NULL,NULL),

-- 45 CAO BẰNG SALE
(N'Thác Bản Giốc',
N'Cao Bằng',
N'Một trong những thác đẹp nhất Việt Nam',
N'Tham quan',
N'Chụp ảnh',
40000,9.3,260,9300,21,
'ban gioc.jpg',
'SALE',10,NULL),

-- 46 THANH HÓA
(N'Thành Nhà Hồ',
N'Thanh Hóa',
N'Di sản văn hóa thế giới',
N'Lịch sử',
N'Kiến trúc đá',
60000,9.0,150,6100,22,
'thanhnhaho.jpg',
NULL,NULL,NULL),

-- 47 THANH HÓA COMBO
(N'Khu Di Tích Lam Kinh',
N'Thanh Hóa',
N'Khu di tích nhà Lê',
N'Lịch sử',
N'Tham quan',
200000,9.1,170,6400,22,
'lamkinh.jpg',
'COMBO',20,
N'Vé tham quan + xe điện'),

-- 48 CẦN THƠ
(N'Nhà Cổ Bình Thủy',
N'Cần Thơ',
N'Ngôi nhà cổ nổi tiếng miền Tây',
N'Kiến trúc Pháp',
N'Tham quan',
30000,8.9,130,5200,10,
'binhthuy.jpg',
NULL,NULL,NULL),

-- 49 NINH THUẬN
(N'Tháp Chàm Po Klong Garai',
N'Ninh Thuận',
N'Di tích văn hóa Chăm',
N'Lịch sử',
N'Check-in',
15000,8.7,110,4300,24,
'cham.jpg',
NULL,NULL,NULL),

-- 50 ĐÀ LẠT
(N'Lee Hillside Đà Lạt',
N'Đà Lạt',
N'Khu check-in nổi tiếng',
N'Cafe',
N'View đẹp',
90000,8.8,200,7500,6,
'leehill.jpg',
NULL,NULL,NULL),

-- 51 ĐÀ LẠT
(N'Biệt Điện Bảo Đại',
N'Đà Lạt',
N'Dinh vua Bảo Đại',
N'Lịch sử',
N'Kiến trúc',
60000,9.0,210,8800,6,
'baodai.jpg',
NULL,NULL,NULL),

-- 52 ĐẮK LẮK COMBO
(N'Bảo Tàng Thế Giới Cà Phê',
N'Buôn Ma Thuột',
N'Bảo tàng cà phê nổi tiếng',
N'Tham quan',
N'Cafe',
150000,9.3,330,12000,25,
'coffee.jpg',
'COMBO',25,
N'Vé trọn gói'),

-- 53 NINH BÌNH COMBO
(N'Động Am Tiên',
N'Ninh Bình',
N'Hang động đẹp gần Hoa Lư',
N'Leo núi',
N'Check-in',
50000,9.0,180,6200,11,
'amtien.jpg',
'COMBO',10,
N'Vé + gửi xe'),

-- 54 ĐỒNG THÁP
(N'Khu Di Tích Xẻo Quýt',
N'Đồng Tháp',
N'Di tích kháng chiến',
N'Rừng tràm',
N'Tham quan',
80000,8.9,140,5100,23,
'xeoquit.jpg',
NULL,NULL,NULL),

-- 55 QUẢNG NINH SALE
(N'Bảo Tàng Quảng Ninh',
N'Hạ Long',
N'Bảo tàng kiến trúc đẹp',
N'Lịch sử',
N'Tham quan',
20000,9.1,260,9700,3,
'quangninhmuseum.jpg',
'SALE',10,NULL),

-- 56 HÀ GIANG
(N'Động Phương Thiện',
N'Hà Giang',
N'Hang động tự nhiên',
N'Tham quan',
N'Check-in',
50000,8.8,120,4400,15,
'phuongthien.jpg',
NULL,NULL,NULL),

-- 57 AN GIANG COMBO
(N'Núi Cấm An Giang',
N'An Giang',
N'Khu du lịch tâm linh nổi tiếng',
N'Cáp treo',
N'Chùa',
535000,9.4,310,14000,26,
'nui cam.jpg',
'COMBO',20,
N'Vé + cáp treo + công viên nước + xe điện'),

-- 58 TP.HCM
(N'Xe Bus 2 Tầng Sài Gòn',
N'TP.HCM',
N'City tour bằng xe bus',
N'City tour',
N'Audio guide',
180000,9.0,290,13200,1,
'bus2tang.jpg',
NULL,NULL,NULL);
/* =========================
   STAFF
========================= */

INSERT INTO Staff(UserID,position,salary)
VALUES (
(SELECT UserID FROM Users WHERE email='staff1@gmail.com'),
N'Receptionist',
8000000
);

/* =========================
   HOTELS
========================= */

INSERT INTO Hotels (name,address,city,description,rating,imageUrl,stars,pricePerNight,reviewCount,amenities,DestinationID) VALUES

(N'Sunrise Boutique Hotel',N'12 Nguyễn Huệ, Quận 1',N'Hồ Chí Minh',N'Khách sạn boutique sang trọng ngay trung tâm thành phố, gần các điểm mua sắm và ẩm thực nổi tiếng',9.2,N'sunrise.jpg',3,850000,312,N'wifi,breakfast,parking',1),

(N'Ocean View Resort',N'88 Trần Phú, Lộc Thọ',N'Nha Trang',N'Resort ven biển với tầm nhìn trực diện ra vịnh Nha Trang tuyệt đẹp, bãi biển riêng cực kỳ thơ mộng',9.5,N'oceanview.jpg',4,1200000,528,N'wifi,pool,breakfast,parking',2),

(N'Colline Hotel',N'10 Phan Bội Châu, Phường 1',N'Đà Lạt',N'Khách sạn nằm giữa lòng thành phố ngàn hoa, không khí trong lành mát mẻ quanh năm, gần chợ Đà Lạt',9.8,N'colline.jpg',5,2500000,743,N'wifi,breakfast,spa,parking',3),

(N'Oceanami Villas & Beach',N'100 Trần Phú, Phường Lộc Thọ',N'Nha Trang',N'Khu villa cao cấp sát biển, thiết kế hiện đại với hồ bơi vô cực nhìn ra đại dương xanh ngắt',9.5,N'oceanaminhatrang.jpg',5,2800000,614,N'wifi,pool,breakfast,spa,parking',2),

(N'Peninsula Hotel',N'99 Lê Văn Việt, Ngũ Hành Sơn',N'Đà Nẵng',N'Resort sinh thái giữa thiên nhiên xanh mát, view núi Ngũ Hành Sơn hùng vĩ, không gian yên tĩnh lý tưởng',9.7,N'penisula.jpg',4,2000000,287,N'wifi,pool,breakfast,parking',4),

-- Hồ Chí Minh --
(N'Saigon Central Hotel',N'25 Lê Lợi, Quận 1',N'Hồ Chí Minh',N'Khách sạn trung tâm',8.9,N'h6.jpg',4,1650000,284,N'wifi,breakfast,parking',1),
(N'Saigon Luxury Palace',N'8 Đồng Khởi, Quận 1',N'Hồ Chí Minh',N'Khách sạn 5 sao',9.6,N'h7.jpg',5,3850000,520,N'wifi,pool,spa,gym,restaurant',1),

-- Nha Trang --
(N'Nha Trang Beach Hotel',N'05 Trần Phú, Lộc Thọ',N'Nha Trang',N'Khách sạn gần biển',8.8,N'h8.jpg',4,1750000,267,N'wifi,breakfast,parking',2),

-- Đà Lạt --
(N'Dalat Center Hotel',N'35 Nguyễn Chí Thanh, Phường 1',N'Đà Lạt',N'Khách sạn trung tâm',9.0,N'h9.jpg',4,1720000,344,N'wifi,breakfast,parking',3),
(N'Dalat Wonder Resort',N'19 Hoa Hồng, Hồ Tuyền Lâm',N'Đà Lạt',N'Resort nghỉ dưỡng',9.5,N'h10.jpg',5,4150000,488,N'wifi,pool,spa,gym,restaurant',3),

-- Đà Nẵng --
(N'Danang Golden Bay',N'01 Lê Văn Duyệt, Nại Hiên Đông',N'Đà Nẵng',N'Khách sạn 5 sao nổi tiếng',9.4,N'h11.jpg',5,3550000,490,N'wifi,pool,spa,restaurant',4),
(N'Danang Luxury Beach Resort',N'120 Võ Nguyên Giáp, Phước Mỹ',N'Đà Nẵng',N'Resort sát biển',9.7,N'h12.jpg',5,4380000,566,N'wifi,pool,spa,gym,bar',4),

-- Phú Quốc --
(N'Phu Quoc Sea Hotel',N'79 Trần Hưng Đạo, Dương Đông',N'Phú Quốc',N'Khách sạn gần biển',8.7,N'h13.jpg',4,1680000,245,N'wifi,breakfast,parking',5),
(N'Phu Quoc Paradise Resort',N'188 Trần Hưng Đạo, Dương Đông',N'Phú Quốc',N'Resort nghỉ dưỡng',9.3,N'h14.jpg',5,3950000,432,N'wifi,pool,spa,restaurant',5),
(N'Vin Holiday Phu Quoc',N'Khu Bãi Dài, Gành Dầu',N'Phú Quốc',N'Khách sạn hiện đại',9.1,N'h15.jpg',4,2100000,376,N'wifi,pool,breakfast,gym',5),

-- Đà Lạt --
(N'Dalat Flower Hotel',N'45 Bùi Thị Xuân, Phường 2',N'Đà Lạt',N'Khách sạn gần trung tâm',8.6,N'h16.jpg',4,1450000,211,N'wifi,breakfast,parking',6),
(N'Dalat Green Resort',N'90 Đường Prenn, Phường 3',N'Đà Lạt',N'Resort sinh thái',9.2,N'h17.jpg',5,3350000,398,N'wifi,spa,restaurant',6),
(N'Dalat Lake View Hotel',N'12 Trần Quốc Toản, Phường 1',N'Đà Lạt',N'Khách sạn view hồ',9.0,N'h18.jpg',4,1890000,354,N'wifi,breakfast,parking',6),

-- Phú Yên --
(N'Tuy Hoa Hotel',N'289 Hùng Vương, Phường 9',N'Phú Yên',N'Khách sạn trung tâm',8.4,N'h19.jpg',3,720000,166,N'wifi,parking',7),
(N'Phu Yen Star Hotel',N'12 Lê Duẩn, Phường 7',N'Phú Yên',N'Khách sạn mới',8.9,N'h20.jpg',4,1320000,244,N'wifi,breakfast',7),
(N'Phu Yen Luxury Resort',N'Khu Bãi Xép, An Chấn',N'Phú Yên',N'Resort biển',9.3,N'h21.jpg',5,3100000,321,N'wifi,pool,spa',7),

-- Huế --
(N'Hue Moonlight Hotel',N'20 Võ Thị Sáu, Phú Hội',N'Huế',N'Khách sạn du lịch',8.8,N'h22.jpg',4,1500000,288,N'wifi,breakfast',8),
(N'Hue Royal Resort',N'68 Lê Lợi, Vĩnh Ninh',N'Huế',N'Resort cao cấp',9.2,N'h23.jpg',5,3250000,377,N'wifi,pool,spa',8),
(N'Hue Heritage Hotel',N'05 Trần Hưng Đạo, Phú Hòa',N'Huế',N'Khách sạn phong cách cổ',9.0,N'h24.jpg',4,1820000,301,N'wifi,restaurant',8),

-- Sapa --
(N'Sapa View Hotel',N'41 Fansipan, TT. Sa Pa',N'Sapa',N'View núi đẹp',8.7,N'h25.jpg',4,1580000,265,N'wifi,breakfast',9),
(N'Sapa Legend Resort',N'01 Cát Cát, TT. Sa Pa',N'Sapa',N'Resort cao cấp',9.4,N'h26.jpg',5,3450000,411,N'wifi,spa',9),
(N'Sapa Snow Hotel',N'10 Mường Hoa, TT. Sa Pa',N'Sapa',N'Khách sạn trung tâm',9.1,N'h27.jpg',4,1950000,355,N'wifi,restaurant',9),

-- Cần Thơ --
(N'Ninh Kieu 2 Hotel',N'03 Hòa Bình, Ninh Kiều',N'Cần Thơ',N'Khách sạn nổi tiếng',8.8,N'h28.jpg',4,1620000,277,N'wifi,breakfast',10),
(N'Can Tho West Hotel',N'88 Hai Bà Trưng, Ninh Kiều',N'Cần Thơ',N'Khách sạn du lịch',9.0,N'h29.jpg',4,1850000,333,N'wifi,restaurant',10),
(N'Azerai Can Tho Resort',N'Cồn Ấu, Cái Răng',N'Cần Thơ',N'Resort 5 sao',9.6,N'h30.jpg',5,4550000,522,N'wifi,pool,spa',10),

-- Ninh Bình --
(N'Ninh Binh Hidden Charm',N'Khu du lịch Tam Cốc, Ninh Hải',N'Ninh Bình',N'Khách sạn du lịch',9.1,N'h31.jpg',4,1750000,266,N'wifi,pool',11),
(N'Trang An Resort',N'Khu du lịch Tràng An, Trường Yên',N'Ninh Bình',N'Resort sinh thái',9.4,N'h32.jpg',5,3650000,388,N'wifi,spa',11),
(N'Tam Coc Hotel',N'Hải Nham, Ninh Hải',N'Ninh Bình',N'Khách sạn nhỏ',8.3,N'h33.jpg',3,690000,155,N'wifi',11),

-- Quy Nhơn --
(N'Quy Nhon Beach Hotel',N'12 An Dương Vương, Nguyễn Văn Cừ',N'Quy Nhơn',N'Gần biển',8.9,N'h34.jpg',4,1480000,244,N'wifi',12),
(N'FLC Luxury Hotel',N'Khu Nhơn Lý, Bãi Biển Cát Tiến',N'Quy Nhơn',N'Khách sạn 5 sao',9.5,N'h35.jpg',5,3980000,477,N'wifi,pool',12),
(N'Quy Nhon Center Hotel',N'125 Nguyễn Huệ, Trần Phú',N'Quy Nhơn',N'Trung tâm',9.0,N'h36.jpg',4,1680000,299,N'wifi',12),

-- Vũng Tàu --
(N'Vung Tau Petro Hotel',N'09 Quang Trung, Phường 1',N'Vũng Tàu',N'Khách sạn đẹp',8.8,N'h37.jpg',4,1550000,255,N'wifi',13),
(N'Pullman Vung Tau',N'15 Thùy Vân, Thắng Tam',N'Vũng Tàu',N'Khách sạn 5 sao',9.3,N'h38.jpg',5,3750000,466,N'wifi,pool',13),
(N'Vung Tau Beach Hotel',N'12 Ba Cu, Phường 1',N'Vũng Tàu',N'Khách sạn biển',8.5,N'h39.jpg',4,1320000,233,N'wifi',13),

-- Phan Thiết --
(N'Mui Ne Hotel',N'14 Nguyễn Đình Chiểu, Hàm Tiến',N'Phan Thiết',N'Khách sạn du lịch',8.7,N'h40.jpg',4,1520000,245,N'wifi',14),
(N'Pandanus Resort',N'03 Nguyễn Hữu Thọ, Mũi Né',N'Phan Thiết',N'Resort cao cấp',9.4,N'h41.jpg',5,3550000,411,N'wifi,pool',14),
(N'Phan Thiet Ocean Hotel',N'210 Hàm Tiến, Mũi Né',N'Phan Thiết',N'View biển',9.0,N'h42.jpg',4,1780000,322,N'wifi',14),

-- Hà Giang --
(N'Ha Giang Wing Hotel',N'128 Trần Phú, Minh Khai',N'Hà Giang',N'Khách sạn mới',8.6,N'h43.jpg',4,1350000,188,N'wifi',15),
(N'Ha Giang Resort',N'Tổ 4, TT. Đồng Văn',N'Hà Giang',N'Resort núi',9.1,N'h44.jpg',5,2980000,277,N'wifi',15),
(N'Dong Van Hotel',N'Khu phố cổ Đồng Văn',N'Hà Giang',N'Khách sạn phố cổ',8.2,N'h45.jpg',3,640000,144,N'wifi',15),

-- Mộc Châu --
(N'Moc Chau Tea Hotel',N'Tiểu khu 1-5, TT. Nông trường Mộc Châu',N'Mộc Châu',N'Khách sạn chè',8.5,N'h46.jpg',4,1280000,199,N'wifi',16),
(N'Moc Chau Island Resort',N'Bản Áng, Xã Đông Sang',N'Mộc Châu',N'Resort đẹp',9.2,N'h47.jpg',5,3150000,311,N'wifi',16),
(N'Moc Chau Center Hotel',N'Km 73, Quốc lộ 6',N'Mộc Châu',N'Trung tâm',8.8,N'h48.jpg',4,1460000,222,N'wifi',16),

-- Hà Nội --
(N'Hanoi Pearl Hotel',N'06 Hàng Bạc, Hoàn Kiếm',N'Hà Nội',N'Phố cổ',9.1,N'h49.jpg',4,1980000,411,N'wifi',17),
(N'Lotte Hotel Hanoi',N'54 Liễu Giai, Ba Đình',N'Hà Nội',N'5 sao',9.6,N'h50.jpg',5,4200000,566,N'wifi,pool',17),
(N'Hanoi Center Hotel',N'22 Hàng Trống, Hoàn Kiếm',N'Hà Nội',N'Trung tâm',9.0,N'h51.jpg',4,1760000,344,N'wifi',17),

-- Quảng Bình --
(N'Phong Nha Hotel',N'Sơn Trạch, Bố Trạch',N'Quảng Bình',N'Khách du lịch',8.7,N'h52.jpg',4,1420000,233,N'wifi',18),
(N'Quang Binh Resort',N'Quách Xuân Kỳ, Đồng Hới',N'Quảng Bình',N'Resort',9.3,N'h53.jpg',5,3320000,355,N'wifi',18),
(N'Dong Hoi Hotel',N'Trương Pháp, Hải Thành',N'Quảng Bình',N'Gần biển',8.9,N'h54.jpg',4,1550000,277,N'wifi',18),

-- Hội An --
(N'Hoi An River Hotel',N'15 Cẩm Nam, Hội An',N'Hội An',N'Khách sạn đẹp',8.8,N'h55.jpg',4,1650000,288,N'wifi',19),
(N'Allegro Hoi An',N'86 Trần Hưng Đạo, Cẩm Phô',N'Hội An',N'Khách sạn 5 sao',9.5,N'h56.jpg',5,3650000,455,N'wifi,pool',19),
(N'Hoi An Ancient Hotel',N'25 Trần Phú, Minh An',N'Hội An',N'Phong cách cổ',9.1,N'h57.jpg',4,1880000,344,N'wifi',19),

-- Côn Đảo --
(N'Con Dao Resort',N'08 Nguyễn Đức Thuận, Côn Đảo',N'Côn Đảo',N'Resort biển',9.2,N'h58.jpg',4,2450000,211,N'wifi',20),
(N'Six Senses Con Dao',N'Bãi biển Đất Dốc, Côn Đảo',N'Côn Đảo',N'Resort 5 sao',9.8,N'h59.jpg',5,9500000,522,N'wifi,pool,spa',20),
(N'Con Dao Center Hotel',N'10 Lê Duẩn, Côn Đảo',N'Côn Đảo',N'Khách sạn',8.6,N'h60.jpg',4,1720000,166,N'wifi',20),

-- Cao Bằng --
(N'Cao Bang Hotel',N'22 Hợp Giang, TP. Cao Bằng',N'Cao Bằng',N'Khách sạn tỉnh',8.4,N'h61.jpg',4,1180000,144,N'wifi',21),
(N'Ban Gioc Resort',N'Đường vào Thác Bản Giốc, Đàm Thủy',N'Cao Bằng',N'Gần thác',9.0,N'h62.jpg',4,1680000,211,N'wifi',21),
(N'Cao Bang Riverside',N'01 Sông Bằng, TP. Cao Bằng',N'Cao Bằng',N'View sông',8.1,N'h63.jpg',3,610000,133,N'wifi',21),

-- Thanh Hóa --
(N'Thanh Hoa Central',N'32 Hàm Rồng, TP. Thanh Hóa',N'Thanh Hóa',N'Khách sạn',8.6,N'h64.jpg',4,1320000,188,N'wifi',22),
(N'FLC Samson Resort',N'Đường Hồ Xuân Hương, Sầm Sơn',N'Thanh Hóa',N'Resort',9.4,N'h65.jpg',5,3450000,377,N'wifi',22),
(N'Sam Son Beach Hotel',N'Bãi tắm A, Sầm Sơn',N'Thanh Hóa',N'Gần biển',8.9,N'h66.jpg',4,1550000,255,N'wifi',22),

-- Đồng Tháp --
(N'Dong Thap Hotel',N'10 Lý Thường Kiệt, Cao Lãnh',N'Đồng Tháp',N'Khách sạn tỉnh',8.3,N'h67.jpg',3,650000,122,N'wifi',23),
(N'Sa Dec Hotel',N'212 Nguyễn Huệ, Sa Đéc',N'Đồng Tháp',N'Khách sạn',8.7,N'h68.jpg',4,1250000,177,N'wifi',23),
(N'Dong Thap Lotus Hotel',N'88 Điện Biên Phủ, Cao Lãnh',N'Đồng Tháp',N'Khách sạn mới',9.0,N'h69.jpg',4,1480000,211,N'wifi',23),

-- Ninh Thuận --
(N'Ninh Thuan Hotel',N'01 Ngô Gia Tự, Phan Rang',N'Ninh Thuận',N'Khách sạn',8.5,N'h70.jpg',4,1380000,166,N'wifi',24),
(N'Amanoi Resort',N'Vịnh Vĩnh Hy, Vĩnh Hải',N'Ninh Thuận',N'Resort siêu sang',9.7,N'h71.jpg',5,12500000,488,N'wifi,pool,spa',24),
(N'Phan Rang Center',N'16 Tháng 4, Mỹ Hải',N'Ninh Thuận',N'Trung tâm',8.9,N'h72.jpg',4,1520000,222,N'wifi',24),

-- Đắk Lắk --
(N'Buon Ma Thuot Hotel',N'02 Nguyễn Tất Thành, Buôn Ma Thuột',N'Đắk Lắk',N'Khách sạn',8.6,N'h73.jpg',4,1420000,199,N'wifi',25),
(N'Daklak Luxury Hotel',N'12 Lê Thánh Tông, Buôn Ma Thuột',N'Đắk Lắk',N'Khách sạn đẹp',9.1,N'h74.jpg',5,2950000,255,N'wifi',25),
(N'Coffee City Hotel',N'Đường Nguyễn Đình Chiểu, Buôn Ma Thuột',N'Đắk Lắk',N'Chủ đề cà phê',8.8,N'h75.jpg',4,1650000,233,N'wifi',25),

-- An Giang --
(N'Chau Doc Hotel',N'32 Lê Lợi, Châu Đốc',N'An Giang',N'Khách sạn',8.7,N'h76.jpg',4,1350000,188,N'wifi',26),
(N'Victoria Chau Doc',N'01 Lê Lợi, Châu Đốc',N'An Giang',N'Khách sạn đẹp',9.3,N'h77.jpg',5,3150000,322,N'wifi,pool',26),
(N'An Giang Center',N'12 Trần Hưng Đạo, Long Xuyên',N'An Giang',N'Trung tâm',8.9,N'h78.jpg',4,1580000,244,N'wifi',26);


/* =========================
   ROOM TYPES
========================= */

INSERT INTO Room_types(name,price,capacity,description) VALUES
(N'Standard',500000,2,N'Phòng tiêu chuẩn'),
(N'Deluxe',800000,2,N'Phòng cao cấp'),
(N'Suite',1500000,4,N'Phòng gia đình');

/* =========================
   ROOMS
========================= */

INSERT INTO Rooms(HotelID,RoomTypeID,room_number,imageUrl,status) VALUES

(1,1,'101','h1r101.jpg','AVAILABLE'),
(1,1,'102','h1r102.jpg','AVAILABLE'),
(1,1,'103','h1r103.jpg','AVAILABLE'),

(1,2,'201','h1r201.jpg','AVAILABLE'),
(1,2,'202','h1r202.jpg','AVAILABLE'),
(1,2,'203','h1r203.jpg','AVAILABLE'),

(1,3,'301','h1r301.jpg','AVAILABLE'),
(1,3,'302','h1r302.jpg','AVAILABLE'),
(1,3,'303','h1r303.jpg','AVAILABLE'),

(2,1,'101','h2r101.jpg','AVAILABLE'),
(2,1,'102','h2r102.jpg','AVAILABLE'),
(2,1,'103','h2r103.jpg','AVAILABLE'),

(2,2,'201','h2r201.jpg','AVAILABLE'),
(2,2,'202','h2r202.jpg','AVAILABLE'),
(2,2,'203','h2r203.jpg','AVAILABLE'),

(2,3,'301','h2r301.jpg','AVAILABLE'),
(2,3,'302','h2r302.jpg','AVAILABLE'),
(2,3,'303','h2r303.jpg','AVAILABLE'),

(3,1,'101','h3r101.jpg','AVAILABLE'),
(3,1,'102','h3r102.jpg','AVAILABLE'),
(3,1,'103','h3r103.jpg','AVAILABLE'),

(3,2,'201','h3r201.jpg','AVAILABLE'),
(3,2,'202','h3r202.jpg','AVAILABLE'),
(3,2,'203','h3r203.jpg','AVAILABLE'),

(3,3,'301','h3r301.jpg','AVAILABLE'),
(3,3,'302','h3r302.jpg','AVAILABLE'),
(3,3,'303','h3r303.jpg','AVAILABLE'),

(4,1,'101','h4r101.jpg','AVAILABLE'),
(4,1,'102','h4r102.jpg','AVAILABLE'),
(4,1,'103','h4r103.jpg','AVAILABLE'),

(4,2,'201','h4r201.jpg','AVAILABLE'),
(4,2,'202','h4r202.jpg','AVAILABLE'),
(4,2,'203','h4r203.jpg','AVAILABLE'),

(4,3,'301','h4r301.jpg','AVAILABLE'),
(4,3,'302','h4r302.jpg','AVAILABLE'),
(4,3,'303','h4r303.jpg','AVAILABLE'),

(5,1,'101','h5r101.jpg','AVAILABLE'),
(5,1,'102','h5r102.jpg','AVAILABLE'),
(5,1,'103','h5r103.jpg','AVAILABLE'),

(5,2,'201','h5r201.jpg','AVAILABLE'),
(5,2,'202','h5r202.jpg','AVAILABLE'),
(5,2,'203','h5r203.jpg','AVAILABLE'),

(5,3,'301','h5r301.jpg','AVAILABLE'),
(5,3,'302','h5r302.jpg','AVAILABLE'),
(5,3,'303','h5r303.jpg','AVAILABLE'),

-- hotel 6 --
(6,1,'101','h6r101.jpg','AVAILABLE'),(6,1,'102','h6r102.jpg','AVAILABLE'),(6,1,'103','h6r103.jpg','AVAILABLE'),
(6,2,'201','h6r201.jpg','AVAILABLE'),(6,2,'202','h6r202.jpg','AVAILABLE'),(6,2,'203','h6r203.jpg','AVAILABLE'),
(6,3,'301','h6r301.jpg','AVAILABLE'),(6,3,'302','h6r302.jpg','AVAILABLE'),(6,3,'303','h6r303.jpg','AVAILABLE'),

-- hotel 7 --
(7,1,'101','h7r101.jpg','AVAILABLE'),(7,1,'102','h7r102.jpg','AVAILABLE'),(7,1,'103','h7r103.jpg','AVAILABLE'),
(7,2,'201','h7r201.jpg','AVAILABLE'),(7,2,'202','h7r202.jpg','AVAILABLE'),(7,2,'203','h7r203.jpg','AVAILABLE'),
(7,3,'301','h7r301.jpg','AVAILABLE'),(7,3,'302','h7r302.jpg','AVAILABLE'),(7,3,'303','h7r303.jpg','AVAILABLE'),

-- hotel 8 --
(8,1,'101','h8r101.jpg','AVAILABLE'),(8,1,'102','h8r102.jpg','AVAILABLE'),(8,1,'103','h8r103.jpg','AVAILABLE'),
(8,2,'201','h8r201.jpg','AVAILABLE'),(8,2,'202','h8r202.jpg','AVAILABLE'),(8,2,'203','h8r203.jpg','AVAILABLE'),
(8,3,'301','h8r301.jpg','AVAILABLE'),(8,3,'302','h8r302.jpg','AVAILABLE'),(8,3,'303','h8r303.jpg','AVAILABLE'),

-- hotel 9 --
(9,1,'101','h9r101.jpg','AVAILABLE'),(9,1,'102','h9r102.jpg','AVAILABLE'),(9,1,'103','h9r103.jpg','AVAILABLE'),
(9,2,'201','h9r201.jpg','AVAILABLE'),(9,2,'202','h9r202.jpg','AVAILABLE'),(9,2,'203','h9r203.jpg','AVAILABLE'),
(9,3,'301','h9r301.jpg','AVAILABLE'),(9,3,'302','h9r302.jpg','AVAILABLE'),(9,3,'303','h9r303.jpg','AVAILABLE'),

-- hotel 10 --
(10,1,'101','h10r101.jpg','AVAILABLE'),(10,1,'102','h10r102.jpg','AVAILABLE'),(10,1,'103','h10r103.jpg','AVAILABLE'),
(10,2,'201','h10r201.jpg','AVAILABLE'),(10,2,'202','h10r202.jpg','AVAILABLE'),(10,2,'203','h10r203.jpg','AVAILABLE'),
(10,3,'301','h10r301.jpg','AVAILABLE'),(10,3,'302','h10r302.jpg','AVAILABLE'),(10,3,'303','h10r303.jpg','AVAILABLE'),

-- hotel 11 --
(11,1,'101','h11r101.jpg','AVAILABLE'),(11,1,'102','h11r102.jpg','AVAILABLE'),(11,1,'103','h11r103.jpg','AVAILABLE'),
(11,2,'201','h11r201.jpg','AVAILABLE'),(11,2,'202','h11r202.jpg','AVAILABLE'),(11,2,'203','h11r203.jpg','AVAILABLE'),
(11,3,'301','h11r301.jpg','AVAILABLE'),(11,3,'302','h11r302.jpg','AVAILABLE'),(11,3,'303','h11r303.jpg','AVAILABLE'),

-- hotel 12 --
(12,1,'101','h12r101.jpg','AVAILABLE'),(12,1,'102','h12r102.jpg','AVAILABLE'),(12,1,'103','h12r103.jpg','AVAILABLE'),
(12,2,'201','h12r201.jpg','AVAILABLE'),(12,2,'202','h12r202.jpg','AVAILABLE'),(12,2,'203','h12r203.jpg','AVAILABLE'),
(12,3,'301','h12r301.jpg','AVAILABLE'),(12,3,'302','h12r302.jpg','AVAILABLE'),(12,3,'303','h12r303.jpg','AVAILABLE'),

-- hotel 13 --
(13,1,'101','h13r101.jpg','AVAILABLE'),(13,1,'102','h13r102.jpg','AVAILABLE'),(13,1,'103','h13r103.jpg','AVAILABLE'),
(13,2,'201','h13r201.jpg','AVAILABLE'),(13,2,'202','h13r202.jpg','AVAILABLE'),(13,2,'203','h13r203.jpg','AVAILABLE'),
(13,3,'301','h13r301.jpg','AVAILABLE'),(13,3,'302','h13r302.jpg','AVAILABLE'),(13,3,'303','h13r303.jpg','AVAILABLE'),

-- hotel 14 --
(14,1,'101','h14r101.jpg','AVAILABLE'),(14,1,'102','h14r102.jpg','AVAILABLE'),(14,1,'103','h14r103.jpg','AVAILABLE'),
(14,2,'201','h14r201.jpg','AVAILABLE'),(14,2,'202','h14r202.jpg','AVAILABLE'),(14,2,'203','h14r203.jpg','AVAILABLE'),
(14,3,'301','h14r301.jpg','AVAILABLE'),(14,3,'302','h14r302.jpg','AVAILABLE'),(14,3,'303','h14r303.jpg','AVAILABLE'),

-- hotel 15 --
(15,1,'101','h15r101.jpg','AVAILABLE'),(15,1,'102','h15r102.jpg','AVAILABLE'),(15,1,'103','h15r103.jpg','AVAILABLE'),
(15,2,'201','h15r201.jpg','AVAILABLE'),(15,2,'202','h15r202.jpg','AVAILABLE'),(15,2,'203','h15r203.jpg','AVAILABLE'),
(15,3,'301','h15r301.jpg','AVAILABLE'),(15,3,'302','h15r302.jpg','AVAILABLE'),(15,3,'303','h15r303.jpg','AVAILABLE'),
-- hotel 16 --
(16,1,'101','h16r101.jpg','AVAILABLE'),(16,1,'102','h16r102.jpg','AVAILABLE'),(16,1,'103','h16r103.jpg','AVAILABLE'),
(16,2,'201','h16r201.jpg','AVAILABLE'),(16,2,'202','h16r202.jpg','AVAILABLE'),(16,2,'203','h16r203.jpg','AVAILABLE'),
(16,3,'301','h16r301.jpg','AVAILABLE'),(16,3,'302','h16r302.jpg','AVAILABLE'),(16,3,'303','h16r303.jpg','AVAILABLE'),

-- hotel 17 --
(17,1,'101','h17r101.jpg','AVAILABLE'),(17,1,'102','h17r102.jpg','AVAILABLE'),(17,1,'103','h17r103.jpg','AVAILABLE'),
(17,2,'201','h17r201.jpg','AVAILABLE'),(17,2,'202','h17r202.jpg','AVAILABLE'),(17,2,'203','h17r203.jpg','AVAILABLE'),
(17,3,'301','h17r301.jpg','AVAILABLE'),(17,3,'302','h17r302.jpg','AVAILABLE'),(17,3,'303','h17r303.jpg','AVAILABLE'),

-- hotel 18 --
(18,1,'101','h18r101.jpg','AVAILABLE'),(18,1,'102','h18r102.jpg','AVAILABLE'),(18,1,'103','h18r103.jpg','AVAILABLE'),
(18,2,'201','h18r201.jpg','AVAILABLE'),(18,2,'202','h18r202.jpg','AVAILABLE'),(18,2,'203','h18r203.jpg','AVAILABLE'),
(18,3,'301','h18r301.jpg','AVAILABLE'),(18,3,'302','h18r302.jpg','AVAILABLE'),(18,3,'303','h18r303.jpg','AVAILABLE'),

-- hotel 19 --
(19,1,'101','h19r101.jpg','AVAILABLE'),(19,1,'102','h19r102.jpg','AVAILABLE'),(19,1,'103','h19r103.jpg','AVAILABLE'),
(19,2,'201','h19r201.jpg','AVAILABLE'),(19,2,'202','h19r202.jpg','AVAILABLE'),(19,2,'203','h19r203.jpg','AVAILABLE'),
(19,3,'301','h19r301.jpg','AVAILABLE'),(19,3,'302','h19r302.jpg','AVAILABLE'),(19,3,'303','h19r303.jpg','AVAILABLE'),

-- hotel 20 --
(20,1,'101','h20r101.jpg','AVAILABLE'),(20,1,'102','h20r102.jpg','AVAILABLE'),(20,1,'103','h20r103.jpg','AVAILABLE'),
(20,2,'201','h20r201.jpg','AVAILABLE'),(20,2,'202','h20r202.jpg','AVAILABLE'),(20,2,'203','h20r203.jpg','AVAILABLE'),
(20,3,'301','h20r301.jpg','AVAILABLE'),(20,3,'302','h20r302.jpg','AVAILABLE'),(20,3,'303','h20r303.jpg','AVAILABLE'),

-- hotel 21 --
(21,1,'101','h21r101.jpg','AVAILABLE'),(21,1,'102','h21r102.jpg','AVAILABLE'),(21,1,'103','h21r103.jpg','AVAILABLE'),
(21,2,'201','h21r201.jpg','AVAILABLE'),(21,2,'202','h21r202.jpg','AVAILABLE'),(21,2,'203','h21r203.jpg','AVAILABLE'),
(21,3,'301','h21r301.jpg','AVAILABLE'),(21,3,'302','h21r302.jpg','AVAILABLE'),(21,3,'303','h21r303.jpg','AVAILABLE'),

-- hotel 22 --
(22,1,'101','h22r101.jpg','AVAILABLE'),(22,1,'102','h22r102.jpg','AVAILABLE'),(22,1,'103','h22r103.jpg','AVAILABLE'),
(22,2,'201','h22r201.jpg','AVAILABLE'),(22,2,'202','h22r202.jpg','AVAILABLE'),(22,2,'203','h22r203.jpg','AVAILABLE'),
(22,3,'301','h22r301.jpg','AVAILABLE'),(22,3,'302','h22r302.jpg','AVAILABLE'),(22,3,'303','h22r303.jpg','AVAILABLE'),

-- hotel 23 --
(23,1,'101','h23r101.jpg','AVAILABLE'),(23,1,'102','h23r102.jpg','AVAILABLE'),(23,1,'103','h23r103.jpg','AVAILABLE'),
(23,2,'201','h23r201.jpg','AVAILABLE'),(23,2,'202','h23r202.jpg','AVAILABLE'),(23,2,'203','h23r203.jpg','AVAILABLE'),
(23,3,'301','h23r301.jpg','AVAILABLE'),(23,3,'302','h23r302.jpg','AVAILABLE'),(23,3,'303','h23r303.jpg','AVAILABLE'),

-- hotel 24 --
(24,1,'101','h24r101.jpg','AVAILABLE'),(24,1,'102','h24r102.jpg','AVAILABLE'),(24,1,'103','h24r103.jpg','AVAILABLE'),
(24,2,'201','h24r201.jpg','AVAILABLE'),(24,2,'202','h24r202.jpg','AVAILABLE'),(24,2,'203','h24r203.jpg','AVAILABLE'),
(24,3,'301','h24r301.jpg','AVAILABLE'),(24,3,'302','h24r302.jpg','AVAILABLE'),(24,3,'303','h24r303.jpg','AVAILABLE'),

-- hotel 25 --
(25,1,'101','h25r101.jpg','AVAILABLE'),(25,1,'102','h25r102.jpg','AVAILABLE'),(25,1,'103','h25r103.jpg','AVAILABLE'),
(25,2,'201','h25r201.jpg','AVAILABLE'),(25,2,'202','h25r202.jpg','AVAILABLE'),(25,2,'203','h25r203.jpg','AVAILABLE'),
(25,3,'301','h25r301.jpg','AVAILABLE'),(25,3,'302','h25r302.jpg','AVAILABLE'),(25,3,'303','h25r303.jpg','AVAILABLE'),
-- hotel 26 --
(26,1,'101','h26r101.jpg','AVAILABLE'),(26,1,'102','h26r102.jpg','AVAILABLE'),(26,1,'103','h26r103.jpg','AVAILABLE'),
(26,2,'201','h26r201.jpg','AVAILABLE'),(26,2,'202','h26r202.jpg','AVAILABLE'),(26,2,'203','h26r203.jpg','AVAILABLE'),
(26,3,'301','h26r301.jpg','AVAILABLE'),(26,3,'302','h26r302.jpg','AVAILABLE'),(26,3,'303','h26r303.jpg','AVAILABLE'),

-- hotel 27 --
(27,1,'101','h27r101.jpg','AVAILABLE'),(27,1,'102','h27r102.jpg','AVAILABLE'),(27,1,'103','h27r103.jpg','AVAILABLE'),
(27,2,'201','h27r201.jpg','AVAILABLE'),(27,2,'202','h27r202.jpg','AVAILABLE'),(27,2,'203','h27r203.jpg','AVAILABLE'),
(27,3,'301','h27r301.jpg','AVAILABLE'),(27,3,'302','h27r302.jpg','AVAILABLE'),(27,3,'303','h27r303.jpg','AVAILABLE'),

-- hotel 28 --
(28,1,'101','h28r101.jpg','AVAILABLE'),(28,1,'102','h28r102.jpg','AVAILABLE'),(28,1,'103','h28r103.jpg','AVAILABLE'),
(28,2,'201','h28r201.jpg','AVAILABLE'),(28,2,'202','h28r202.jpg','AVAILABLE'),(28,2,'203','h28r203.jpg','AVAILABLE'),
(28,3,'301','h28r301.jpg','AVAILABLE'),(28,3,'302','h28r302.jpg','AVAILABLE'),(28,3,'303','h28r303.jpg','AVAILABLE'),

-- hotel 29 --
(29,1,'101','h29r101.jpg','AVAILABLE'),(29,1,'102','h29r102.jpg','AVAILABLE'),(29,1,'103','h29r103.jpg','AVAILABLE'),
(29,2,'201','h29r201.jpg','AVAILABLE'),(29,2,'202','h29r202.jpg','AVAILABLE'),(29,2,'203','h29r203.jpg','AVAILABLE'),
(29,3,'301','h29r301.jpg','AVAILABLE'),(29,3,'302','h29r302.jpg','AVAILABLE'),(29,3,'303','h29r303.jpg','AVAILABLE'),

-- hotel 30 --
(30,1,'101','h30r101.jpg','AVAILABLE'),(30,1,'102','h30r102.jpg','AVAILABLE'),(30,1,'103','h30r103.jpg','AVAILABLE'),
(30,2,'201','h30r201.jpg','AVAILABLE'),(30,2,'202','h30r202.jpg','AVAILABLE'),(30,2,'203','h30r203.jpg','AVAILABLE'),
(30,3,'301','h30r301.jpg','AVAILABLE'),(30,3,'302','h30r302.jpg','AVAILABLE'),(30,3,'303','h30r303.jpg','AVAILABLE'),

-- hotel 31 --
(31,1,'101','h31r101.jpg','AVAILABLE'),(31,1,'102','h31r102.jpg','AVAILABLE'),(31,1,'103','h31r103.jpg','AVAILABLE'),
(31,2,'201','h31r201.jpg','AVAILABLE'),(31,2,'202','h31r202.jpg','AVAILABLE'),(31,2,'203','h31r203.jpg','AVAILABLE'),
(31,3,'301','h31r301.jpg','AVAILABLE'),(31,3,'302','h31r302.jpg','AVAILABLE'),(31,3,'303','h31r303.jpg','AVAILABLE'),

-- hotel 32 --
(32,1,'101','h32r101.jpg','AVAILABLE'),(32,1,'102','h32r102.jpg','AVAILABLE'),(32,1,'103','h32r103.jpg','AVAILABLE'),
(32,2,'201','h32r201.jpg','AVAILABLE'),(32,2,'202','h32r202.jpg','AVAILABLE'),(32,2,'203','h32r203.jpg','AVAILABLE'),
(32,3,'301','h32r301.jpg','AVAILABLE'),(32,3,'302','h32r302.jpg','AVAILABLE'),(32,3,'303','h32r303.jpg','AVAILABLE'),

-- hotel 33 --
(33,1,'101','h33r101.jpg','AVAILABLE'),(33,1,'102','h33r102.jpg','AVAILABLE'),(33,1,'103','h33r103.jpg','AVAILABLE'),
(33,2,'201','h33r201.jpg','AVAILABLE'),(33,2,'202','h33r202.jpg','AVAILABLE'),(33,2,'203','h33r203.jpg','AVAILABLE'),
(33,3,'301','h33r301.jpg','AVAILABLE'),(33,3,'302','h33r302.jpg','AVAILABLE'),(33,3,'303','h33r303.jpg','AVAILABLE'),

-- hotel 34 --
(34,1,'101','h34r101.jpg','AVAILABLE'),(34,1,'102','h34r102.jpg','AVAILABLE'),(34,1,'103','h34r103.jpg','AVAILABLE'),
(34,2,'201','h34r201.jpg','AVAILABLE'),(34,2,'202','h34r202.jpg','AVAILABLE'),(34,2,'203','h34r203.jpg','AVAILABLE'),
(34,3,'301','h34r301.jpg','AVAILABLE'),(34,3,'302','h34r302.jpg','AVAILABLE'),(34,3,'303','h34r303.jpg','AVAILABLE'),

-- hotel 35 --
(35,1,'101','h35r101.jpg','AVAILABLE'),(35,1,'102','h35r102.jpg','AVAILABLE'),(35,1,'103','h35r103.jpg','AVAILABLE'),
(35,2,'201','h35r201.jpg','AVAILABLE'),(35,2,'202','h35r202.jpg','AVAILABLE'),(35,2,'203','h35r203.jpg','AVAILABLE'),
(35,3,'301','h35r301.jpg','AVAILABLE'),(35,3,'302','h35r302.jpg','AVAILABLE'),(35,3,'303','h35r303.jpg','AVAILABLE'),
-- hotel 36 --
(36,1,'101','h36r101.jpg','AVAILABLE'),(36,1,'102','h36r102.jpg','AVAILABLE'),(36,1,'103','h36r103.jpg','AVAILABLE'),
(36,2,'201','h36r201.jpg','AVAILABLE'),(36,2,'202','h36r202.jpg','AVAILABLE'),(36,2,'203','h36r203.jpg','AVAILABLE'),
(36,3,'301','h36r301.jpg','AVAILABLE'),(36,3,'302','h36r302.jpg','AVAILABLE'),(36,3,'303','h36r303.jpg','AVAILABLE'),

-- hotel 37 --
(37,1,'101','h37r101.jpg','AVAILABLE'),(37,1,'102','h37r102.jpg','AVAILABLE'),(37,1,'103','h37r103.jpg','AVAILABLE'),
(37,2,'201','h37r201.jpg','AVAILABLE'),(37,2,'202','h37r202.jpg','AVAILABLE'),(37,2,'203','h37r203.jpg','AVAILABLE'),
(37,3,'301','h37r301.jpg','AVAILABLE'),(37,3,'302','h37r302.jpg','AVAILABLE'),(37,3,'303','h37r303.jpg','AVAILABLE'),

-- hotel 38 --
(38,1,'101','h38r101.jpg','AVAILABLE'),(38,1,'102','h38r102.jpg','AVAILABLE'),(38,1,'103','h38r103.jpg','AVAILABLE'),
(38,2,'201','h38r201.jpg','AVAILABLE'),(38,2,'202','h38r202.jpg','AVAILABLE'),(38,2,'203','h38r203.jpg','AVAILABLE'),
(38,3,'301','h38r301.jpg','AVAILABLE'),(38,3,'302','h38r302.jpg','AVAILABLE'),(38,3,'303','h38r303.jpg','AVAILABLE'),

-- hotel 39 --
(39,1,'101','h39r101.jpg','AVAILABLE'),(39,1,'102','h39r102.jpg','AVAILABLE'),(39,1,'103','h39r103.jpg','AVAILABLE'),
(39,2,'201','h39r201.jpg','AVAILABLE'),(39,2,'202','h39r202.jpg','AVAILABLE'),(39,2,'203','h39r203.jpg','AVAILABLE'),
(39,3,'301','h39r301.jpg','AVAILABLE'),(39,3,'302','h39r302.jpg','AVAILABLE'),(39,3,'303','h39r303.jpg','AVAILABLE'),

-- hotel 40 --
(40,1,'101','h40r101.jpg','AVAILABLE'),(40,1,'102','h40r102.jpg','AVAILABLE'),(40,1,'103','h40r103.jpg','AVAILABLE'),
(40,2,'201','h40r201.jpg','AVAILABLE'),(40,2,'202','h40r202.jpg','AVAILABLE'),(40,2,'203','h40r203.jpg','AVAILABLE'),
(40,3,'301','h40r301.jpg','AVAILABLE'),(40,3,'302','h40r302.jpg','AVAILABLE'),(40,3,'303','h40r303.jpg','AVAILABLE'),

-- hotel 41 --
(41,1,'101','h41r101.jpg','AVAILABLE'),(41,1,'102','h41r102.jpg','AVAILABLE'),(41,1,'103','h41r103.jpg','AVAILABLE'),
(41,2,'201','h41r201.jpg','AVAILABLE'),(41,2,'202','h41r202.jpg','AVAILABLE'),(41,2,'203','h41r203.jpg','AVAILABLE'),
(41,3,'301','h41r301.jpg','AVAILABLE'),(41,3,'302','h41r302.jpg','AVAILABLE'),(41,3,'303','h41r303.jpg','AVAILABLE'),

-- hotel 42 --
(42,1,'101','h42r101.jpg','AVAILABLE'),(42,1,'102','h42r102.jpg','AVAILABLE'),(42,1,'103','h42r103.jpg','AVAILABLE'),
(42,2,'201','h42r201.jpg','AVAILABLE'),(42,2,'202','h42r202.jpg','AVAILABLE'),(42,2,'203','h42r203.jpg','AVAILABLE'),
(42,3,'301','h42r301.jpg','AVAILABLE'),(42,3,'302','h42r302.jpg','AVAILABLE'),(42,3,'303','h42r303.jpg','AVAILABLE'),

-- hotel 43 --
(43,1,'101','h43r101.jpg','AVAILABLE'),(43,1,'102','h43r102.jpg','AVAILABLE'),(43,1,'103','h43r103.jpg','AVAILABLE'),
(43,2,'201','h43r201.jpg','AVAILABLE'),(43,2,'202','h43r202.jpg','AVAILABLE'),(43,2,'203','h43r203.jpg','AVAILABLE'),
(43,3,'301','h43r301.jpg','AVAILABLE'),(43,3,'302','h43r302.jpg','AVAILABLE'),(43,3,'303','h43r303.jpg','AVAILABLE'),

-- hotel 44 --
(44,1,'101','h44r101.jpg','AVAILABLE'),(44,1,'102','h44r102.jpg','AVAILABLE'),(44,1,'103','h44r103.jpg','AVAILABLE'),
(44,2,'201','h44r201.jpg','AVAILABLE'),(44,2,'202','h44r202.jpg','AVAILABLE'),(44,2,'203','h44r203.jpg','AVAILABLE'),
(44,3,'301','h44r301.jpg','AVAILABLE'),(44,3,'302','h44r302.jpg','AVAILABLE'),(44,3,'303','h44r303.jpg','AVAILABLE'),

-- hotel 45 --
(45,1,'101','h45r101.jpg','AVAILABLE'),(45,1,'102','h45r102.jpg','AVAILABLE'),(45,1,'103','h45r103.jpg','AVAILABLE'),
(45,2,'201','h45r201.jpg','AVAILABLE'),(45,2,'202','h45r202.jpg','AVAILABLE'),(45,2,'203','h45r203.jpg','AVAILABLE'),
(45,3,'301','h45r301.jpg','AVAILABLE'),(45,3,'302','h45r302.jpg','AVAILABLE'),(45,3,'303','h45r303.jpg','AVAILABLE'),
-- hotel 46 --
(46,1,'101','h46r101.jpg','AVAILABLE'),(46,1,'102','h46r102.jpg','AVAILABLE'),(46,1,'103','h46r103.jpg','AVAILABLE'),
(46,2,'201','h46r201.jpg','AVAILABLE'),(46,2,'202','h46r202.jpg','AVAILABLE'),(46,2,'203','h46r203.jpg','AVAILABLE'),
(46,3,'301','h46r301.jpg','AVAILABLE'),(46,3,'302','h46r302.jpg','AVAILABLE'),(46,3,'303','h46r303.jpg','AVAILABLE'),

-- hotel 47 --
(47,1,'101','h47r101.jpg','AVAILABLE'),(47,1,'102','h47r102.jpg','AVAILABLE'),(47,1,'103','h47r103.jpg','AVAILABLE'),
(47,2,'201','h47r201.jpg','AVAILABLE'),(47,2,'202','h47r202.jpg','AVAILABLE'),(47,2,'203','h47r203.jpg','AVAILABLE'),
(47,3,'301','h47r301.jpg','AVAILABLE'),(47,3,'302','h47r302.jpg','AVAILABLE'),(47,3,'303','h47r303.jpg','AVAILABLE'),

-- hotel 48 --
(48,1,'101','h48r101.jpg','AVAILABLE'),(48,1,'102','h48r102.jpg','AVAILABLE'),(48,1,'103','h48r103.jpg','AVAILABLE'),
(48,2,'201','h48r201.jpg','AVAILABLE'),(48,2,'202','h48r202.jpg','AVAILABLE'),(48,2,'203','h48r203.jpg','AVAILABLE'),
(48,3,'301','h48r301.jpg','AVAILABLE'),(48,3,'302','h48r302.jpg','AVAILABLE'),(48,3,'303','h48r303.jpg','AVAILABLE'),

-- hotel 49 --
(49,1,'101','h49r101.jpg','AVAILABLE'),(49,1,'102','h49r102.jpg','AVAILABLE'),(49,1,'103','h49r103.jpg','AVAILABLE'),
(49,2,'201','h49r201.jpg','AVAILABLE'),(49,2,'202','h49r202.jpg','AVAILABLE'),(49,2,'203','h49r203.jpg','AVAILABLE'),
(49,3,'301','h49r301.jpg','AVAILABLE'),(49,3,'302','h49r302.jpg','AVAILABLE'),(49,3,'303','h49r303.jpg','AVAILABLE'),

-- hotel 50 --
(50,1,'101','h50r101.jpg','AVAILABLE'),(50,1,'102','h50r102.jpg','AVAILABLE'),(50,1,'103','h50r103.jpg','AVAILABLE'),
(50,2,'201','h50r201.jpg','AVAILABLE'),(50,2,'202','h50r202.jpg','AVAILABLE'),(50,2,'203','h50r203.jpg','AVAILABLE'),
(50,3,'301','h50r301.jpg','AVAILABLE'),(50,3,'302','h50r302.jpg','AVAILABLE'),(50,3,'303','h50r303.jpg','AVAILABLE'),

-- hotel 51 --
(51,1,'101','h51r101.jpg','AVAILABLE'),(51,1,'102','h51r102.jpg','AVAILABLE'),(51,1,'103','h51r103.jpg','AVAILABLE'),
(51,2,'201','h51r201.jpg','AVAILABLE'),(51,2,'202','h51r202.jpg','AVAILABLE'),(51,2,'203','h51r203.jpg','AVAILABLE'),
(51,3,'301','h51r301.jpg','AVAILABLE'),(51,3,'302','h51r302.jpg','AVAILABLE'),(51,3,'303','h51r303.jpg','AVAILABLE'),

-- hotel 52 --
(52,1,'101','h52r101.jpg','AVAILABLE'),(52,1,'102','h52r102.jpg','AVAILABLE'),(52,1,'103','h52r103.jpg','AVAILABLE'),
(52,2,'201','h52r201.jpg','AVAILABLE'),(52,2,'202','h52r202.jpg','AVAILABLE'),(52,2,'203','h52r203.jpg','AVAILABLE'),
(52,3,'301','h52r301.jpg','AVAILABLE'),(52,3,'302','h52r302.jpg','AVAILABLE'),(52,3,'303','h52r303.jpg','AVAILABLE'),

-- hotel 53 --
(53,1,'101','h53r101.jpg','AVAILABLE'),(53,1,'102','h53r102.jpg','AVAILABLE'),(53,1,'103','h53r103.jpg','AVAILABLE'),
(53,2,'201','h53r201.jpg','AVAILABLE'),(53,2,'202','h53r202.jpg','AVAILABLE'),(53,2,'203','h53r203.jpg','AVAILABLE'),
(53,3,'301','h53r301.jpg','AVAILABLE'),(53,3,'302','h53r302.jpg','AVAILABLE'),(53,3,'303','h53r303.jpg','AVAILABLE'),

-- hotel 54 --
(54,1,'101','h54r101.jpg','AVAILABLE'),(54,1,'102','h54r102.jpg','AVAILABLE'),(54,1,'103','h54r103.jpg','AVAILABLE'),
(54,2,'201','h54r201.jpg','AVAILABLE'),(54,2,'202','h54r202.jpg','AVAILABLE'),(54,2,'203','h54r203.jpg','AVAILABLE'),
(54,3,'301','h54r301.jpg','AVAILABLE'),(54,3,'302','h54r302.jpg','AVAILABLE'),(54,3,'303','h54r303.jpg','AVAILABLE'),

-- hotel 55 --
(55,1,'101','h55r101.jpg','AVAILABLE'),(55,1,'102','h55r102.jpg','AVAILABLE'),(55,1,'103','h55r103.jpg','AVAILABLE'),
(55,2,'201','h55r201.jpg','AVAILABLE'),(55,2,'202','h55r202.jpg','AVAILABLE'),(55,2,'203','h55r203.jpg','AVAILABLE'),
(55,3,'301','h55r301.jpg','AVAILABLE'),(55,3,'302','h55r302.jpg','AVAILABLE'),(55,3,'303','h55r303.jpg','AVAILABLE'),
-- hotel 56 --
(56,1,'101','h56r101.jpg','AVAILABLE'),(56,1,'102','h56r102.jpg','AVAILABLE'),(56,1,'103','h56r103.jpg','AVAILABLE'),
(56,2,'201','h56r201.jpg','AVAILABLE'),(56,2,'202','h56r202.jpg','AVAILABLE'),(56,2,'203','h56r203.jpg','AVAILABLE'),
(56,3,'301','h56r301.jpg','AVAILABLE'),(56,3,'302','h56r302.jpg','AVAILABLE'),(56,3,'303','h56r303.jpg','AVAILABLE'),

-- hotel 57 --
(57,1,'101','h57r101.jpg','AVAILABLE'),(57,1,'102','h57r102.jpg','AVAILABLE'),(57,1,'103','h57r103.jpg','AVAILABLE'),
(57,2,'201','h57r201.jpg','AVAILABLE'),(57,2,'202','h57r202.jpg','AVAILABLE'),(57,2,'203','h57r203.jpg','AVAILABLE'),
(57,3,'301','h57r301.jpg','AVAILABLE'),(57,3,'302','h57r302.jpg','AVAILABLE'),(57,3,'303','h57r303.jpg','AVAILABLE'),

-- hotel 58 --
(58,1,'101','h58r101.jpg','AVAILABLE'),(58,1,'102','h58r102.jpg','AVAILABLE'),(58,1,'103','h58r103.jpg','AVAILABLE'),
(58,2,'201','h58r201.jpg','AVAILABLE'),(58,2,'202','h58r202.jpg','AVAILABLE'),(58,2,'203','h58r203.jpg','AVAILABLE'),
(58,3,'301','h58r301.jpg','AVAILABLE'),(58,3,'302','h58r302.jpg','AVAILABLE'),(58,3,'303','h58r303.jpg','AVAILABLE'),

-- hotel 59 --
(59,1,'101','h59r101.jpg','AVAILABLE'),(59,1,'102','h59r102.jpg','AVAILABLE'),(59,1,'103','h59r103.jpg','AVAILABLE'),
(59,2,'201','h59r201.jpg','AVAILABLE'),(59,2,'202','h59r202.jpg','AVAILABLE'),(59,2,'203','h59r203.jpg','AVAILABLE'),
(59,3,'301','h59r301.jpg','AVAILABLE'),(59,3,'302','h59r302.jpg','AVAILABLE'),(59,3,'303','h59r303.jpg','AVAILABLE'),

-- hotel 60 --
(60,1,'101','h60r101.jpg','AVAILABLE'),(60,1,'102','h60r102.jpg','AVAILABLE'),(60,1,'103','h60r103.jpg','AVAILABLE'),
(60,2,'201','h60r201.jpg','AVAILABLE'),(60,2,'202','h60r202.jpg','AVAILABLE'),(60,2,'203','h60r203.jpg','AVAILABLE'),
(60,3,'301','h60r301.jpg','AVAILABLE'),(60,3,'302','h60r302.jpg','AVAILABLE'),(60,3,'303','h60r303.jpg','AVAILABLE'),

-- hotel 61 --
(61,1,'101','h61r101.jpg','AVAILABLE'),(61,1,'102','h61r102.jpg','AVAILABLE'),(61,1,'103','h61r103.jpg','AVAILABLE'),
(61,2,'201','h61r201.jpg','AVAILABLE'),(61,2,'202','h61r202.jpg','AVAILABLE'),(61,2,'203','h61r203.jpg','AVAILABLE'),
(61,3,'301','h61r301.jpg','AVAILABLE'),(61,3,'302','h61r302.jpg','AVAILABLE'),(61,3,'303','h61r303.jpg','AVAILABLE'),

-- hotel 62 --
(62,1,'101','h62r101.jpg','AVAILABLE'),(62,1,'102','h62r102.jpg','AVAILABLE'),(62,1,'103','h62r103.jpg','AVAILABLE'),
(62,2,'201','h62r201.jpg','AVAILABLE'),(62,2,'202','h62r202.jpg','AVAILABLE'),(62,2,'203','h62r203.jpg','AVAILABLE'),
(62,3,'301','h62r301.jpg','AVAILABLE'),(62,3,'302','h62r302.jpg','AVAILABLE'),(62,3,'303','h62r303.jpg','AVAILABLE'),

-- hotel 63 --
(63,1,'101','h63r101.jpg','AVAILABLE'),(63,1,'102','h63r102.jpg','AVAILABLE'),(63,1,'103','h63r103.jpg','AVAILABLE'),
(63,2,'201','h63r201.jpg','AVAILABLE'),(63,2,'202','h63r202.jpg','AVAILABLE'),(63,2,'203','h63r203.jpg','AVAILABLE'),
(63,3,'301','h63r301.jpg','AVAILABLE'),(63,3,'302','h63r302.jpg','AVAILABLE'),(63,3,'303','h63r303.jpg','AVAILABLE'),

-- hotel 64 --
(64,1,'101','h64r101.jpg','AVAILABLE'),(64,1,'102','h64r102.jpg','AVAILABLE'),(64,1,'103','h64r103.jpg','AVAILABLE'),
(64,2,'201','h64r201.jpg','AVAILABLE'),(64,2,'202','h64r202.jpg','AVAILABLE'),(64,2,'203','h64r203.jpg','AVAILABLE'),
(64,3,'301','h64r301.jpg','AVAILABLE'),(64,3,'302','h64r302.jpg','AVAILABLE'),(64,3,'303','h64r303.jpg','AVAILABLE'),

-- hotel 65 --
(65,1,'101','h65r101.jpg','AVAILABLE'),(65,1,'102','h65r102.jpg','AVAILABLE'),(65,1,'103','h65r103.jpg','AVAILABLE'),
(65,2,'201','h65r201.jpg','AVAILABLE'),(65,2,'202','h65r202.jpg','AVAILABLE'),(65,2,'203','h65r203.jpg','AVAILABLE'),
(65,3,'301','h65r301.jpg','AVAILABLE'),(65,3,'302','h65r302.jpg','AVAILABLE'),(65,3,'303','h65r303.jpg','AVAILABLE'),

-- hotel 66 --
(66,1,'101','h66r101.jpg','AVAILABLE'),(66,1,'102','h66r102.jpg','AVAILABLE'),(66,1,'103','h66r103.jpg','AVAILABLE'),
(66,2,'201','h66r201.jpg','AVAILABLE'),(66,2,'202','h66r202.jpg','AVAILABLE'),(66,2,'203','h66r203.jpg','AVAILABLE'),
(66,3,'301','h66r301.jpg','AVAILABLE'),(66,3,'302','h66r302.jpg','AVAILABLE'),(66,3,'303','h66r303.jpg','AVAILABLE'),

-- hotel 67 --
(67,1,'101','h67r101.jpg','AVAILABLE'),(67,1,'102','h67r102.jpg','AVAILABLE'),(67,1,'103','h67r103.jpg','AVAILABLE'),
(67,2,'201','h67r201.jpg','AVAILABLE'),(67,2,'202','h67r202.jpg','AVAILABLE'),(67,2,'203','h67r203.jpg','AVAILABLE'),
(67,3,'301','h67r301.jpg','AVAILABLE'),(67,3,'302','h67r302.jpg','AVAILABLE'),(67,3,'303','h67r303.jpg','AVAILABLE'),

-- hotel 68 --
(68,1,'101','h68r101.jpg','AVAILABLE'),(68,1,'102','h68r102.jpg','AVAILABLE'),(68,1,'103','h68r103.jpg','AVAILABLE'),
(68,2,'201','h68r201.jpg','AVAILABLE'),(68,2,'202','h68r202.jpg','AVAILABLE'),(68,2,'203','h68r203.jpg','AVAILABLE'),
(68,3,'301','h68r301.jpg','AVAILABLE'),(68,3,'302','h68r302.jpg','AVAILABLE'),(68,3,'303','h68r303.jpg','AVAILABLE'),

-- hotel 69 --
(69,1,'101','h69r101.jpg','AVAILABLE'),(69,1,'102','h69r102.jpg','AVAILABLE'),(69,1,'103','h69r103.jpg','AVAILABLE'),
(69,2,'201','h69r201.jpg','AVAILABLE'),(69,2,'202','h69r202.jpg','AVAILABLE'),(69,2,'203','h69r203.jpg','AVAILABLE'),
(69,3,'301','h69r301.jpg','AVAILABLE'),(69,3,'302','h69r302.jpg','AVAILABLE'),(69,3,'303','h69r303.jpg','AVAILABLE'),

-- hotel 70 --
(70,1,'101','h70r101.jpg','AVAILABLE'),(70,1,'102','h70r102.jpg','AVAILABLE'),(70,1,'103','h70r103.jpg','AVAILABLE'),
(70,2,'201','h70r201.jpg','AVAILABLE'),(70,2,'202','h70r202.jpg','AVAILABLE'),(70,2,'203','h70r203.jpg','AVAILABLE'),
(70,3,'301','h70r301.jpg','AVAILABLE'),(70,3,'302','h70r302.jpg','AVAILABLE'),(70,3,'303','h70r303.jpg','AVAILABLE'),

-- hotel 71 --
(71,1,'101','h71r101.jpg','AVAILABLE'),(71,1,'102','h71r102.jpg','AVAILABLE'),(71,1,'103','h71r103.jpg','AVAILABLE'),
(71,2,'201','h71r201.jpg','AVAILABLE'),(71,2,'202','h71r202.jpg','AVAILABLE'),(71,2,'203','h71r203.jpg','AVAILABLE'),
(71,3,'301','h71r301.jpg','AVAILABLE'),(71,3,'302','h71r302.jpg','AVAILABLE'),(71,3,'303','h71r303.jpg','AVAILABLE'),

-- hotel 72 --
(72,1,'101','h72r101.jpg','AVAILABLE'),(72,1,'102','h72r102.jpg','AVAILABLE'),(72,1,'103','h72r103.jpg','AVAILABLE'),
(72,2,'201','h72r201.jpg','AVAILABLE'),(72,2,'202','h72r202.jpg','AVAILABLE'),(72,2,'203','h72r203.jpg','AVAILABLE'),
(72,3,'301','h72r301.jpg','AVAILABLE'),(72,3,'302','h72r302.jpg','AVAILABLE'),(72,3,'303','h72r303.jpg','AVAILABLE'),

-- hotel 73 --
(73,1,'101','h73r101.jpg','AVAILABLE'),(73,1,'102','h73r102.jpg','AVAILABLE'),(73,1,'103','h73r103.jpg','AVAILABLE'),
(73,2,'201','h73r201.jpg','AVAILABLE'),(73,2,'202','h73r202.jpg','AVAILABLE'),(73,2,'203','h73r203.jpg','AVAILABLE'),
(73,3,'301','h73r301.jpg','AVAILABLE'),(73,3,'302','h73r302.jpg','AVAILABLE'),(73,3,'303','h73r303.jpg','AVAILABLE'),

-- hotel 74 --
(74,1,'101','h74r101.jpg','AVAILABLE'),(74,1,'102','h74r102.jpg','AVAILABLE'),(74,1,'103','h74r103.jpg','AVAILABLE'),
(74,2,'201','h74r201.jpg','AVAILABLE'),(74,2,'202','h74r202.jpg','AVAILABLE'),(74,2,'203','h74r203.jpg','AVAILABLE'),
(74,3,'301','h74r301.jpg','AVAILABLE'),(74,3,'302','h74r302.jpg','AVAILABLE'),(74,3,'303','h74r303.jpg','AVAILABLE'),

-- hotel 75 --
(75,1,'101','h75r101.jpg','AVAILABLE'),(75,1,'102','h75r102.jpg','AVAILABLE'),(75,1,'103','h75r103.jpg','AVAILABLE'),
(75,2,'201','h75r201.jpg','AVAILABLE'),(75,2,'202','h75r202.jpg','AVAILABLE'),(75,2,'203','h75r203.jpg','AVAILABLE'),
(75,3,'301','h75r301.jpg','AVAILABLE'),(75,3,'302','h75r302.jpg','AVAILABLE'),(75,3,'303','h75r303.jpg','AVAILABLE'),
-- hotel 76 --
(76,1,'101','h76r101.jpg','AVAILABLE'),(76,1,'102','h76r102.jpg','AVAILABLE'),(76,1,'103','h76r103.jpg','AVAILABLE'),
(76,2,'201','h76r201.jpg','AVAILABLE'),(76,2,'202','h76r202.jpg','AVAILABLE'),(76,2,'203','h76r203.jpg','AVAILABLE'),
(76,3,'301','h76r301.jpg','AVAILABLE'),(76,3,'302','h76r302.jpg','AVAILABLE'),(76,3,'303','h76r303.jpg','AVAILABLE'),

-- hotel 77 --
(77,1,'101','h77r101.jpg','AVAILABLE'),(77,1,'102','h77r102.jpg','AVAILABLE'),(77,1,'103','h77r103.jpg','AVAILABLE'),
(77,2,'201','h77r201.jpg','AVAILABLE'),(77,2,'202','h77r202.jpg','AVAILABLE'),(77,2,'203','h77r203.jpg','AVAILABLE'),
(77,3,'301','h77r301.jpg','AVAILABLE'),(77,3,'302','h77r302.jpg','AVAILABLE'),(77,3,'303','h77r303.jpg','AVAILABLE'),

-- hotel 78 --
(78,1,'101','h78r101.jpg','AVAILABLE'),(78,1,'102','h78r102.jpg','AVAILABLE'),(78,1,'103','h78r103.jpg','AVAILABLE'),
(78,2,'201','h78r201.jpg','AVAILABLE'),(78,2,'202','h78r202.jpg','AVAILABLE'),(78,2,'203','h78r203.jpg','AVAILABLE'),
(78,3,'301','h78r301.jpg','AVAILABLE'),(78,3,'302','h78r302.jpg','AVAILABLE'),(78,3,'303','h78r303.jpg','AVAILABLE');



/* =========================
   SERVICES
========================= */

INSERT INTO Services(name,price,description) VALUES
(N'Mini Bar',50000,N'Nước/đồ ăn nhẹ'),
(N'Giặt ủi',30000,N'Dịch vụ giặt'),
(N'Đưa đón sân bay',200000,N'Xe đưa đón');

/* =========================
   BOOKING TEST
========================= */

INSERT INTO Bookings(CustomerID,RoomID,check_in,check_out,status)
VALUES 
(1, 1, '2026-03-10', '2026-03-12', 'BOOKED'),
(1, 2, '2026-03-10', '2026-03-12', 'BOOKED'),
(1, 3, '2026-03-10', '2026-03-12', 'BOOKED');

INSERT INTO Booking_Services(BookingID,ServiceID,quantity,total_price)
VALUES (1,1,2,100000);

INSERT INTO Payments(BookingID,amount,payment_method,payment_status,payment_date)
VALUES
(1,1000000,'CASH','PAID',GETDATE()),
(2,1000000,'BANK_TRANSFER','PAID',GETDATE()),
(3,800000,'CASH','PAID',GETDATE());
SELECT 
b.BookingID,
b.CustomerID,
p.payment_method,
p.payment_status
FROM Bookings b
LEFT JOIN Payments p ON b.BookingID = p.BookingID;
UPDATE Entertainment
SET image_url = 'vinwondersnhatrang.jpg'
WHERE EntertainmentID = 1;

UPDATE Entertainment
SET image_url = 'suoinuocnongnhatrang.jpg'
WHERE EntertainmentID = 2;

UPDATE Entertainment
SET image_url = 'banahill.jpg'
WHERE EntertainmentID = 3;
GO
	-- Thêm cột payment_status vào TicketBookings
ALTER TABLE TicketBookings
ADD payment_status NVARCHAR(20) NOT NULL DEFAULT 'UNPAID';

-- Cập nhật các vé CONFIRMED hiện có → PAID
UPDATE TicketBookings SET payment_status = 'PAID' WHERE status = 'CONFIRMED';

SELECT * FROM Rooms;
SELECT*FROM [dbo].[Room_types];
SELECT * FROM Destinations;
SELECT * FROM Hotels;
SELECT * FROM Entertainment;
SELECT * FROM [dbo].[TicketBookings];
SELECT * FROM Customers;
SELECT * FROM Users;
SELECT * FROM Customers;
SELECT * FROM [dbo].[Payments];
SELECT * FROM Bookings;
SELECT * FROM Payments;
SELECT * FROM dbo.SupportRequests;
SELECT * FROM dbo.SupportReplies;



-- Xem entertainment bị duplicate
SELECT name, COUNT(*) as cnt FROM Entertainment GROUP BY name HAVING COUNT(*) > 1;


SELECT r.RoomID, r.HotelID, r.RoomTypeID, r.room_number, r.status,
       rt.name AS roomTypeName, rt.capacity, rt.price AS price
FROM Rooms r
JOIN Room_types rt ON r.RoomTypeID = rt.RoomTypeID
WHERE r.HotelID = 2 AND r.status = 'AVAILABLE'
SELECT DISTINCT DestinationID FROM Entertainment;
SELECT EntertainmentID, name FROM Entertainment

