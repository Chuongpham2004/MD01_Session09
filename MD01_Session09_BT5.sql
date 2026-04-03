CREATE PROCEDURE calculate_total_sales(in start_date date, in end_date date, out total numeric)
    language plpgsql
as
$$
begin
    select sum(s.amount) into total from sales s where sale_date between start_date and end_date;
end;
$$;


DO
$$
    DECLARE
        total_sales numeric;
    BEGIN
        call calculate_total_sales('2025-01-01', '2026-01-01', total_sales);
        RAISE NOTICE 'Total Sales: %', total_sales;
    end;
$$;