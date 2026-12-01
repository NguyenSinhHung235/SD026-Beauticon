USE VongTayNu;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
BEGIN TRY
    BEGIN TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM dbo.chat_lieu WHERE ten_chat_lieu = N'Sợi sáp đan tay')
        INSERT INTO dbo.chat_lieu(ten_chat_lieu, mo_ta, trang_thai)
        VALUES (N'Sợi sáp đan tay', N'Dây sáp bền màu, chống thấm nước, đan thủ công', 1);
    ELSE
        UPDATE dbo.chat_lieu
        SET mo_ta = N'Dây sáp bền màu, chống thấm nước, đan thủ công', trang_thai = 1
        WHERE ten_chat_lieu = N'Sợi sáp đan tay';

    IF NOT EXISTS (SELECT 1 FROM dbo.chat_lieu WHERE ten_chat_lieu = N'Dây dù Macrame')
        INSERT INTO dbo.chat_lieu(ten_chat_lieu, mo_ta, trang_thai)
        VALUES (N'Dây dù Macrame', N'Sợi macrame mềm mại, thắt nút tỉ mỉ handmade', 1);
    ELSE
        UPDATE dbo.chat_lieu
        SET mo_ta = N'Sợi macrame mềm mại, thắt nút tỉ mỉ handmade', trang_thai = 1
        WHERE ten_chat_lieu = N'Dây dù Macrame';

    IF NOT EXISTS (SELECT 1 FROM dbo.chat_lieu WHERE ten_chat_lieu = N'Sợi cotton tết tay')
        INSERT INTO dbo.chat_lieu(ten_chat_lieu, mo_ta, trang_thai)
        VALUES (N'Sợi cotton tết tay', N'Sợi cotton tự nhiên, nhẹ tay, thân thiện da tay', 1);
    ELSE
        UPDATE dbo.chat_lieu
        SET mo_ta = N'Sợi cotton tự nhiên, nhẹ tay, thân thiện da tay', trang_thai = 1
        WHERE ten_chat_lieu = N'Sợi cotton tết tay';

    DECLARE @clMacrame INT = (SELECT TOP 1 id_chat_lieu FROM dbo.chat_lieu WHERE ten_chat_lieu = N'Sợi sáp đan tay' ORDER BY id_chat_lieu);
    IF @clMacrame IS NOT NULL
    BEGIN
        UPDATE dbo.san_pham
        SET id_chat_lieu = @clMacrame
        WHERE id_chat_lieu IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.chat_lieu c WHERE c.id_chat_lieu = dbo.san_pham.id_chat_lieu);
    END

    IF OBJECT_ID(N'dbo.thanh_toan', N'U') IS NOT NULL
    BEGIN
        IF COL_LENGTH(N'dbo.thanh_toan', N'duong_dan_qr') IS NULL
            EXEC(N'ALTER TABLE dbo.thanh_toan ADD duong_dan_qr NVARCHAR(1000) NULL');
        IF COL_LENGTH(N'dbo.thanh_toan', N'noi_dung_ck') IS NULL
            EXEC(N'ALTER TABLE dbo.thanh_toan ADD noi_dung_ck NVARCHAR(200) NULL');
        IF COL_LENGTH(N'dbo.thanh_toan', N'ngan_hang') IS NULL
            EXEC(N'ALTER TABLE dbo.thanh_toan ADD ngan_hang VARCHAR(50) NULL');
    END

    UPDATE dbo.san_pham
    SET ten_san_pham = CASE
            WHEN id_san_pham = 1 THEN N'Vòng Tay Charm Nút Thắt Bình An'
            WHEN id_san_pham = 2 THEN N'Vòng Tay Charm Macrame Pastel'
            WHEN id_san_pham = 3 THEN N'Vòng Tay Charm Dây Tết Thủ Công'
            ELSE REPLACE(REPLACE(REPLACE(ten_san_pham, N'Handmade Sợi Đan', N'Handmade'), N'Đá Hồng', N'Sợi Đan Pastel'), N'Charm Trái Tim', N'Nút Thắt May Mắn')
        END,
        mo_ta = N'Sản phẩm đan thủ công 100% từ sợi sáp/macrame cao cấp, nút thắt chắc chắn, giá mặc định 250.000đ.'
    WHERE trang_thai IN (0, 1);

    UPDATE dbo.san_pham_bien_the
    SET gia_ban = 250000.00,
        phu_phi_bien_the = 0.00;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO
