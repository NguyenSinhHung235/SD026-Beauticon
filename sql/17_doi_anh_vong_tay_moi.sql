USE VongTayNu;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
BEGIN TRY
    BEGIN TRANSACTION;

    -- Cap nhat tat ca dong hinh_anh_sp cua san pham #1 hoac dang tro toi charm-01.svg / everyday-bracelet-01.png
    UPDATE dbo.hinh_anh_sp
    SET duong_dan_anh = N'/uploads/everyday-bracelet-01.png'
    WHERE id_san_pham = 1
       OR duong_dan_anh LIKE N'%charm-01%'
       OR duong_dan_anh LIKE N'%everyday-bracelet%';

    -- Neu san pham #1 chua co dong nao trong dbo.hinh_anh_sp thi them moi
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 1)
       AND NOT EXISTS (SELECT 1 FROM dbo.hinh_anh_sp WHERE id_san_pham = 1)
    BEGIN
        INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh)
        VALUES (1, N'/uploads/everyday-bracelet-01.png', 1);
    END

    -- Dam bao chi co 1 anh chinh cho san pham #1
    DECLARE @mainId BIGINT = (
        SELECT TOP 1 id_anh
        FROM dbo.hinh_anh_sp
        WHERE id_san_pham = 1
        ORDER BY anh_chinh DESC, id_anh ASC
    );
    IF @mainId IS NOT NULL
    BEGIN
        UPDATE dbo.hinh_anh_sp
        SET anh_chinh = CASE WHEN id_anh = @mainId THEN 1 ELSE 0 END
        WHERE id_san_pham = 1;
    END

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO
