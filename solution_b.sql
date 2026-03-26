-- 1. Liệt kê các hóa đơn của khách hàng, thông tin hiển thị gồm: mã user, tên user, mã hóa đơn [cite: 54]
SELECT u.user_id, u.user_name, o.order_id 
FROM users u 
JOIN orders o ON u.user_id = o.user_id;

-- 2. Liệt kê số lượng các hóa đơn của khách hàng: mã user, tên user, số đơn hàng [cite: 55]
SELECT u.user_id, u.user_name, COUNT(o.order_id) AS so_don_hang 
FROM users u 
JOIN orders o ON u.user_id = o.user_id 
GROUP BY u.user_id, u.user_name;

-- 3. Liệt kê thông tin hóa đơn: mã đơn hàng, số sản phẩm [cite: 56]
SELECT order_id, COUNT(product_id) AS so_san_pham 
FROM order_details 
GROUP BY order_id;

-- 4. Liệt kê thông tin mua hàng của người dùng: mã user, tên user, mã đơn hàng, tên sản phẩm. Lưu ý: gôm nhóm theo đơn hàng [cite: 57, 58]
SELECT u.user_id, u.user_name, o.order_id, p.product_name 
FROM users u 
JOIN orders o ON u.user_id = o.user_id 
JOIN order_details od ON o.order_id = od.order_id 
JOIN products p ON od.product_id = p.product_id 
ORDER BY o.order_id;

-- 5. Liệt kê 7 người dùng có số lượng đơn hàng nhiều nhất, thông tin hiển thị gồm: mã user, tên user, số lượng đơn hàng [cite: 58]
SELECT u.user_id, u.user_name, COUNT(o.order_id) AS so_luong_don_hang 
FROM users u 
JOIN orders o ON u.user_id = o.user_id 
GROUP BY u.user_id, u.user_name 
ORDER BY so_luong_don_hang DESC 
LIMIT 7;

-- 6. Liệt kê 7 người dùng mua sản phẩm có tên: Samsung hoặc Apple trong tên sản phẩm, thông tin hiển thị gồm: mã user, tên user, mã đơn hàng, tên sản phẩm [cite: 59]
SELECT u.user_id, u.user_name, o.order_id, p.product_name 
FROM users u 
JOIN orders o ON u.user_id = o.user_id 
JOIN order_details od ON o.order_id = od.order_id 
JOIN products p ON od.product_id = p.product_id 
WHERE p.product_name LIKE '%Samsung%' OR p.product_name LIKE '%Apple%' 
LIMIT 7;

-- 7. Liệt kê danh sách mua hàng của user bao gồm giá tiền của mỗi đơn hàng, thông tin hiển thị gồm: mã user, tên user, mã đơn hàng, tổng tiền [cite: 60]
SELECT u.user_id, u.user_name, o.order_id, SUM(p.product_price) AS tong_tien 
FROM users u 
JOIN orders o ON u.user_id = o.user_id 
JOIN order_details od ON o.order_id = od.order_id 
JOIN products p ON od.product_id = p.product_id 
GROUP BY u.user_id, u.user_name, o.order_id;

-- 8. Liệt kê danh sách mua hàng... thông tin hiển thị gồm: mã user, tên user, mã đơn hàng, tổng tiền. Mỗi user chỉ chọn ra 1 đơn hàng có giá tiền lớn nhất. [cite: 61, 62]
SELECT u.user_id, u.user_name, o.order_id, SUM(p.product_price) AS tong_tien
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
WHERE o.order_id = (
    -- Lấy ra 1 mã đơn hàng có tổng tiền lớn nhất của user đó
    SELECT o2.order_id
    FROM orders o2
    JOIN order_details od2 ON o2.order_id = od2.order_id
    JOIN products p2 ON od2.product_id = p2.product_id
    WHERE o2.user_id = u.user_id
    GROUP BY o2.order_id
    ORDER BY SUM(p2.product_price) DESC
    LIMIT 1
)
GROUP BY u.user_id, u.user_name, o.order_id;

-- 9. Liệt kê danh sách mua hàng... thông tin hiển thị gồm: mã user, tên user, mã đơn hàng, tổng tiền, số sản phẩm. Mỗi user chỉ chọn ra 1 đơn hàng có giá tiền nhỏ nhất. [cite: 63, 64]
SELECT u.user_id, u.user_name, o.order_id, SUM(p.product_price) AS tong_tien, COUNT(od.product_id) AS so_san_pham
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
WHERE o.order_id = (
    -- Lấy ra 1 mã đơn hàng có tổng tiền nhỏ nhất của user đó
    SELECT o2.order_id
    FROM orders o2
    JOIN order_details od2 ON o2.order_id = od2.order_id
    JOIN products p2 ON od2.product_id = p2.product_id
    WHERE o2.user_id = u.user_id
    GROUP BY o2.order_id
    ORDER BY SUM(p2.product_price) ASC
    LIMIT 1
)
GROUP BY u.user_id, u.user_name, o.order_id;

-- 10. Liệt kê danh sách mua hàng... thông tin hiển thị gồm: mã user, tên user, mã đơn hàng, tổng tiền, số sản phẩm. Mỗi user chỉ chọn ra 1 đơn hàng có số sản phẩm là nhiều nhất. [cite: 65, 66]
SELECT u.user_id, u.user_name, o.order_id, SUM(p.product_price) AS tong_tien, COUNT(od.product_id) AS so_san_pham
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
WHERE o.order_id = (
    -- Lấy ra 1 mã đơn hàng có số lượng sản phẩm đếm được nhiều nhất của user đó
    SELECT o2.order_id
    FROM orders o2
    JOIN order_details od2 ON o2.order_id = od2.order_id
    WHERE o2.user_id = u.user_id
    GROUP BY o2.order_id
    ORDER BY COUNT(od2.product_id) DESC
    LIMIT 1
)
GROUP BY u.user_id, u.user_name, o.order_id;