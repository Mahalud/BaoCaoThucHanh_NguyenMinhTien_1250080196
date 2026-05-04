CREATE TABLE s_region (
    id   NUMBER(7)    CONSTRAINT s_region_id_pk PRIMARY KEY,
    name VARCHAR2(50) NOT NULL
);

CREATE TABLE s_dept (
    id        NUMBER(7)    CONSTRAINT s_dept_id_pk PRIMARY KEY,
    name      VARCHAR2(25) NOT NULL,
    region_id NUMBER(7)    CONSTRAINT s_dept_region_id_fk REFERENCES s_region(id)
);

CREATE TABLE s_warehouse (
    id   NUMBER(7)    CONSTRAINT s_warehouse_id_pk PRIMARY KEY,
    name VARCHAR2(50) NOT NULL
);


CREATE TABLE s_product (
    id         NUMBER(7)     CONSTRAINT s_product_id_pk PRIMARY KEY,
    name       VARCHAR2(50)  NOT NULL,
    short_desc VARCHAR2(100)
);


CREATE TABLE s_emp (
    id             NUMBER(7)    CONSTRAINT s_emp_id_pk PRIMARY KEY,
    last_name      VARCHAR2(25) NOT NULL,
    first_name     VARCHAR2(25),
    userid         VARCHAR2(8)  UNIQUE,
    start_date     DATE,
    manager_id     NUMBER(7),
    title          VARCHAR2(25),
    dept_id        NUMBER(7)    CONSTRAINT s_emp_dept_id_fk REFERENCES s_dept(id),
    salary         NUMBER(11,2),
    commission_pct NUMBER(4,2)
);


CREATE TABLE s_customer (
    id   NUMBER(7)    CONSTRAINT s_customer_id_pk PRIMARY KEY,
    name VARCHAR2(50) NOT NULL
);


CREATE TABLE s_ord (
    id          NUMBER(7)    CONSTRAINT s_ord_id_pk PRIMARY KEY,
    customer_id NUMBER(7)    CONSTRAINT s_ord_customer_id_fk REFERENCES s_customer(id),
    total       NUMBER(11,2)
);


CREATE TABLE s_item (
    ord_id     NUMBER(7) CONSTRAINT s_item_ord_id_fk    REFERENCES s_ord(id),
    item_id    NUMBER(7),
    product_id NUMBER(7) CONSTRAINT s_item_product_id_fk REFERENCES s_product(id),
    quantity   NUMBER(7),
    CONSTRAINT s_item_pk PRIMARY KEY (ord_id, item_id)
);

CREATE TABLE s_inventory (
    product_id      NUMBER(7) CONSTRAINT s_inv_prod_fk REFERENCES s_product(id),
    warehouse_id    NUMBER(7) CONSTRAINT s_inv_wh_fk   REFERENCES s_warehouse(id),
    amount_in_stock NUMBER(7),
    CONSTRAINT s_inventory_pk PRIMARY KEY (product_id, warehouse_id)
);


SELECT table_name FROM user_tables
WHERE table_name IN ('S_REGION','S_DEPT','S_WAREHOUSE','S_PRODUCT',
                     'S_EMP','S_CUSTOMER','S_ORD','S_ITEM','S_INVENTORY')
ORDER BY table_name;


-- s_region
INSERT INTO s_region VALUES (1, 'North America');
INSERT INTO s_region VALUES (2, 'South America');
INSERT INTO s_region VALUES (3, 'Asia');
INSERT INTO s_region VALUES (4, 'Europe');
COMMIT;

-- s_dept
INSERT INTO s_dept VALUES (10, 'Finance',    1);
INSERT INTO s_dept VALUES (31, 'Sales',      1);
INSERT INTO s_dept VALUES (41, 'Operations', 2);
INSERT INTO s_dept VALUES (42, 'Marketing',  3);
INSERT INTO s_dept VALUES (50, 'HR',         4);
COMMIT;

