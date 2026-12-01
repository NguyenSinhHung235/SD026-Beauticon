USE VongTayNu;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
BEGIN TRY
    BEGIN TRANSACTION;

    -- 1. Doi ten cac mau co chua 'Bac' (khong phan biet hoa thuong) thanh 'Kem sua'
    UPDATE dbo.bien_the_mau_sac
    SET ten_mau_sac = N'Kem sữa',
        ma_mau = N'#F3E8D8',
        mo_ta = N'Màu sợi kem nhẹ nhàng'
    WHERE ten_mau_sac LIKE N'%bạc%' OR ten_mau_sac LIKE N'%Bạc%';

    -- 2. Neu van con dong 'Kem sua' trung thi gop bien_the ve id_mau_sac nho nhat cua 'Kem sua'
    DECLARE @keepKem BIGINT = (SELECT TOP 1 id_mau_sac FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Kem sữa' ORDER BY id_mau_sac);
    IF @keepKem IS NOT NULL
    BEGIN
        UPDATE dbo.san_pham_bien_the
        SET id_mau_sac = @keepKem
        WHERE id_mau_sac IN (SELECT id_mau_sac FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Kem sữa' AND id_mau_sac <> @keepKem);

        DELETE FROM dbo.bien_the_mau_sac
        WHERE ten_mau_sac = N'Kem sữa' AND id_mau_sac <> @keepKem;
    END

    -- 3. Bo sung bo mau soi dan sach se
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Nâu sáp')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Nâu sáp', N'#8B5E3C', N'Màu sợi sáp nâu ấm');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Kem sữa')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Kem sữa', N'#F3E8D8', N'Màu sợi kem nhẹ nhàng');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Hồng phấn')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Hồng phấn', N'#EAB6C6', N'Màu sợi hồng phấn dịu mắt');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Xanh rêu')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Xanh rêu', N'#5E7A5B', N'Màu sợi xanh rêu tự nhiên');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Xanh ngọc')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Xanh ngọc', N'#6CB7A4', N'Màu sợi xanh ngọc thanh mát');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Xanh biển')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Xanh biển', N'#397DA7', N'Màu sợi xanh biển nổi bật');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Vàng nghệ')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Vàng nghệ', N'#D9A441', N'Màu sợi vàng ấm áp');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Cam đào')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Cam đào', N'#E29578', N'Màu sợi cam đào tươi tắn');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Đỏ son')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Đỏ son', N'#B83A4B', N'Màu sợi đỏ son cổ điển');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Tím lavender')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Tím lavender', N'#A78ABF', N'Màu sợi tím pastel');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Nâu hổ phách')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Nâu hổ phách', N'#A9774F', N'Màu sợi nâu hổ phách');
    IF NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Xám khói')
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta) VALUES (N'Xám khói', N'#7D8590', N'Màu sợi xám khói tối giản');

    -- 4. Neu con bien the nao tro toi mau bi xoa/thieu, gan ve 'Nau sap'
    DECLARE @defaultColorId BIGINT = (SELECT TOP 1 id_mau_sac FROM dbo.bien_the_mau_sac WHERE ten_mau_sac = N'Nâu sáp' ORDER BY id_mau_sac);
    IF @defaultColorId IS NOT NULL
    BEGIN
        UPDATE dbo.san_pham_bien_the
        SET id_mau_sac = @defaultColorId
        WHERE id_mau_sac IS NULL
           OR NOT EXISTS (SELECT 1 FROM dbo.bien_the_mau_sac m WHERE m.id_mau_sac = dbo.san_pham_bien_the.id_mau_sac);
    END

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO
