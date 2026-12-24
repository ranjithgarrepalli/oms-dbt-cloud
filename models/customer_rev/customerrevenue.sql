SELECT
    ord.CUSTOMERID,
    cs.CUSTOMER_NAME,
    SUM(ord.ORDER_COUNT) AS ORDER_COUNT,
    SUM(ord.REVENUE) AS REVENUE
FROM {{ ref('orders_fact') }} AS ord
JOIN {{ ref('customer_stg') }} AS cs
    ON ord.CUSTOMERID = cs.CUSTOMERID
GROUP BY
    ord.CUSTOMERID,
    cs.CUSTOMER_NAME        