-- s_warehouse
INSERT INTO s_warehouse VALUES (1, 'San Jose');
INSERT INTO s_warehouse VALUES (2, 'Sydney');
INSERT INTO s_warehouse VALUES (3, 'Singapore');
COMMIT;

-- s_product
INSERT INTO s_product VALUES (10001, 'Pro Ski Boot',      'Downhill ski boot');
INSERT INTO s_product VALUES (10002, 'Pro Bicycle Helmet', 'Safety bicycle helmet');
INSERT INTO s_product VALUES (10003, 'Comfort Ski Glove',  'Winter glove for skiing');
INSERT INTO s_product VALUES (10004, 'Mountain Bicycle',   'All-terrain bicycle');
INSERT INTO s_product VALUES (10005, 'Running Shoe',       'Lightweight running shoe');
INSERT INTO s_product VALUES (10006, 'Pro Ski Jacket',     'Waterproof ski jacket');
INSERT INTO s_product VALUES (10007, 'Tennis Racket',      'Professional tennis racket');
COMMIT;

-- s_emp (manager_id=NULL cho cap cao nhat, nhap manager truoc)
INSERT INTO s_emp VALUES (1, 'Smith',   'Carmen', 'csmith',
    TO_DATE('03/03/1990','DD/MM/YYYY'), NULL, 'President',  10, 2500, NULL);
INSERT INTO s_emp VALUES (2, 'Ngoc',    'Lan',    'lngoc',
    TO_DATE('09/03/1990','DD/MM/YYYY'), 1,    'VP Sales',   31, 1450, NULL);
INSERT INTO s_emp VALUES (3, 'Nguyen',  'Tuan',   'tnguyen',
    TO_DATE('17/03/1990','DD/MM/YYYY'), 1,    'VP Ops',     41, 1400, NULL);
INSERT INTO s_emp VALUES (4, 'Le',      'Nam',    'nle',
    TO_DATE('14/05/1990','DD/MM/YYYY'), 2,    'Sales Rep',  31, 1200, 10);
INSERT INTO s_emp VALUES (5, 'Tran',    'Lan',    'ltran',
    TO_DATE('01/06/1991','DD/MM/YYYY'), 2,    'Sales Rep',  31, 1100, 12);
INSERT INTO s_emp VALUES (6, 'Pham',    'Hoa',    'hpham',
    TO_DATE('17/04/1991','DD/MM/YYYY'), 3,    'Clerk',      41,  900, NULL);
INSERT INTO s_emp VALUES (7, 'Vo',      'Son',    'svo',
    TO_DATE('04/01/1991','DD/MM/YYYY'), 3,    'Clerk',      42,  950, NULL);
INSERT INTO s_emp VALUES (8, 'Hoang',   'Long',   'lhoang',
    TO_DATE('26/05/1991','DD/MM/YYYY'), 1,    'Manager',    50, 1800, NULL);
INSERT INTO s_emp VALUES (9, 'Dang',    'Kha',    'kdang',
    TO_DATE('15/08/1991','DD/MM/YYYY'), 8,    'HR Rep',     50, 1050, NULL);
INSERT INTO s_emp VALUES (10,'Bui',     'Yen',    'ybui',
    TO_DATE('22/09/1991','DD/MM/YYYY'), 8,    'HR Rep',     50, 1000, NULL);
INSERT INTO s_emp VALUES (11,'Do',      'Linh',   'ldo',
    TO_DATE('10/02/1991','DD/MM/YYYY'), 2,    'Sales Rep',  31, 1350, 15);
INSERT INTO s_emp VALUES (12,'Ly',      'Long',   'lly',
    TO_DATE('18/11/1991','DD/MM/YYYY'), 3,    'Clerk',      42,  880, NULL);
COMMIT;

