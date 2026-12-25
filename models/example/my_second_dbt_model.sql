
  create or replace   view DEMO.dbt_ksaxena.my_second_dbt_model
  
  
  
  
  as (
    -- Use the `ref` function to select from other models

select *
from DEMO.dbt_ksaxena.my_first_dbt_model
where id = 1
  );

