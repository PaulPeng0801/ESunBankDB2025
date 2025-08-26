-- Select 預存程序 (依公司代號查詢)
CREATE PROCEDURE dbo.SelectMonthlyRevenueByCompany
    @CompanyCode NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM dbo.MonthlyRevenue
    WHERE CompanyCode = @CompanyCode
    ORDER BY DataYearMonth;
END;