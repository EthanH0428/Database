
-- [질의 3-1]
SELECT	 bookname, price
FROM	 Book;

SELECT	 price, bookname
FROM	 Book;

-- [질의 3-2] 
SELECT	 bookid, bookname, publisher, price
FROM	 Book;

SELECT	*
FROM	 Book;

-- [질의 3-3] 
SELECT	 publisher
FROM	 Book;

SELECT 	DISTINCT	 publisher
FROM	 Book;

-- [질의 3-4] 
SELECT	*
FROM	 Book
WHERE	 price < 20000;

-- [질의 3-5]
SELECT	*
FROM	 Book
WHERE	 price BETWEEN 10000 AND 20000;

SELECT	*
FROM	 Book
WHERE	 price >= 10000 AND price <= 20000;

-- [질의 3-6]
SELECT	*
FROM	 Book
WHERE	 publisher IN ('굿스포츠', '대한미디어');

SELECT	*
FROM	 Book
WHERE	 publisher NOT IN ('굿스포츠', '대한미디어');

-- [질의 3-7]
SELECT	 bookname, publisher
FROM	 Book
WHERE	 bookname LIKE '축구의 역사';

-- [질의 3-8]
SELECT	 bookname, publisher
FROM	 Book
WHERE	 bookname LIKE '%축구%';

-- [질의 3-9] 
SELECT	*
FROM	 Book
WHERE	 bookname LIKE '_구%';

-- [질의 3-10] 
SELECT	*
FROM	 Book
WHERE	 bookname LIKE '%축구%' AND price >=20000;

-- [질의 3-11] 
SELECT	*
FROM	 Book
WHERE	 publisher ='굿스포츠' OR publisher ='대한미디어';

-- [질의 3-12] 
SELECT	*
FROM	 Book
ORDER BY  bookname;

-- [질의 3-13] 
SELECT	*
FROM	 Book
ORDER BY  price, bookname;

--[질의 3-14] 
SELECT 	 *
FROM 	 Book
ORDER BY  price DESC, publisher ASC;

-- [질의 3-15] 
SELECT	 SUM(saleprice)
FROM	 Orders;

SELECT	 SUM(saleprice) AS 총매출 FROM  Orders;

-- [질의 3-16] 
SELECT	 SUM(saleprice) AS 총매출
FROM	 Orders
WHERE	 custid =2;

-- [질의 3-17] 
SELECT	 SUM(saleprice) AS Total,
	 AVG(saleprice) AS Average,
	 MIN(saleprice) AS Minimum,
	 MAX(saleprice) AS Maximum
FROM	 Orders;

-- [질의 3-18] 
SELECT	 COUNT(*)
FROM	 Orders;

--[질의 3-19] 
SELECT	 custid, COUNT(*) AS 도서수량, SUM(saleprice) AS 총액
FROM	 Orders
GROUP BY  custid;

-- [질의 3-20] 
SELECT	 custid, COUNT(*) AS 도서수량	 
FROM	 Orders				 
WHERE	 saleprice ＞= 8000		 
GROUP BY   custid				 
HAVING	 count(*) ＞= 2			 
ORDER BY  custid;	