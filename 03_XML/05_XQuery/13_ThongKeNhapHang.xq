(: XQuery 13 - Thong ke hoat dong nhap hang :)

let $pn := db:get("SeWa_XML", "PhieuNhap.xml")
//PhieuNhap

return
  <ThongKeNhapHang>
    <TongPhieuNhap>{count($pn)}</TongPhieuNhap>

    <TongSoLuongNhap>
      {sum($pn//SoLuong)}
    </TongSoLuongNhap>

    <TongGiaTriNhap>
      {sum($pn/TongTien)}
    </TongGiaTriNhap>

    <DanhSach>
      {
        for $p in $pn
        let $sl := sum($p//SoLuong)
        let $gt := sum($p/TongTien)
        order by $gt descending
        return
          <PhieuNhap>
            {$p/@*}
            {$p/MaNCC}
            {$p/MaNV}
            {$p/NgayNhap}
            <TongSoLuong>{$sl}</TongSoLuong>
            <TongGiaTri>{$gt}</TongGiaTri>
          </PhieuNhap>
      }
    </DanhSach>
  </ThongKeNhapHang>