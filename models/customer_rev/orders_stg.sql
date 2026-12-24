{{ 
    config(materialized ='table') 
}}
select      ORDERID, 
            ORDERDATE, 
            CUSTOMERID, 
            EMPLOYEEID, 
            STOREID, 
            STATUS AS STATUS_CD,
            CASE    
                WHEN    STATUS = '01' THEN 'In Progress'
                WHEN    STATUS = '02' THEN 'Completed'
                WHEN    STATUS = '03' THEN 'Canceled'
                ELSE NULL
            END AS STATUS_DESC,
            CASE 
                WHEN StoreId = 1000 THEN 'Online'
                ELSE 'in-Store'
            END AS ORDER_CHANNEL,    
            UPDATED_AT,
            current_timestamp as DBT_UPDATED_AT
FROM        {{ source('landing', 'orders') }}
