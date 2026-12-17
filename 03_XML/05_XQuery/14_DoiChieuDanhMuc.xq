(: XQuery 14 - Kiem tra tinh toan ven du lieu :)

let $dm := db:get("SeWa_XML", "DanhMuc.xml")
//DanhMuc

let $sp := db:get("SeWa_XML", "SanPham.xml")
//SanPham

let $loi :=
  for $s in $sp
  let $maDM := ($s/@MaDM, $s/MaDM)[1]
  where empty($dm[@MaDM = $maDM])
  return
    <SanPhamLoi MaSP="{$s/@MaSP}">
      {$s/TenSP}
      <MaDanhMuc>{data($maDM)}</MaDanhMuc>
      <Loi>Danh mục không tồn tại</Loi>
    </SanPhamLoi>

return
  <KiemTraToanVenDuLieu>
    <TongDanhMuc>{count($dm)}</TongDanhMuc>
    <TongSanPham>{count($sp)}</TongSanPham>

    <SoSanPhamHopLe>
      {count($sp) - count($loi)}
    </SoSanPhamHopLe>

    <SoSanPhamLoi>{count($loi)}</SoSanPhamLoi>

    <KetLuan>
      {
        if (empty($loi))
        then "Dữ liệu hợp lệ"
        else "Phát hiện lỗi liên kết danh mục"
      }
    </KetLuan>

    <DanhSachLoi>{$loi}</DanhSachLoi>
  </KiemTraToanVenDuLieu>