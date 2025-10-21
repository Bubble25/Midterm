-- 1. สร้างตาราง 'menu' (แทน 'attraction')
CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ชื่อเมนูเครื่องดื่ม',
  `category` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ประเภท เช่น Coffee, Tea, Soda',
  `price` decimal(10, 2) NOT NULL COMMENT 'ราคา',
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'รายละเอียดเมนูสั้นๆ',
  `coverimage` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'URL รูปภาพ'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. เพิ่มข้อมูลเมนูเครื่องดื่มเริ่มต้น (แทน INSERT INTO `attraction`)
INSERT INTO `menu` (`id`, `name`, `category`, `price`, `description`, `coverimage`) VALUES
(1, 'Latte (Hot)', 'Coffee', 85.00, 'กาแฟนมร้อนยอดนิยม, สกัดช็อตเอสเพรสโซ่เข้มข้น', 'http://example.com/images/1_latte.jpg'),
(2, 'Americano (Iced)', 'Coffee', 70.00, 'อเมริกาโน่เย็นสดชื่น, เมล็ดกาแฟอาราบิก้า 100%', 'http://example.com/images/2_americano.jpg'),
(3, 'Matcha Latte (Iced)', 'Tea', 90.00, 'มัทฉะแท้จากญี่ปุ่น ผสมนมสด หอมหวานกำลังดี', 'http://example.com/images/3_matcha.jpg'),
(4, 'Lemon Soda', 'Soda', 65.00, 'โซดามะนาวซ่าๆ ดับกระหาย', 'http://example.com/images/4_soda.jpg'),
(5, 'Espresso (Hot)', 'Coffee', 60.00, 'เอสเพรสโซ่ช็อตเข้มข้น', 'http://example.com/images/5_espresso.jpg'),
(6, 'Cocoa (Iced)', 'Non-Coffee', 75.00, 'โกโก้เข้มข้น หวานมัน', 'http://example.com/images/6_cocoa.jpg');

-- 3. กำหนด Primary Key (แทน ALTER TABLE `attraction`)
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

-- 4. กำหนด Auto-Increment (แทน ALTER TABLE `attraction` MODIFY)
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;