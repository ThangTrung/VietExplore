-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 12, 2026 lúc 06:10 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `vietexplore`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(6, 'Ẩm thực'),
(1, 'Biển và đảo'),
(3, 'Di tích lịch sử'),
(5, 'Khu vui chơi'),
(2, 'Thiên nhiên'),
(4, 'Văn hóa và kiến trúc');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `places`
--

CREATE TABLE `places` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `province` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `places`
--

INSERT INTO `places` (`id`, `user_id`, `category_id`, `name`, `province`, `address`, `description`, `image_url`, `created_at`) VALUES
(1, 3, 1, 'Bãi biển Mỹ Khê', 'Đà Nẵng', 'Phước Mỹ, quận Sơn Trà (*ADMIN SỬA BÀI ĐĂNG*)', 'Bãi biển nổi tiếng với cát trắng mịn, nước trong xanh, từng được tạp chí quốc tế bình chọn là một trong những bãi biển đẹp nhất hành tinh.', 'https://plus.unsplash.com/premium_photo-1694475416337-6e68c11d7797?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(2, 4, 1, 'Đảo Lý Sơn', 'Quảng Ngãi', 'Huyện đảo Lý Sơn', 'Hòn đảo núi lửa với cánh đồng tỏi, hang Câu, cổng Tò Vò và những bãi biển hoang sơ, thích hợp cho chuyến nghỉ dưỡng yên bình.', 'https://images.unsplash.com/photo-1633073985249-b2d67bdf6b7d?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(3, 5, 1, 'Vịnh Hạ Long', 'Quảng Ninh', 'Thành phố Hạ Long', 'Di sản thiên nhiên thế giới với hàng nghìn đảo đá vôi nhấp nhô trên mặt nước xanh ngọc, nổi tiếng với các tour du thuyền qua đêm.', 'https://images.unsplash.com/photo-1643029891412-92f9a81a8c16?q=80&w=1486&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(4, 3, 2, 'Vườn quốc gia Phong Nha - Kẻ Bàng', 'Quảng Bình', 'Huyện Bố Trạch', 'Di sản thiên nhiên thế giới có hệ thống hang động đồ sộ như Phong Nha, Thiên Đường, Sơn Đoòng cùng hệ sinh thái rừng nhiệt đới phong phú.', 'https://plus.unsplash.com/premium_photo-1661897264411-9d1915616451?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(5, 4, 2, 'Fansipan', 'Lào Cai', 'Thị xã Sa Pa', 'Đỉnh núi cao nhất Đông Dương (3.143 m), có thể chinh phục bằng đường trekking hoặc đi cáp treo, ngắm biển mây ngoạn mục.', 'https://images.unsplash.com/photo-1733821793652-e650876d9a7a?q=80&w=1333&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(6, 5, 3, 'Cố đô Huế', 'Thừa Thiên Huế', 'Phường Thuận Thành, thành phố Huế', 'Quần thể di tích triều Nguyễn gồm Đại Nội, lăng tẩm các vua và chùa Thiên Mụ, là di sản văn hóa thế giới.', 'assets/images/dai-noi-hue.jpg', '2026-12-11 23:37:32'),
(7, 3, 3, 'Địa đạo Củ Chi', 'TP. Hồ Chí Minh', 'Huyện Củ Chi', 'Hệ thống đường hầm dưới lòng đất dài hàng trăm km trong thời kỳ kháng chiến, nay là di tích lịch sử thu hút đông du khách.', 'https://vcdn1-dulich.vnecdn.net/2026/07/04/DiadaoCuChi121599706842-178318-3327-5450-1783181150.webp?w=0&h=0&q=100&dpr=2&fit=crop&s=6SAkWDayUnlSktElues6Cw', '2026-12-11 23:37:32'),
(8, 4, 4, 'Phố cổ Hội An', 'Quảng Nam', 'Thành phố Hội An', 'Đô thị cổ với những ngôi nhà gỗ, chùa Cầu, đèn lồng rực rỡ về đêm, phản ánh sự giao thoa văn hóa Việt, Hoa, Nhật.', 'https://images.unsplash.com/photo-1656296506976-81e916ca9d74?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(9, 5, 4, 'Văn Miếu - Quốc Tử Giám', 'Hà Nội', '58 Quốc Tử Giám, quận Đống Đa', 'Trường đại học đầu tiên của Việt Nam, nổi bật với kiến trúc truyền thống và khu vườn bia tiến sĩ.', 'https://img.cnt.traveloka.com/tvlk/blog/2022/08/van-mieu-quoc-tu-giam-1.jpg?tr=q-70,c-at_max,w-500,h-250,dpr-2', '2026-12-11 23:37:32'),
(10, 3, 5, 'VinWonders Nha Trang', 'Khánh Hòa', 'Đảo Hòn Tre, thành phố Nha Trang', 'Tổ hợp vui chơi giải trí trên đảo với công viên nước, thủy cung, khu trò chơi và hệ thống cáp treo vượt biển.', 'https://images.unsplash.com/photo-1654930453993-bf69bbb3a00d?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(11, 4, 5, 'Bà Nà Hills', 'Đà Nẵng', 'Xã Hòa Ninh, huyện Hòa Vang', 'Khu du lịch trên đỉnh núi với Cầu Vàng, làng Pháp, công viên Fantasy Park và khí hậu mát mẻ quanh năm.', 'https://images.unsplash.com/photo-1670993077545-bfeeea1e0b5f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D', '2026-12-11 23:37:32'),
(12, 5, 6, 'Phố ẩm thực Hội An', 'Quảng Nam', 'Đường Nguyễn Thái Học, thành phố Hội An', 'Nơi thưởng thức cao lầu, mì Quảng, bánh mì Phượng, cơm gà và nhiều món đặc sản địa phương.', 'https://danangbest.com/uploads/news/cho-dem-hoi-an-3.webp', '2026-12-11 23:37:32');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `role` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `role`) VALUES
(1, 'admin', 'admin123', 'Quản trị viên', 'ADMIN'),
(3, 'user02', '123456', 'Trần Thị Bình', 'USER'),
(4, 'user03', '123456', 'Lê Hoàng Cường', 'USER'),
(5, 'user04', '123456', 'Phạm Thu Dung', 'USER'),
(11, 'tester', '123', 'TESTER', 'USER'),
(15, 'user1000', '123456', 'Phạm Văn A', 'USER');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `places`
--
ALTER TABLE `places`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_places_user` (`user_id`),
  ADD KEY `fk_places_category` (`category_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `places`
--
ALTER TABLE `places`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `places`
--
ALTER TABLE `places`
  ADD CONSTRAINT `fk_places_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `fk_places_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
