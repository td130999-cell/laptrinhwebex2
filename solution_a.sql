-- 1. Lấy ra danh sách người dùng theo thứ tự tên theo Alphabet (A->Z)
SELECT user_id, user_name, user_email 
FROM users 
ORDER BY user_name ASC;

-- 2. Lấy ra 07 người dùng theo thứ tự tên theo Alphabet (A->Z)
SELECT user_id, user_name, user_email 
FROM users 
ORDER BY user_name ASC 
LIMIT 7;

-- 3. Lấy ra danh sách người dùng theo thứ tự tên theo Alphabet (A->Z), trong đó tên người dùng có chữ a
SELECT user_id, user_name, user_email 
FROM users 
WHERE user_name LIKE '%a%' 
ORDER BY user_name ASC;

-- 4. Lấy ra danh sách người dùng trong đó tên người dùng bắt đầu bằng chữ m
SELECT user_id, user_name, user_email 
FROM users 
WHERE user_name LIKE 'm%';

-- 5. Lấy ra danh sách người dùng trong đó tên người dùng kết thúc bằng chữ i
SELECT user_id, user_name, user_email 
FROM users 
WHERE user_name LIKE '%i';

-- 6. Lấy ra danh sách người dùng trong đó email người dùng là Gmail
SELECT user_id, user_name, user_email 
FROM users 
WHERE user_email LIKE '%@gmail.com';

-- 7. Lấy ra danh sách người dùng trong đó email là Gmail, tên người dùng bắt đầu bằng chữ m
SELECT user_id, user_name, user_email 
FROM users 
WHERE user_email LIKE '%@gmail.com' AND user_name LIKE 'm%';

-- 8. Lấy ra danh sách người dùng trong đó email là Gmail, tên có chữ i và chiều dài lớn hơn 5
SELECT user_id, user_name, user_email 
FROM users 
WHERE user_email LIKE '%@gmail.com' 
  AND user_name LIKE '%i%' 
  AND CHAR_LENGTH(user_name) > 5;

-- 9. Lấy danh sách người dùng có chữ a trong tên, chiều dài từ 5-9, email Gmail, và có chữ i trong tên email
SELECT user_id, user_name, user_email 
FROM users 
WHERE user_name LIKE '%a%' 
  AND CHAR_LENGTH(user_name) BETWEEN 5 AND 9 
  AND user_email LIKE '%@gmail.com' 
  AND SUBSTRING_INDEX(user_email, '@', 1) LIKE '%i%';

-- 10. Lấy danh sách: tên có chữ a, chiều dài 5-9 HOẶC tên có chữ i, chiều dài < 9 HOẶC email Gmail có chữ i trong tên email
SELECT user_id, user_name, user_email 
FROM users 
WHERE (user_name LIKE '%a%' AND CHAR_LENGTH(user_name) BETWEEN 5 AND 9) 
   OR (user_name LIKE '%i%' AND CHAR_LENGTH(user_name) < 9) 
   OR (user_email LIKE '%@gmail.com' AND SUBSTRING_INDEX(user_email, '@', 1) LIKE '%i%');