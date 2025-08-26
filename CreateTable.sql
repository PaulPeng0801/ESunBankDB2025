CREATE TABLE dbo.MonthlyRevenue (
    ReportDate NVARCHAR(20),
    DataYearMonth NVARCHAR(20),
    CompanyCode NVARCHAR(20) PRIMARY KEY, -- •D¡‰
    CompanyName NVARCHAR(100),
    Industry NVARCHAR(50),
    CurrentMonthRevenue NVARCHAR(50),
    PreviousMonthRevenue NVARCHAR(50),
    LastYearSameMonthRevenue NVARCHAR(50),
    MonthOverMonthChange NVARCHAR(50),
    YearOverYearChange NVARCHAR(50),
    CurrentCumulativeRevenue NVARCHAR(50), 
    LastYearCumulativeRevenue NVARCHAR(50),
    PriorPeriodChange NVARCHAR(50),
    Notes NVARCHAR(300)
);