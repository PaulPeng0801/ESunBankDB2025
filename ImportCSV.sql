BULK INSERT dbo.MonthlyRevenue
FROM 'C:\Users\sup_paul\Desktop\PublicCompanyMonthlyRevenue.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK,
    KEEPNULLS
);

