select      ORDERID, 
            ORDERITEMID, 
            PRODUCTID, 
            QUANTITY, 
            UNITPRICE, 
            QUANTITY * UNITPRICE AS TOTAL_PRICE,
            UPDATED_AT
from        {{ source('landing', 'orderitems') }}