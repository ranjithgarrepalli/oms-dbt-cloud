SELECT      o.ORDERID, 
            o.ORDERDATE, 
            o.CUSTOMERID, 
            o.EMPLOYEEID, 
            o.STOREID, 
            o.STATUS_CD,
            o.STATUS_DESC,
            COUNT(DISTINCT o.ORDERID) AS ORDER_COUNT,
            SUM(oi.TOTAL_PRICE) AS REVENUE,
            o.UPDATED_AT
FROM        {{ ref('orders_stg') }} o
JOIN        {{ ref('orderitems_stg') }} oi ON o.ORDERID = oi.ORDERID
GROUP BY    o.ORDERID, 
            o.ORDERDATE, 
            o.CUSTOMERID, 
            o.EMPLOYEEID, 
            o.STOREID, 
            o.STATUS_CD,
            o.STATUS_DESC,
            o.UPDATED_AT