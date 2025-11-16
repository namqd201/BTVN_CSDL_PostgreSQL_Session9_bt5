-- Tạo Stored Procedure

CREATE OR REPLACE FUNCTION calculate_total_sales(
    start_date DATE,
    end_date DATE
) 
RETURNS NUMERIC(10, 2) AS $$
DECLARE
    total_sales_result NUMERIC(10, 2); -- Khai báo biến cục bộ để lưu trữ kết quả
BEGIN
    -- Tính tổng amount trong khoảng thời gian đã cho
    SELECT 
        COALESCE(SUM(amount), 0) -- Dùng COALESCE để trả về 0 nếu không có bản ghi nào khớp
    INTO 
        total_sales_result
    FROM 
        Sales
    WHERE 
        sale_date BETWEEN start_date AND end_date;
        
    RETURN total_sales_result; -- Trả về kết quả
END;
$$ LANGUAGE plpgsql;

SELECT 
    calculate_total_sales('2023-11-01', '2023-11-30') AS total_sales_november;