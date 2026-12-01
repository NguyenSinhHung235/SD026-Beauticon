USE VongTayNu;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
BEGIN TRY
    BEGIN TRANSACTION;

    IF COL_LENGTH(N'dbo.chi_tiet_gio_hang', N'ghi_chu_kich_thuoc') IS NULL
        EXEC(N'ALTER TABLE dbo.chi_tiet_gio_hang ADD ghi_chu_kich_thuoc NVARCHAR(300) NULL');

    IF COL_LENGTH(N'dbo.don_hang_chi_tiet', N'ghi_chu_kich_thuoc') IS NULL
        EXEC(N'ALTER TABLE dbo.don_hang_chi_tiet ADD ghi_chu_kich_thuoc NVARCHAR(300) NULL');

    IF COL_LENGTH(N'dbo.don_hang', N'ghi_chu') IS NULL
        EXEC(N'ALTER TABLE dbo.don_hang ADD ghi_chu NVARCHAR(1000) NULL');

    -- Loại bỏ mọi ràng buộc CHECK cũ trên ghi_chu / ghi_chu_kich_thuoc nếu từng được tạo sai
    DECLARE @sqlDrop NVARCHAR(MAX) = N'';
    SELECT @sqlDrop += N'ALTER TABLE ' + QUOTENAME(OBJECT_SCHEMA_NAME(parent_object_id)) + N'.' + QUOTENAME(OBJECT_NAME(parent_object_id))
                    + N' DROP CONSTRAINT ' + QUOTENAME(name) + N';' + CHAR(10)
    FROM sys.check_constraints
    WHERE definition LIKE N'%ghi_chu%';

    IF LEN(@sqlDrop) > 0
        EXEC sp_executesql @sqlDrop;

    COMMIT TRANSACTION;
    PRINT N'Đã chuẩn hóa cột ghi chú kích thước và ghi chú đơn hàng.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO
