CREATE TEMP TABLE t_customers (
  customer_id int PRIMARY KEY, name text NOT NULL
);
CREATE TEMP TABLE t_products (
  product_id int PRIMARY KEY, product text NOT NULL
);
CREATE TEMP TABLE t_orders (
  order_id int PRIMARY KEY,
  customer_id int REFERENCES t_customers,
  status text NOT NULL
);
CREATE TEMP TABLE t_items (
  order_id int REFERENCES t_orders,
  product_id int REFERENCES t_products,
  qty int NOT NULL CHECK (qty > 0),
  unit_price numeric(10,2) NOT NULL CHECK (unit_price > 0),
  PRIMARY KEY (order_id, product_id)
);

INSERT INTO t_customers VALUES
(1,'Asha'),(2,'Binu'),(3,'Diya'),(4,'Asha'),(5,'Neha'),(6,'Amal');
INSERT INTO t_products VALUES
(1,'Keyboard'),(2,'Mouse'),(3,'Cable'),(4,'Monitor'),(5,'Speaker');
INSERT INTO t_orders VALUES
(101,1,'Delivered'),(102,1,'Delivered'),(103,2,'Pending'),
(104,3,'Delivered'),(105,NULL,'Delivered'),(106,4,'Returned'),
(107,3,'Delivered');
INSERT INTO t_items VALUES
(101,1,1,1200),(101,2,2,500),(102,3,3,200),(103,4,1,9000),
(104,1,2,1100),(104,3,1,200),(105,2,1,550),(106,2,1,500),
(107,3,1,200),(107,2,2,500);


SELECT *
FROM t_customers AS c
JOIN t_orders AS o
ON c.customer_id = o.customer_id;



SELECT *
FROM t_customers AS c
LEFT JOIN t_orders AS o
ON c.customer_id = o.customer_id;



SELECT *
FROM t_customers AS c
FULL JOIN t_orders AS o
ON c.customer_id = o.customer_id


SELECT
	c.name,
	COUNT(o.order_id) FILTER (WHERE o.status = 'Delivered')
FROM t_customers AS c
LEFT JOIN t_orders AS o
	ON c.customer_id = o.customer_id
GROUP BY c.customer_id;


SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS delivered_orders
FROM t_customers AS c
LEFT JOIN t_orders AS o
    ON c.customer_id = o.customer_id
    AND o.status = 'Delivered'
GROUP BY c.customer_id
ORDER BY c.customer_id;




SELECT *
FROM t_items;

SELECT *
FROM t_products;


SELECT i.order_id,
		i.product_id,
		p.product,
		c.customer_id,
		i.qty,
		i.unit_price,
		SUM (i.qty * i.unit_price) AS total_amount
FROM t_items AS i
JOIN t_products AS p
	ON p.product_id = i.product_id
JOIN t_customers AS c
	ON c.customer_id = o.customer_id;




SELECT
    i.order_id,
    i.product_id,
    p.product,
    c.customer_id,
    i.qty,
    i.unit_price,
    i.qty * i.unit_price AS total_amount
FROM t_items AS i
JOIN t_products AS p
    ON p.product_id = i.product_id
JOIN t_orders AS o
    ON o.order_id = i.order_id
LEFT JOIN t_customers AS c
    ON c.customer_id = o.customer_id;
		
		

SELECT
    c.name,
    p.product,
    i.qty,
    i.unit_price AS selling_price,
    i.qty * i.unit_price AS line_total
FROM t_items AS i
JOIN t_products AS p
    ON i.product_id = p.product_id
JOIN t_orders AS o
    ON i.order_id = o.order_id
JOIN t_customers AS c
    ON o.customer_id = c.customer_id
WHERE i.order_id = 101;



























