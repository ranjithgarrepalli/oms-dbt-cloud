{{ config(materialized='table') }}

SELECT      CUSTOMERID,
            FIRSTNAME,
            LASTNAME,
            EMAIL,
            PHONE,
            ADDRESS,
            CITY,
            STATE,
            ZIPCODE,
            UPDATED_AT,
            CONCAT(c.firstname, '', c.lastname) as CUSTOMER_NAME
FROM        {{ source('landing', 'customers')}} c