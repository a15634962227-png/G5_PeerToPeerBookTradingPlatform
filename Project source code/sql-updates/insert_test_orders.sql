-- ================================================
-- 订单报表测试数据生成脚本
-- 功能：生成最近30天的测试订单数据，用于报表展示
-- ================================================

USE spring_boot_secondhand_book;

-- 清空现有订单数据（可选，谨慎使用）
-- TRUNCATE TABLE orders;

-- ================================================
-- 生成最近30天的订单数据
-- ================================================

-- 今天的订单 (10条)
INSERT INTO orders (addtime, orderid, tablename, userid, goodid, goodname, picture, buynumber, price, discountprice, total, discounttotal, type, status, address, tel, consignee, remark, logistics) VALUES
(NOW(), CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 41, 'Book Title 1', 'upload/second_hand_book_shujifengmian1.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', '123 Main St, Auckland', '021234567', 'John Smith', 'Gift wrap please', NULL),
(NOW() - INTERVAL 2 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 42, 'Book Title 2', 'upload/second_hand_book_shujifengmian2.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', '456 Queen St, Auckland', '021234568', 'Mary Johnson', '', NULL),
(NOW() - INTERVAL 4 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 43, 'Book Title 3', 'upload/second_hand_book_shujifengmian3.jpg', 3, 99.9, 90, 299.7, 270, 1, 'Shipped', '789 High St, Wellington', '021234569', 'David Lee', 'Urgent delivery', NULL),
(NOW() - INTERVAL 5 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 44, 'Book Title 4', 'upload/second_hand_book_shujifengmian4.jpg', 1, 99.9, 99.9, 99.9, 99.9, 2, 'Paid', '321 Park Rd, Christchurch', '021234570', 'Sarah Wilson', '', NULL),
(NOW() - INTERVAL 6 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 45, 'Book Title 5', 'upload/second_hand_book_shujifengmian5.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Paid', '654 Beach Rd, Tauranga', '021234571', 'Tom Brown', '', NULL),
(NOW() - INTERVAL 8 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 46, 'Book Title 6', 'upload/second_hand_book_shujifengmian6.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Unpaid', '987 Lake View, Rotorua', '021234572', 'Emma Davis', '', NULL),
(NOW() - INTERVAL 10 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 47, 'Book Title 7', 'upload/second_hand_book_shujifengmian7.jpg', 4, 99.9, 85, 399.6, 340, 1, 'Completed', '147 Hill St, Dunedin', '021234573', 'James Taylor', 'Handle with care', NULL),
(NOW() - INTERVAL 12 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 48, 'Book Title 8', 'upload/second_hand_book_shujifengmian8.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', '258 River Rd, Hamilton', '021234574', 'Lisa Anderson', '', NULL),
(NOW() - INTERVAL 14 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 1677146266648, 'Dawn Blossoms Plucked at Dusk', 'upload/1677146249840.jpg', 1, 22, 22, 22, 22, 1, 'Shipped', '369 Forest Dr, Palmerston North', '021234575', 'Michael White', '', NULL),
(NOW() - INTERVAL 16 HOUR, CONCAT(DATE_FORMAT(NOW(), '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 41, 'Book Title 1', 'upload/second_hand_book_shujifengmian1.jpg', 3, 99.9, 90, 299.7, 270, 1, 'Paid', '741 Mountain View, Queenstown', '021234576', 'Jessica Martin', '', NULL);

-- 昨天的订单 (8条)
INSERT INTO orders (addtime, orderid, tablename, userid, goodid, goodname, picture, buynumber, price, discountprice, total, discounttotal, type, status, address, tel, consignee, remark, logistics) VALUES
(NOW() - INTERVAL 1 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 42, 'Book Title 2', 'upload/second_hand_book_shujifengmian2.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', '852 Valley Rd, Napier', '021234577', 'Chris Garcia', '', NULL),
(NOW() - INTERVAL 1 DAY - INTERVAL 3 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 43, 'Book Title 3', 'upload/second_hand_book_shujifengmian3.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', '963 Coast Rd, Whangarei', '021234578', 'Amanda Martinez', '', NULL),
(NOW() - INTERVAL 1 DAY - INTERVAL 6 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 44, 'Book Title 4', 'upload/second_hand_book_shujifengmian4.jpg', 3, 99.9, 90, 299.7, 270, 2, 'Shipped', '147 Island View, Taupo', '021234579', 'Daniel Robinson', '', NULL),
(NOW() - INTERVAL 1 DAY - INTERVAL 9 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 45, 'Book Title 5', 'upload/second_hand_book_shujifengmian5.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Paid', '258 Garden St, New Plymouth', '021234580', 'Patricia Clark', '', NULL),
(NOW() - INTERVAL 1 DAY - INTERVAL 12 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 46, 'Book Title 6', 'upload/second_hand_book_shujifengmian6.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Paid', '369 Bridge Rd, Wanganui', '021234581', 'Robert Lewis', '', NULL),
(NOW() - INTERVAL 1 DAY - INTERVAL 15 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 47, 'Book Title 7', 'upload/second_hand_book_shujifengmian7.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Unpaid', '741 Sunset Blvd, Gisborne', '021234582', 'Jennifer Walker', '', NULL),
(NOW() - INTERVAL 1 DAY - INTERVAL 18 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 48, 'Book Title 8', 'upload/second_hand_book_shujifengmian8.jpg', 4, 99.9, 85, 399.6, 340, 1, 'Completed', '852 Ocean Dr, Nelson', '021234583', 'Mark Hall', '', NULL),
(NOW() - INTERVAL 1 DAY - INTERVAL 20 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 1 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 1677146266648, 'Dawn Blossoms Plucked at Dusk', 'upload/1677146249840.jpg', 2, 22, 22, 44, 44, 1, 'Completed', '963 Bay View, Invercargill', '021234584', 'Linda Allen', '', NULL);

-- 2天前的订单 (6条)
INSERT INTO orders (addtime, orderid, tablename, userid, goodid, goodname, picture, buynumber, price, discountprice, total, discounttotal, type, status, address, tel, consignee, remark, logistics) VALUES
(NOW() - INTERVAL 2 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 2 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 41, 'Book Title 1', 'upload/second_hand_book_shujifengmian1.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', '147 Park Ave, Blenheim', '021234585', 'Kevin Young', '', NULL),
(NOW() - INTERVAL 2 DAY - INTERVAL 5 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 2 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 42, 'Book Title 2', 'upload/second_hand_book_shujifengmian2.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Shipped', '258 Lake Rd, Masterton', '021234586', 'Nancy King', '', NULL),
(NOW() - INTERVAL 2 DAY - INTERVAL 10 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 2 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 43, 'Book Title 3', 'upload/second_hand_book_shujifengmian3.jpg', 3, 99.9, 90, 299.7, 270, 2, 'Paid', '369 River St, Timaru', '021234587', 'Paul Wright', '', NULL),
(NOW() - INTERVAL 2 DAY - INTERVAL 15 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 2 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 44, 'Book Title 4', 'upload/second_hand_book_shujifengmian4.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', '741 Beach Rd, Ashburton', '021234588', 'Karen Scott', '', NULL),
(NOW() - INTERVAL 2 DAY - INTERVAL 18 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 2 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 45, 'Book Title 5', 'upload/second_hand_book_shujifengmian5.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', '852 Hill Rd, Greymouth', '021234589', 'Steven Green', '', NULL),
(NOW() - INTERVAL 2 DAY - INTERVAL 20 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 2 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 46, 'Book Title 6', 'upload/second_hand_book_shujifengmian6.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Cancelled', '963 Mountain Rd, Westport', '021234590', 'Betty Baker', '', NULL);

-- 3-7天前的订单 (每天4-6条)
INSERT INTO orders (addtime, orderid, tablename, userid, goodid, goodname, picture, buynumber, price, discountprice, total, discounttotal, type, status, address, tel, consignee, remark, logistics) VALUES
-- Day 3
(NOW() - INTERVAL 3 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 3 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 47, 'Book Title 7', 'upload/second_hand_book_shujifengmian7.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Address 1', '021111111', 'Customer 1', '', NULL),
(NOW() - INTERVAL 3 DAY - INTERVAL 8 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 3 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 48, 'Book Title 8', 'upload/second_hand_book_shujifengmian8.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', 'Address 2', '021111112', 'Customer 2', '', NULL),
(NOW() - INTERVAL 3 DAY - INTERVAL 16 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 3 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 41, 'Book Title 1', 'upload/second_hand_book_shujifengmian1.jpg', 3, 99.9, 90, 299.7, 270, 1, 'Paid', 'Address 3', '021111113', 'Customer 3', '', NULL),
(NOW() - INTERVAL 3 DAY - INTERVAL 20 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 3 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 42, 'Book Title 2', 'upload/second_hand_book_shujifengmian2.jpg', 1, 99.9, 99.9, 99.9, 99.9, 2, 'Shipped', 'Address 4', '021111114', 'Customer 4', '', NULL),
-- Day 4
(NOW() - INTERVAL 4 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 4 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 43, 'Book Title 3', 'upload/second_hand_book_shujifengmian3.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Address 5', '021111115', 'Customer 5', '', NULL),
(NOW() - INTERVAL 4 DAY - INTERVAL 6 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 4 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 44, 'Book Title 4', 'upload/second_hand_book_shujifengmian4.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', 'Address 6', '021111116', 'Customer 6', '', NULL),
(NOW() - INTERVAL 4 DAY - INTERVAL 12 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 4 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 45, 'Book Title 5', 'upload/second_hand_book_shujifengmian5.jpg', 4, 99.9, 85, 399.6, 340, 1, 'Paid', 'Address 7', '021111117', 'Customer 7', '', NULL),
(NOW() - INTERVAL 4 DAY - INTERVAL 18 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 4 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 46, 'Book Title 6', 'upload/second_hand_book_shujifengmian6.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Shipped', 'Address 8', '021111118', 'Customer 8', '', NULL),
(NOW() - INTERVAL 4 DAY - INTERVAL 22 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 4 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 1677146266648, 'Dawn Blossoms Plucked at Dusk', 'upload/1677146249840.jpg', 1, 22, 22, 22, 22, 1, 'Completed', 'Address 9', '021111119', 'Customer 9', '', NULL),
-- Day 5
(NOW() - INTERVAL 5 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 5 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 47, 'Book Title 7', 'upload/second_hand_book_shujifengmian7.jpg', 3, 99.9, 90, 299.7, 270, 1, 'Completed', 'Address 10', '021111120', 'Customer 10', '', NULL),
(NOW() - INTERVAL 5 DAY - INTERVAL 8 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 5 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 48, 'Book Title 8', 'upload/second_hand_book_shujifengmian8.jpg', 1, 99.9, 99.9, 99.9, 99.9, 2, 'Paid', 'Address 11', '021111121', 'Customer 11', '', NULL),
(NOW() - INTERVAL 5 DAY - INTERVAL 14 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 5 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 41, 'Book Title 1', 'upload/second_hand_book_shujifengmian1.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Address 12', '021111122', 'Customer 12', '', NULL),
(NOW() - INTERVAL 5 DAY - INTERVAL 20 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 5 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 42, 'Book Title 2', 'upload/second_hand_book_shujifengmian2.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Refunded', 'Address 13', '021111123', 'Customer 13', '', NULL),
-- Day 6
(NOW() - INTERVAL 6 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 6 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 43, 'Book Title 3', 'upload/second_hand_book_shujifengmian3.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Address 14', '021111124', 'Customer 14', '', NULL),
(NOW() - INTERVAL 6 DAY - INTERVAL 10 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 6 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 44, 'Book Title 4', 'upload/second_hand_book_shujifengmian4.jpg', 3, 99.9, 90, 299.7, 270, 1, 'Completed', 'Address 15', '021111125', 'Customer 15', '', NULL),
(NOW() - INTERVAL 6 DAY - INTERVAL 18 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 6 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 45, 'Book Title 5', 'upload/second_hand_book_shujifengmian5.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Paid', 'Address 16', '021111126', 'Customer 16', '', NULL),
-- Day 7
(NOW() - INTERVAL 7 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 7 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 46, 'Book Title 6', 'upload/second_hand_book_shujifengmian6.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Address 17', '021111127', 'Customer 17', '', NULL),
(NOW() - INTERVAL 7 DAY - INTERVAL 6 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 7 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 47, 'Book Title 7', 'upload/second_hand_book_shujifengmian7.jpg', 1, 99.9, 99.9, 99.9, 99.9, 2, 'Shipped', 'Address 18', '021111128', 'Customer 18', '', NULL),
(NOW() - INTERVAL 7 DAY - INTERVAL 12 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 7 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 48, 'Book Title 8', 'upload/second_hand_book_shujifengmian8.jpg', 4, 99.9, 85, 399.6, 340, 1, 'Completed', 'Address 19', '021111129', 'Customer 19', '', NULL),
(NOW() - INTERVAL 7 DAY - INTERVAL 18 HOUR, CONCAT(DATE_FORMAT(NOW() - INTERVAL 7 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 1677146266648, 'Dawn Blossoms Plucked at Dusk', 'upload/1677146249840.jpg', 2, 22, 22, 44, 44, 1, 'Completed', 'Address 20', '021111130', 'Customer 20', '', NULL);

-- 8-30天前的订单 (每天2-3条，分散到不同月份)
INSERT INTO orders (addtime, orderid, tablename, userid, goodid, goodname, picture, buynumber, price, discountprice, total, discounttotal, type, status, address, tel, consignee, remark, logistics) VALUES
-- Days 8-15
(NOW() - INTERVAL 8 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 8 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 41, 'Book Title 1', 'upload/second_hand_book_shujifengmian1.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', 'Historic Address 1', '021222221', 'Old Customer 1', '', NULL),
(NOW() - INTERVAL 9 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 9 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 42, 'Book Title 2', 'upload/second_hand_book_shujifengmian2.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Historic Address 2', '021222222', 'Old Customer 2', '', NULL),
(NOW() - INTERVAL 10 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 10 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 43, 'Book Title 3', 'upload/second_hand_book_shujifengmian3.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', 'Historic Address 3', '021222223', 'Old Customer 3', '', NULL),
(NOW() - INTERVAL 12 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 12 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 44, 'Book Title 4', 'upload/second_hand_book_shujifengmian4.jpg', 3, 99.9, 90, 299.7, 270, 1, 'Completed', 'Historic Address 4', '021222224', 'Old Customer 4', '', NULL),
(NOW() - INTERVAL 14 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 14 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 45, 'Book Title 5', 'upload/second_hand_book_shujifengmian5.jpg', 2, 99.9, 95, 199.8, 190, 2, 'Completed', 'Historic Address 5', '021222225', 'Old Customer 5', '', NULL),
-- Days 16-30
(NOW() - INTERVAL 16 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 16 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 46, 'Book Title 6', 'upload/second_hand_book_shujifengmian6.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Completed', 'Historic Address 6', '021222226', 'Old Customer 6', '', NULL),
(NOW() - INTERVAL 18 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 18 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 47, 'Book Title 7', 'upload/second_hand_book_shujifengmian7.jpg', 4, 99.9, 85, 399.6, 340, 1, 'Completed', 'Historic Address 7', '021222227', 'Old Customer 7', '', NULL),
(NOW() - INTERVAL 20 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 20 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 48, 'Book Title 8', 'upload/second_hand_book_shujifengmian8.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Historic Address 8', '021222228', 'Old Customer 8', '', NULL),
(NOW() - INTERVAL 22 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 22 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 41, 'Book Title 1', 'upload/second_hand_book_shujifengmian1.jpg', 1, 99.9, 99.9, 99.9, 99.9, 1, 'Cancelled', 'Historic Address 9', '021222229', 'Old Customer 9', '', NULL),
(NOW() - INTERVAL 25 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 25 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 42, 'Book Title 2', 'upload/second_hand_book_shujifengmian2.jpg', 3, 99.9, 90, 299.7, 270, 2, 'Completed', 'Historic Address 10', '021222230', 'Old Customer 10', '', NULL),
(NOW() - INTERVAL 28 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 28 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 43, 'Book Title 3', 'upload/second_hand_book_shujifengmian3.jpg', 2, 99.9, 95, 199.8, 190, 1, 'Completed', 'Historic Address 11', '021222231', 'Old Customer 11', '', NULL),
(NOW() - INTERVAL 30 DAY, CONCAT(DATE_FORMAT(NOW() - INTERVAL 30 DAY, '%Y%m%d'), LPAD(FLOOR(RAND() * 100000), 5, '0')), 'second_hand_book', 11, 1677146266648, 'Dawn Blossoms Plucked at Dusk', 'upload/1677146249840.jpg', 1, 22, 22, 22, 22, 1, 'Completed', 'Historic Address 12', '021222232', 'Old Customer 12', '', NULL);

-- ================================================
-- 数据统计信息
-- ================================================

SELECT
    '数据插入完成' AS status,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN addtime >= CURDATE() THEN 1 ELSE 0 END) AS today_orders,
    SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed_orders,
    SUM(CASE WHEN status = 'Pending' OR status = 'Unpaid' THEN 1 ELSE 0 END) AS pending_orders,
    ROUND(SUM(discounttotal), 2) AS total_revenue
FROM orders
WHERE addtime >= NOW() - INTERVAL 30 DAY;

-- 查看商品销量统计
SELECT
    goodname,
    COUNT(*) AS order_count,
    SUM(buynumber) AS total_quantity,
    ROUND(SUM(discounttotal), 2) AS total_revenue
FROM orders
WHERE addtime >= NOW() - INTERVAL 30 DAY
GROUP BY goodname
ORDER BY total_revenue DESC
LIMIT 10;

-- 查看分类销量统计（基于商品名称中的Category）
SELECT
    SUBSTRING_INDEX(goodname, ' ', -1) AS category,
    COUNT(*) AS order_count,
    SUM(buynumber) AS total_quantity,
    ROUND(SUM(discounttotal), 2) AS total_revenue
FROM orders
WHERE addtime >= NOW() - INTERVAL 30 DAY
  AND goodname LIKE '%Category%'
GROUP BY category
ORDER BY total_revenue DESC;

-- 查看每日订单趋势（最近7天）
SELECT
    DATE(addtime) AS order_date,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN status IN ('Pending', 'Unpaid', 'Paid') THEN 1 ELSE 0 END) AS pending,
    ROUND(SUM(discounttotal), 2) AS daily_revenue
FROM orders
WHERE addtime >= NOW() - INTERVAL 7 DAY
GROUP BY DATE(addtime)
ORDER BY order_date DESC;
