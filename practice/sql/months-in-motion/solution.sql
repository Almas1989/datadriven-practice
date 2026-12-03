select
    extract(months from transaction_date) as month
    , count(distinct user_id) as unique_users
    , count(transaction_id) as total_transactions
 from transactions 
 where total_amount > 50
 group by extract(months from transaction_date)
