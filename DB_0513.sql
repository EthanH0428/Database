----------------
DROP TABLE 예약; 
DROP TABLE 상영관; 
DROP TABLE 고객; 
DROP TABLE 극장; 

-- 극장 테이블 생성 

CREATE TABLE 극장 (
    극장번호 NUMBER PRIMARY KEY, 
    극장이름 VARCHAR2(100) NOT NULL, 
    위치 VARCHAR2(100);

-- 상영관 테이블 생성 (복합 PK 사용) 

CREATE TABLE 상영관 (
    극장번호 NUMBER, 
    상영관번호 NUMBER, 
    영화제목 VARCHAR2(200) NOT NULL, 
    가격 NUMBER, 
    좌석수 NUMBER, 
    CONSTRAINT pk_상영관 PRIMARY KEY (극장번호, 상영관번호), 
    CONSTRAINT fk_상영관_극장 FOREIGN KEY (극장번호) REFERENCES 극장(극장번호); 

SELECT t.극장이름, s.상영관번호, s.영화제목, s.가격, c.이름 AS 고객이름, r.좌석번호, r.날짜 
FROM 극장 t 
JOIN 상영관 s ON t.극장번호 = s.극장번호 
JOIN 예약 r ON s.극장번호 = r.극장번호 AND s.상영관번호 = r.상영관번호
JOIN 고객 c ON r.고객번호 = c.고객번호
ORDER BY r.날짜, t.극장번호; 

-- 고객 테이블 생성 

CREATE TABLE 고객 (
    고객번호 NUMBER PRIMARY KEY, 
    이름 VARCHAR2(100) NOT NULL, 
    주소 VARCHAR2(200) 

-- 예약 테이블 생성 (복합 PK 및 FK 설정)

CREATE TABLE 예약 (
    극장번호 NUMBER, 
    상영관번호 NUMBER, 
    고객번호 NUMBER, 
    좌석번호 NUMBER, 
    날짜 DATE,
    CONSTRAINT pk_예약 PRIMARY KEY (극장번호, 상영관번호, 고객번호), 
    CONSTRAINT fk_예약_상영관 FOREIGN KEY (극장번호, 상영관번호) REFERENCES 상영관(극장번호, 상영관번호), 
    CONSTRAINT fk_예약_고객 FOREIGN KEY (고객번호) REFERENCES 고객(고객번호);

-- 극장 데이터 삽입 

INSERT INTO 극장 VALUES (1, '강남극장', '강남'); 
INSERT INTO 극장 VALUES (2, '강동극장', '강동'); 
INSERT INTO 극장 VALUES (3, '홍대극장', '마포'); 
INSERT INTO 극장 VALUES (4, '신촌극장', '서대문'); 
INSERT INTO 극장 VALUES (5, '잠실극장', '송파'); 

-- 상영관 데이터 삽입 (일부 예시) 

INSERT INTO 상영관 VALUES (1, 1, '아바타', 12000, 150); 
INSERT INTO 상영관 VALUES (1, 2, '범죄도시4', 11000, 120); 
INSERT INTO 상영관 VALUES (2, 1, '듄2', 13000, 200); 

-- 고객 데이터 삽입

INSERT INTO 고객 VALUES (1, '김철수', '서울시 강남구 역삼동'); 
INSERT INTO 고객 VALUES (2, '이영희', '서울시 강동구 천호동'); 

-- 예약 데이터 삽입

INSERT INTO 예약 VALUES (1, 1, 1, 15, TO_DATE('2024-10-01', 'YYYY-MM-DD')); 
INSERT INTO 예약 VALUES (1, 1, 2, 23, TO_DATE('2024-10-01', 'YYYY-MM-DD')); 

COMMIT; 

--문제3-1--
SELECT 극장번호FROM 상영관 WHERE 가격 >= 9000;

--문제3-2--
SELECT * FROM 극장,상영관 WHERE 극장.극장번호 = 상영관.극장번호;

--문제3-3--
SELECT DISTINCT t.극장이름FROM 극장 tJOIN 상영관 s ON t.극장번호 = s.극장번호 WHERE s.가격 >=10000

--문제3-4--
SELECT c.고객번호, c.이름, c.주소, r.예약번호, r.극장번호, r.상영관번호, r.좌석번호, r.날짜FROM 고객 cLEFTOUTERJOIN 예약 r ON c.고객번호 = r.고객번호AND r.날짜 
TO_DATE('2024-01-01','YYYY-MM-DD');

--문제3-5--
SELECT DISTINCT c.이름 t.극장번호 FROM 고객 c WHERE NOT EXISTS(SELECT t.극장번호 FROM 극장 t WHERE t.위치 ='강남’ MINUS SELECT r.극장번호 FROM 예약 r WHERE r.고객번호 = c.고객번호);

--문제4-1--
SELECT 극장이름, 위치 FROM 극장;

--문제4-2--
SELECT 영화제목 FROM 상영관 WHERE 가격 <= 10000;

--문제4-3--
SELECT 이름, 주소 FROM 고객;

--문제4-4--
SELECT s.영화제목 FROM 극장 t JOIN 상영관 s ON t.극장번호 = s.극장번호
WHERE t.위치 = '강남';

--문제4-5--
SELECT c.이름FROM 고객 c WHERE NOT EXISTS(SELECT t.극장번호FROM 극장 t WHERE
t.위치 ='강남' MINUS
SELECT r.극장번호 FROM 예약 r WHERE r.고객번호 = c.고객번호);

--질의1--
SELECT 극장이름, 위치 FROM 극장;

--질의2--
SELECT 극장이름 FROM 극장 WHERE 위치 = '서울';

--질의3--
SELECT 극장번호, 상영관번호, 영화제목 FROM 상영관 WHERE 가격 >= 10000;

--질의4--
SELECT 영화제목, COUNT(*) FROM 상영관 GROUP BY 영화제목;

--질의5--
SELECT * FROM 예약 WHERE 날짜 = '2024-01-01';

--질의6--
SELECT 주소, COUNT(*) FROM 고객 GROUP BY 주소;

--질의7--
SELECT 극장번호, 상영관번호 FROM 상영관 WHERE 좌석수 = (SELECT MAX(좌석수) FROM 상영관);

--질의8--
SELECT 고객번호, COUNT(*) FROM 예약 GROUP BY 고객번호;

--질의9--
SELECT 극장번호, AVG(가격) FROM 상영관 GROUP BY 극장번호;

--질의10--
SELECT 이름, 주소 FROM 고객 WHERE 이름 LIKE '김%';

--질의11--
SELECT G.극장이름, S.영화제목 
FROM 극장 G JOIN 상영관 S ON G.극장번호 = S.극장번호;

--질의12--
SELECT G.극장이름, S.영화제목, Y.날짜 
FROM 극장 G 
JOIN 상영관 S ON G.극장번호 = S.극장번호 
JOIN 예약 Y ON S.극장번호 = Y.극장번호 AND S.상영관번호 = Y.상영관번호;

--질의13--
SELECT G.이름, Y.날짜 
FROM 고객 G JOIN 예약 Y ON G.고객번호 = Y.고객번호;

--질의14--
SELECT G.극장이름, S.영화제목, C.이름, Y.좌석번호 
FROM 극장 G 
JOIN 상영관 S ON G.극장번호 = S.극장번호
JOIN 예약 Y ON S.극장번호 = Y.극장번호 AND S.상영관번호 = Y.상영관번호
JOIN 고객 C ON Y.고객번호 = C.고객번호;

--질의15--
SELECT S.영화제목, COUNT(Y.고객번호) 
FROM 상영관 S JOIN 예약 Y ON S.극장번호 = Y.극장번호 AND S.상영관번호 = Y.상영관번호
GROUP BY S.영화제목;
--질의16--
SELECT S.영화제목, S.가격 
FROM 극장 G JOIN 상영관 S ON G.극장번호 = S.극장번호 
WHERE G.위치 = '서울';

--질의17--
SELECT C.이름 
FROM 고객 C LEFT JOIN 예약 Y ON C.고객번호 = Y.고객번호 
WHERE Y.고객번호 IS NULL;

--질의18--
SELECT G.극장이름, COUNT(Y.고객번호) 
FROM 극장 G 
JOIN 예약 Y ON G.극장번호 = Y.극장번호 
GROUP BY G.극장이름;

--질의19--
SELECT Y.고객번호, S.영화제목 
FROM 상영관 S JOIN 예약 Y ON S.극장번호 = Y.극장번호 AND S.상영관번호 = Y.상영관번호 
WHERE S.가격 >= 15000;

--질의20--
SELECT C.이름, COUNT(Y.고객번호) 
FROM 고객 C JOIN 예약 Y ON C.고객번호 = Y.고객번호 
GROUP BY C.고객번호, C.이름;

--질의21--
SELECT 극장번호 FROM 예약 GROUP BY 극장번호 
HAVING COUNT(*) = (SELECT MAX(CNT) FROM (SELECT COUNT(*) AS CNT FROM 예약 GROUP BY 극장번호) AS T);

--질의22--
SELECT 이름, 주소 FROM 고객 WHERE 고객번호 IN (SELECT 고객번호 FROM 예약);

--질의23--
SELECT 극장이름 FROM 극장 
WHERE 극장번호 IN (SELECT 극장번호 FROM 상영관 GROUP BY 극장번호 HAVING COUNT(*) >= 3);

--질의24--
SELECT 영화제목, 가격 FROM 상영관 WHERE 가격 > (SELECT AVG(가격) FROM 상영관);

--질의25--
SELECT 이름 FROM 고객 WHERE 고객번호 NOT IN (SELECT DISTINCT 고객번호 FROM 예약);

--질의26--
SELECT 극장이름 FROM 극장 WHERE 극장번호 NOT IN (SELECT DISTINCT 극장번호 FROM 예약);

--질의27--
SELECT 고객번호 FROM 예약 GROUP BY 고객번호 
HAVING COUNT(*) > (SELECT COUNT(*) / COUNT(DISTINCT 고객번호) FROM 예약);

--질의28--
SELECT 극장이름 FROM 극장 
WHERE 극장번호 IN (SELECT 극장번호 FROM 상영관 WHERE 좌석수 = (SELECT MIN(좌석수) FROM 상영관));

--질의29--
SELECT 영화제목 FROM 상영관 
WHERE (극장번호, 상영관번호) IN (SELECT 극장번호, 상영관번호 FROM 예약 WHERE 날짜 = '2024-01-01');

--질의30--
SELECT 이름 FROM 고객 
WHERE 고객번호 IN (SELECT 고객번호 FROM 예약 GROUP BY 고객번호 HAVING COUNT(*) >= 2);

--질의31--
SELECT 이름 FROM 고객 C WHERE EXISTS (SELECT 1 FROM 예약 Y WHERE Y.고객번호 = C.고객번호);

--질의32--
SELECT 영화제목, 가격 FROM 상영관 S1 
WHERE 가격 > (SELECT AVG(가격) FROM 상영관 S2 WHERE S2.극장번호 = S1.극장번호);

--질의33--
SELECT 극장이름 FROM 극장 G 
WHERE (SELECT COUNT(*) FROM 예약 Y WHERE Y.극장번호 = G.극장번호) >= 5;

--질의34--
SELECT 이름 FROM 고객 C 
WHERE EXISTS (SELECT 1 FROM 예약 Y WHERE Y.고객번호 = C.고객번호 AND Y.좌석번호 = 'A1');

--질의35--
SELECT 영화제목 FROM 상영관 S 
WHERE NOT EXISTS (SELECT 1 FROM 예약 Y WHERE Y.극장번호 = S.극장번호 AND Y.상영관번호 = S.상영관번호);

--질의36--
SELECT DISTINCT 고객번호, 날짜 FROM 예약 Y1 
WHERE EXISTS (SELECT 1 FROM 예약 Y2 WHERE Y1.고객번호 = Y2.고객번호 AND Y1.날짜 = Y2.날짜 AND Y1.좌석번호 <> Y2.좌석번호);

--질의37--
SELECT 극장이름 FROM 극장 G 
WHERE NOT EXISTS (SELECT 1 FROM 상영관 S WHERE S.극장번호 = G.극장번호 AND S.가격 < 10000);

--질의38--
SELECT 이름 FROM 고객 C 
WHERE (SELECT COUNT(DISTINCT 극장번호) FROM 예약 Y WHERE Y.고객번호 = C.고객번호) >= 2;

--질의39--
SELECT 영화제목 FROM 상영관 S1 
WHERE 좌석수 = (SELECT MAX(좌석수) FROM 상영관 S2 WHERE S2.극장번호 = S1.극장번호);

--질의40--
SELECT 이름 FROM 고객 C 
WHERE EXISTS (SELECT 1 FROM 예약 Y WHERE Y.고객번호 = C.고객번호 AND Y.날짜 = (SELECT MAX(날짜) FROM (예약));