(: XQuery 12 - Loc hoa don gia tri cao :)

let $hd := db:get("SeWa_XML", "HoaDon.xml")
//HoaDon

let $nguong := 500000

let $ds :=
  for $h in $hd
  let $thanhTien :=
    xs:decimal($h/TongTien) - sum($h/GiamGia)
  where $thanhTien >= $nguong
    and $h/TrangThai = ("1", "Đã thanh toán")
  order by $thanhTien descending
  return
    <HoaDon>
      {$h/@*}
      {$h/MaKH}
      {$h/MaNV}
      {$h/NgayLap}
      {$h/TongTien}
      {$h/GiamGia}
      <ThanhTien>{$thanhTien}</ThanhTien>
    </HoaDon>

return
  <BaoCaoHoaDonGiaTriCao>
    <NguongGiaTri>{$nguong}</NguongGiaTri>
    <TongHoaDon>{count($ds)}</TongHoaDon>
    <DanhSach>{$ds}</DanhSach>
  </BaoCaoHoaDonGiaTriCao>