-- s_customer
INSERT INTO s_customer VALUES (201, 'AC Sports');
INSERT INTO s_customer VALUES (202, 'Toons R Us');
INSERT INTO s_customer VALUES (203, 'Big John Sport');
INSERT INTO s_customer VALUES (204, 'Sporting Goods');
INSERT INTO s_customer VALUES (205, 'Kim Sport');
INSERT INTO s_customer VALUES (206, 'Sport City');
INSERT INTO s_customer VALUES (207, 'Active Life');
COMMIT;

INSERT INTO s_ord VALUES (101, 201,  45000);
INSERT INTO s_ord VALUES (102, 202, 123500);
INSERT INTO s_ord VALUES (103, 201,  67000);
INSERT INTO s_ord VALUES (104, 203, 210000);
INSERT INTO s_ord VALUES (105, 201,  89000);
INSERT INTO s_ord VALUES (106, 204,  35000);
INSERT INTO s_ord VALUES (107, 202,  98000);
INSERT INTO s_ord VALUES (108, 203, 150000);
INSERT INTO s_ord VALUES (109, 204,  42000);
INSERT INTO s_ord VALUES (110, 201, 310000);
COMMIT;

-- s_item
INSERT INTO s_item VALUES (101, 1, 10001,  5);
INSERT INTO s_item VALUES (101, 2, 10002,  3);
INSERT INTO s_item VALUES (102, 1, 10003, 10);
INSERT INTO s_item VALUES (103, 1, 10004,  2);
INSERT INTO s_item VALUES (104, 1, 10001, 20);
INSERT INTO s_item VALUES (104, 2, 10005, 15);
INSERT INTO s_item VALUES (105, 1, 10002,  8);
INSERT INTO s_item VALUES (106, 1, 10006,  4);
INSERT INTO s_item VALUES (107, 1, 10007,  6);
INSERT INTO s_item VALUES (108, 1, 10001, 12);
INSERT INTO s_item VALUES (109, 1, 10003,  3);
INSERT INTO s_item VALUES (110, 1, 10004,  7);
COMMIT;

-- s_inventory
INSERT INTO s_inventory VALUES (10001, 1, 100);
INSERT INTO s_inventory VALUES (10001, 2,  50);
INSERT INTO s_inventory VALUES (10002, 1,  75);
INSERT INTO s_inventory VALUES (10003, 3,  30);
INSERT INTO s_inventory VALUES (10004, 2,  20);
INSERT INTO s_inventory VALUES (10005, 1,  60);
INSERT INTO s_inventory VALUES (10006, 3,  40);
INSERT INTO s_inventory VALUES (10007, 2,  25);
COMMIT;

-- Kiem tra du lieu
SELECT 'S_REGION'   AS bang, COUNT(*) AS so_dong FROM s_region   UNION ALL
SELECT 'S_DEPT',              COUNT(*)             FROM s_dept     UNION ALL
SELECT 'S_WAREHOUSE',         COUNT(*)             FROM s_warehouse UNION ALL
SELECT 'S_PRODUCT',           COUNT(*)             FROM s_product   UNION ALL
SELECT 'S_EMP',               COUNT(*)             FROM s_emp       UNION ALL
SELECT 'S_CUSTOMER',          COUNT(*)             FROM s_customer  UNION ALL
SELECT 'S_ORD',               COUNT(*)             FROM s_ord       UNION ALL
SELECT 'S_ITEM',              COUNT(*)             FROM s_item      UNION ALL
SELECT 'S_INVENTORY',         COUNT(*)             FROM s_inventory;


-- BAI 2: TRUY VAN DU LIEU CO BAN

-- Cau 1: Ten va ma khach hang, sap giam dan theo ma
SELECT name AS "Ten khach hang",
       id   AS "Ma khach hang"
FROM s_customer
ORDER BY id DESC;

-- Cau 2: Ho ten nhan vien phong 10 va 50, sap theo ten
SELECT first_name || ' ' || last_name AS "Employees",
       dept_id
FROM s_emp
WHERE dept_id IN (10, 50)
ORDER BY first_name;

-- Cau 3: Nhan vien co ten chua chu 'S'
SELECT last_name, first_name
FROM s_emp
WHERE first_name LIKE '%S%'
   OR last_name  LIKE '%S%';

-- Cau 4: Nhan vien co ngay bat dau tu 14/5/1990 den 26/5/1991
SELECT userid, start_date
FROM s_emp
WHERE start_date BETWEEN TO_DATE('14/05/1990','DD/MM/YYYY')
                     AND TO_DATE('26/05/1991','DD/MM/YYYY');

-- Cau 5: Nhan vien luong tu 1000 den 2000
SELECT last_name, salary
FROM s_emp
WHERE salary BETWEEN 1000 AND 2000;

-- Cau 6: Nhan vien phong 31,42,50 co luong tren 1350
SELECT last_name || ' ' || first_name AS "Employee Name",
       salary AS "Monthly Salary"
FROM s_emp
WHERE dept_id IN (31, 42, 50)
  AND salary > 1350;

-- Cau 7: Nhan vien tuyen trong nam 1991
SELECT last_name, start_date
FROM s_emp
WHERE TO_CHAR(start_date, 'YYYY') = '1991';

-- Cau 8: Nhan vien KHONG phai nguoi quan ly
SELECT last_name, first_name
FROM s_emp
WHERE id NOT IN (
    SELECT DISTINCT manager_id
    FROM s_emp
    WHERE manager_id IS NOT NULL
);

-- Cau 9: San pham ten bat dau bang 'Pro', sap abc
SELECT name
FROM s_product
WHERE name LIKE 'Pro%'
ORDER BY name ASC;

-- Cau 10: San pham co mo ta chua tu 'bicycle' (khong phan biet hoa/thuong)
SELECT name, short_desc
FROM s_product
WHERE LOWER(short_desc) LIKE '%bicycle%';

-- Cau 11: Hien thi tat ca short_desc
SELECT short_desc
FROM s_product;

-- Cau 12: Ten nhan vien va chuc vu trong ngoac don
SELECT last_name || ' ' || first_name || ' (' || title || ')' AS "Nhan vien"
FROM s_emp;


-- BAI 3: CAC LOAI HAM TRONG SQL

-- Cau 1: Luong tang 15%, lam tron 2 chu so
SELECT id,
       last_name,
       ROUND(salary * 1.15, 2) AS "Luong moi"
FROM s_emp;

-- Cau 2: Ngay xet tang luong (thu Hai sau 6 thang), dinh dang chu
SELECT last_name,
       start_date,
       TO_CHAR(
           NEXT_DAY(ADD_MONTHS(start_date, 6), 'MONDAY'),
           'Ddspth "of" Month YYYY'
       ) AS "Ngay xet tang luong"
FROM s_emp;

-- Cau 3: San pham chua 'ski' (khong phan biet hoa/thuong)
SELECT name
FROM s_product
WHERE LOWER(name) LIKE '%ski%';

-- Cau 4: So thang tham nien, sap tang dan
SELECT last_name,
       ROUND(MONTHS_BETWEEN(SYSDATE, start_date)) AS "So thang tham nien"
FROM s_emp
ORDER BY MONTHS_BETWEEN(SYSDATE, start_date) ASC;

-- Cau 5: Co bao nhieu nguoi quan ly?
SELECT COUNT(DISTINCT manager_id) AS "So nguoi quan ly"
FROM s_emp
WHERE manager_id IS NOT NULL;

-- Cau 6: Gia tri don hang cao nhat va thap nhat
SELECT MAX(total) AS "Highest",
       MIN(total) AS "Lowest"
FROM s_ord;

-- BAI 4: PHEP KET (JOIN)

-- Cau 1: San pham trong don hang 101
SELECT p.name,
       p.id,
       i.quantity AS "ORDERED"
FROM s_product p, s_item i
WHERE p.id = i.product_id
  AND i.ord_id = 101;

