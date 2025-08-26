-- Insert 預存程序
CREATE PROCEDURE dbo.InsertMonthlyRevenue
    @ReportDate NVARCHAR(20),
    @DataYearMonth NVARCHAR(20),
    @CompanyCode NVARCHAR(20),
    @CompanyName NVARCHAR(100),
    @Industry NVARCHAR(50),
    @CurrentMonthRevenue DECIMAL(18,2),
    @PreviousMonthRevenue DECIMAL(18,2),
    @LastYearSameMonthRevenue DECIMAL(18,2),
    @MonthOverMonthChange DECIMAL(10,2),
    @YearOverYearChange DECIMAL(10,2),
    @CurrentCumulativeRevenue DECIMAL(18,2),
    @LastYearCumulativeRevenue DECIMAL(18,2),
    @PriorPeriodChange DECIMAL(10,2),
    @Notes NVARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;

    -- 使用參數化 INSERT 避免 SQL Injection
    INSERT INTO dbo.MonthlyRevenue (
        ReportDate, DataYearMonth, CompanyCode, CompanyName, Industry,
        CurrentMonthRevenue, PreviousMonthRevenue, LastYearSameMonthRevenue,
        MonthOverMonthChange, YearOverYearChange, CurrentCumulativeRevenue,
        LastYearCumulativeRevenue, PriorPeriodChange, Notes
    )
    VALUES (
        @ReportDate, @DataYearMonth, @CompanyCode, @CompanyName, @Industry,
        @CurrentMonthRevenue, @PreviousMonthRevenue, @LastYearSameMonthRevenue,
        @MonthOverMonthChange, @YearOverYearChange, @CurrentCumulativeRevenue,
        @LastYearCumulativeRevenue, @PriorPeriodChange, @Notes
    );
END;