-- Add to cart
INSERT INTO CART_ITEMS(UserID, ProductID, Quantity, AddedDate)
VALUES (1,101, 1, current_date())
ON DUPLICATE KEY UPDATE
	Quantity = Quantity + 1,
	AddedDate = current_timestamp();

-- Xem giỏ hàng
SELECT CartItemID, ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE UserID = 1;

-- Cập nhập số lượng lên 5
UPDATE CART_ITEMS
SET Quantity = 5, AddedDate = current_timestamp()
WHERE UserID = 1 AND ProductID = 1 AND 5 > 0;

-- Xóa khỏi giỏ hàng 
DELETE FROM CART_ITEMS
WHERE UserID = 10 AND ProductID = 101;