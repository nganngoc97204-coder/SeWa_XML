(: XQuery 09 - Loc khach hang than thiet :)

let $kh := db:get("SeWa_XML", "KhachHang.xml")
//KhachHang

let $ds :=
  for $k in $kh
  where $k/DiemTichLuy >= 100
  order by xs:decimal($k/DiemTichLuy) descending
  return
    <KhachHang>
      {$k/@*}
      {$k/*}
      <PhanNhom>Thân thiết</PhanNhom>
    </KhachHang>

return
  <DanhSachKhachHangThanThiet>
    <TongKhachHang>{count($kh)}</TongKhachHang>
    <SoKhachHangThanThiet>
      {count($ds)}
    </SoKhachHangThanThiet>
    <DanhSach>{$ds}</DanhSach>
  </DanhSachKhachHangThanThiet>