-- Cau 2: Tat ca khach hang ke ca chua dat hang (OUTER JOIN)
-- Cach Oracle (+)
SELECT c.id AS "Ma khach hang",
       o.id AS "Ma don hang"
FROM s_customer c, s_ord o
WHERE c.id = o.customer_id(+)
ORDER BY c.id;

-- Cach ANSI (LEFT JOIN)
SELECT c.id AS "Ma khach hang",
       o.id AS "Ma don hang"
FROM s_customer c LEFT JOIN s_ord o ON c.id = o.customer_id
ORDER BY c.id;

-- Cau 3: Don hang tri gia tren 100000
SELECT o.customer_id,
       i.product_id,
       i.quantity
FROM s_ord o, s_item i
WHERE o.id = i.ord_id
  AND o.total > 100000;

-- BAI 5: HAM GOP NHOM (GROUP BY / HAVING)

-- Cau 1: Moi quan ly quan ly bao nhieu nhan vien?
SELECT manager_id AS "Ma quan ly",
       COUNT(id)  AS "So nhan vien"
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id
ORDER BY manager_id;

-- Cau 2: Quan ly quan ly tu 2 nhan vien tro len
SELECT manager_id AS "Ma quan ly",
       COUNT(id)  AS "So nhan vien"
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING COUNT(id) >= 2;

-- Cau 3: So phong ban moi vung
SELECT r.id   AS "Ma vung",
       r.name AS "Ten vung",
       COUNT(d.id) AS "So phong ban"
FROM s_region r, s_dept d
WHERE r.id = d.region_id
GROUP BY r.id, r.name
ORDER BY r.id;

-- Cau 4: So don dat hang moi khach
SELECT c.name       AS "Ten khach hang",
       COUNT(o.id)  AS "So don dat hang"
FROM s_customer c, s_ord o
WHERE c.id = o.customer_id
GROUP BY c.id, c.name
ORDER BY c.name;

-- Cau 5: Khach hang dat hang nhieu nhat
SELECT c.name, COUNT(o.id) AS "So don hang"
FROM s_customer c, s_ord o
WHERE c.id = o.customer_id
GROUP BY c.id, c.name
HAVING COUNT(o.id) = (
    SELECT MAX(COUNT(id))
    FROM s_ord
    GROUP BY customer_id
);

-- Cau 6: Khach hang co tong tien mua lon nhat
SELECT c.name, SUM(o.total) AS "Tong tien"
FROM s_customer c, s_ord o
WHERE c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total) = (
    SELECT MAX(SUM(total))
    FROM s_ord
    GROUP BY customer_id
);

-- BAI 6: TRUY VAN CON (SUBQUERY)

-- Cau 1: Nhan vien cung phong voi 'Lan' (loai Lan ra)
SELECT last_name, first_name, start_date
FROM s_emp
WHERE dept_id IN (
    SELECT dept_id FROM s_emp WHERE first_name = 'Lan'
)
AND first_name != 'Lan';

-- Cau 2: Nhan vien co luong tren muc trung binh
SELECT id, last_name, first_name, userid
FROM s_emp
WHERE salary > (SELECT AVG(salary) FROM s_emp);

-- Cau 3: Luong tren trung binh VA ten chua ky tu 'L'
SELECT id, last_name, first_name
FROM s_emp
WHERE salary > (SELECT AVG(salary) FROM s_emp)
  AND (UPPER(first_name) LIKE '%L%'
    OR UPPER(last_name)  LIKE '%L%');

-- Cau 4a: Khach hang chua bao gio dat hang (NOT IN)
SELECT name
FROM s_customer
WHERE id NOT IN (
    SELECT DISTINCT customer_id
    FROM s_ord
    WHERE customer_id IS NOT NULL
);

-- Cau 4b: Khach hang chua bao gio dat hang (NOT EXISTS - khuyen dung)
SELECT c.name
FROM s_customer c
WHERE NOT EXISTS (
    SELECT 1 FROM s_ord o WHERE o.customer_id = c.id
);

