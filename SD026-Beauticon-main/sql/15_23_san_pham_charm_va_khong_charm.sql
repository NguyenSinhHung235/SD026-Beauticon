USE VongTayNu;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO
BEGIN TRY
    BEGIN TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM dbo.loai_san_pham WHERE ten_loai = N'Vòng tay')
        INSERT INTO dbo.loai_san_pham(ten_loai, trang_thai) VALUES (N'Vòng tay', 1);
    IF NOT EXISTS (SELECT 1 FROM dbo.loai_san_pham WHERE ten_loai = N'Vòng tay charm')
        INSERT INTO dbo.loai_san_pham(ten_loai, trang_thai) VALUES (N'Vòng tay charm', 1);

    DECLARE @loaiCharm BIGINT = (SELECT TOP 1 id_loai FROM dbo.loai_san_pham WHERE ten_loai = N'Vòng tay charm' ORDER BY id_loai);
    DECLARE @loaiKhongCharm BIGINT = (SELECT TOP 1 id_loai FROM dbo.loai_san_pham WHERE ten_loai = N'Vòng tay' ORDER BY id_loai);
    DECLARE @clId BIGINT = (SELECT TOP 1 id_chat_lieu FROM dbo.chat_lieu ORDER BY id_chat_lieu);
    IF @clId IS NULL
    BEGIN
        INSERT INTO dbo.chat_lieu(ten_chat_lieu, mo_ta, trang_thai) VALUES (N'Sợi sáp đan tay', N'Đan thủ công 100%', 1);
        SET @clId = SCOPE_IDENTITY();
    END

    DECLARE @mauId BIGINT = (SELECT TOP 1 id_mau_sac FROM dbo.bien_the_mau_sac ORDER BY id_mau_sac);
    IF @mauId IS NULL
    BEGIN
        INSERT INTO dbo.bien_the_mau_sac(ten_mau_sac, ma_mau, mo_ta, trang_thai) VALUES (N'Nâu sáp', N'#8B5E3C', N'Màu sợi sáp nâu ấm', 1);
        SET @mauId = SCOPE_IDENTITY();
    END

    DECLARE @sizeId BIGINT = (SELECT TOP 1 id_kich_thuoc FROM dbo.bien_the_kich_thuoc ORDER BY id_kich_thuoc);
    IF @sizeId IS NULL
    BEGIN
        INSERT INTO dbo.bien_the_kich_thuoc(ten_kich_thuoc, mo_ta, trang_thai) VALUES (N'Freesize', N'Kích thước tiêu chuẩn', 1);
        SET @sizeId = SCOPE_IDENTITY();
    END

    UPDATE dbo.san_pham_bien_the SET trang_thai = 0, so_luong_ton = 0 WHERE id_san_pham > 23;
    UPDATE dbo.san_pham SET trang_thai = 0 WHERE id_san_pham > 23;

    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 1)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Nút Thắt Bình An', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 01 • Vòng Tay Charm Nút Thắt Bình An — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 1;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (1, @loaiCharm, @clId, N'Vòng Tay Charm Nút Thắt Bình An', 15.0, N'Mã 01 • Vòng Tay Charm Nút Thắt Bình An — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 1)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (1, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 1;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 1;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (1, N'/uploads/everyday-bracelet-01.png', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 2)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Macrame Pastel', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 02 • Vòng Tay Charm Macrame Pastel — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 2;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (2, @loaiCharm, @clId, N'Vòng Tay Charm Macrame Pastel', 15.0, N'Mã 02 • Vòng Tay Charm Macrame Pastel — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 2)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (2, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 2;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 2;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (2, N'/uploads/charm-02.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 3)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Dây Tết Thủ Công', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 03 • Vòng Tay Charm Dây Tết Thủ Công — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 3;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (3, @loaiCharm, @clId, N'Vòng Tay Charm Dây Tết Thủ Công', 15.0, N'Mã 03 • Vòng Tay Charm Dây Tết Thủ Công — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 3)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (3, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 3;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 3;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (3, N'/uploads/charm-03.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 4)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Hạt Gỗ Trầm', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 04 • Vòng Tay Charm Hạt Gỗ Trầm — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 4;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (4, @loaiCharm, @clId, N'Vòng Tay Charm Hạt Gỗ Trầm', 15.0, N'Mã 04 • Vòng Tay Charm Hạt Gỗ Trầm — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 4)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (4, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 4;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 4;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (4, N'/uploads/charm-04.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 5)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Hoa Cúc Đan Tay', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 05 • Vòng Tay Charm Hoa Cúc Đan Tay — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 5;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (5, @loaiCharm, @clId, N'Vòng Tay Charm Hoa Cúc Đan Tay', 15.0, N'Mã 05 • Vòng Tay Charm Hoa Cúc Đan Tay — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 5)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (5, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 5;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 5;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (5, N'/uploads/charm-05.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 6)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Trăng Khuyết Sợi Sáp', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 06 • Vòng Tay Charm Trăng Khuyết Sợi Sáp — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 6;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (6, @loaiCharm, @clId, N'Vòng Tay Charm Trăng Khuyết Sợi Sáp', 15.0, N'Mã 06 • Vòng Tay Charm Trăng Khuyết Sợi Sáp — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 6)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (6, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 6;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 6;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (6, N'/uploads/charm-06.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 7)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Ngôi Sao May Mắn', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 07 • Vòng Tay Charm Ngôi Sao May Mắn — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 7;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (7, @loaiCharm, @clId, N'Vòng Tay Charm Ngôi Sao May Mắn', 15.0, N'Mã 07 • Vòng Tay Charm Ngôi Sao May Mắn — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 7)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (7, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 7;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 7;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (7, N'/uploads/charm-07.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 8)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Lá Cọ Macrame', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 08 • Vòng Tay Charm Lá Cọ Macrame — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 8;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (8, @loaiCharm, @clId, N'Vòng Tay Charm Lá Cọ Macrame', 15.0, N'Mã 08 • Vòng Tay Charm Lá Cọ Macrame — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 8)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (8, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 8;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 8;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (8, N'/uploads/charm-08.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 9)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Bướm Xinh Sợi Đan', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 09 • Vòng Tay Charm Bướm Xinh Sợi Đan — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 9;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (9, @loaiCharm, @clId, N'Vòng Tay Charm Bướm Xinh Sợi Đan', 15.0, N'Mã 09 • Vòng Tay Charm Bướm Xinh Sợi Đan — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 9)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (9, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 9;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 9;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (9, N'/uploads/charm-09.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 10)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Nơ Lụa Đan Tay', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 10 • Vòng Tay Charm Nơ Lụa Đan Tay — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 10;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (10, @loaiCharm, @clId, N'Vòng Tay Charm Nơ Lụa Đan Tay', 15.0, N'Mã 10 • Vòng Tay Charm Nơ Lụa Đan Tay — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 10)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (10, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 10;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 10;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (10, N'/uploads/charm-10.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 11)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Giọt Nước Thủy Tinh', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 11 • Vòng Tay Charm Giọt Nước Thủy Tinh — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 11;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (11, @loaiCharm, @clId, N'Vòng Tay Charm Giọt Nước Thủy Tinh', 15.0, N'Mã 11 • Vòng Tay Charm Giọt Nước Thủy Tinh — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 11)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (11, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 11;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 11;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (11, N'/uploads/charm-11.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 12)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Hạt Cườm Thủ Công', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 12 • Vòng Tay Charm Hạt Cườm Thủ Công — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 12;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (12, @loaiCharm, @clId, N'Vòng Tay Charm Hạt Cườm Thủ Công', 15.0, N'Mã 12 • Vòng Tay Charm Hạt Cườm Thủ Công — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 12)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (12, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 12;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 12;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (12, N'/uploads/charm-12.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 13)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Charm Mây Trời Macrame', id_loai = @loaiCharm, id_chat_lieu = @clId, mo_ta = N'Mã 13 • Vòng Tay Charm Mây Trời Macrame — Vòng đan handmade có charm thủ công, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 13;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (13, @loaiCharm, @clId, N'Vòng Tay Charm Mây Trời Macrame', 15.0, N'Mã 13 • Vòng Tay Charm Mây Trời Macrame — Vòng đan handmade có charm thủ công, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 13)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (13, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 13;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 13;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (13, N'/uploads/charm-13.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 14)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Sáp Nút Thắt Trơn', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 14 • Vòng Tay Sợi Sáp Nút Thắt Trơn — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 14;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (14, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Sáp Nút Thắt Trơn', 15.0, N'Mã 14 • Vòng Tay Sợi Sáp Nút Thắt Trơn — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 14)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (14, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 14;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 14;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (14, N'/uploads/khong-charm-01.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 15)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Dây Tết Macrame Cơ Bản', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 15 • Vòng Tay Dây Tết Macrame Cơ Bản — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 15;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (15, @loaiKhongCharm, @clId, N'Vòng Tay Dây Tết Macrame Cơ Bản', 15.0, N'Mã 15 • Vòng Tay Dây Tết Macrame Cơ Bản — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 15)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (15, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 15;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 15;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (15, N'/uploads/khong-charm-02.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 16)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Cotton Đan Chéo', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 16 • Vòng Tay Sợi Cotton Đan Chéo — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 16;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (16, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Cotton Đan Chéo', 15.0, N'Mã 16 • Vòng Tay Sợi Cotton Đan Chéo — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 16)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (16, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 16;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 16;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (16, N'/uploads/khong-charm-03.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 17)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Đan Nâu Ấm Tự Nhiên', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 17 • Vòng Tay Sợi Đan Nâu Ấm Tự Nhiên — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 17;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (17, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Đan Nâu Ấm Tự Nhiên', 15.0, N'Mã 17 • Vòng Tay Sợi Đan Nâu Ấm Tự Nhiên — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 17)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (17, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 17;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 17;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (17, N'/uploads/khong-charm-04.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 18)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Đan Xanh Rêu Thủ Công', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 18 • Vòng Tay Sợi Đan Xanh Rêu Thủ Công — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 18;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (18, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Đan Xanh Rêu Thủ Công', 15.0, N'Mã 18 • Vòng Tay Sợi Đan Xanh Rêu Thủ Công — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 18)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (18, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 18;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 18;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (18, N'/uploads/khong-charm-05.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 19)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Đan Kem Sữa Nhẹ Nhàng', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 19 • Vòng Tay Sợi Đan Kem Sữa Nhẹ Nhàng — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 19;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (19, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Đan Kem Sữa Nhẹ Nhàng', 15.0, N'Mã 19 • Vòng Tay Sợi Đan Kem Sữa Nhẹ Nhàng — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 19)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (19, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 19;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 19;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (19, N'/uploads/khong-charm-06.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 20)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Đan Đỏ Son Truyền Thống', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 20 • Vòng Tay Sợi Đan Đỏ Son Truyền Thống — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 20;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (20, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Đan Đỏ Son Truyền Thống', 15.0, N'Mã 20 • Vòng Tay Sợi Đan Đỏ Son Truyền Thống — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 20)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (20, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 20;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 20;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (20, N'/uploads/khong-charm-07.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 21)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Đan Xám Khói Tối Giản', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 21 • Vòng Tay Sợi Đan Xám Khói Tối Giản — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 21;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (21, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Đan Xám Khói Tối Giản', 15.0, N'Mã 21 • Vòng Tay Sợi Đan Xám Khói Tối Giản — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 21)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (21, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 21;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 21;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (21, N'/uploads/khong-charm-08.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 22)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Đan Vàng Nắng Handmade', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 22 • Vòng Tay Sợi Đan Vàng Nắng Handmade — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 22;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (22, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Đan Vàng Nắng Handmade', 15.0, N'Mã 22 • Vòng Tay Sợi Đan Vàng Nắng Handmade — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 22)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (22, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 22;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 22;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (22, N'/uploads/khong-charm-09.svg', 1);
    IF EXISTS (SELECT 1 FROM dbo.san_pham WHERE id_san_pham = 23)
        UPDATE dbo.san_pham SET ten_san_pham = N'Vòng Tay Sợi Đan Hồng Phấn Đan Tay', id_loai = @loaiKhongCharm, id_chat_lieu = @clId, mo_ta = N'Mã 23 • Vòng Tay Sợi Đan Hồng Phấn Đan Tay — Vòng đan handmade không charm tối giản, giá 250.000đ.', trang_thai = 1 WHERE id_san_pham = 23;
    ELSE
    BEGIN
        SET IDENTITY_INSERT dbo.san_pham ON;
        INSERT INTO dbo.san_pham(id_san_pham, id_loai, id_chat_lieu, ten_san_pham, trong_luong_gram, mo_ta, trang_thai)
        VALUES (23, @loaiKhongCharm, @clId, N'Vòng Tay Sợi Đan Hồng Phấn Đan Tay', 15.0, N'Mã 23 • Vòng Tay Sợi Đan Hồng Phấn Đan Tay — Vòng đan handmade không charm tối giản, giá 250.000đ.', 1);
        SET IDENTITY_INSERT dbo.san_pham OFF;
    END
    IF NOT EXISTS (SELECT 1 FROM dbo.san_pham_bien_the WHERE id_san_pham = 23)
        INSERT INTO dbo.san_pham_bien_the(id_san_pham, id_mau_sac, id_kich_thuoc, gia_ban, so_luong_ton, trang_thai)
        VALUES (23, @mauId, @sizeId, 250000.00, 50, 1);
    ELSE
        UPDATE dbo.san_pham_bien_the SET gia_ban = 250000.00, so_luong_ton = 50, trang_thai = 1 WHERE id_san_pham = 23;
    DELETE FROM dbo.hinh_anh_sp WHERE id_san_pham = 23;
    INSERT INTO dbo.hinh_anh_sp(id_san_pham, duong_dan_anh, anh_chinh) VALUES (23, N'/uploads/khong-charm-10.svg', 1);

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO