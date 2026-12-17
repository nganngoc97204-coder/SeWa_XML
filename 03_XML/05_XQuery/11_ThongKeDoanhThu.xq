(: XQuery 11 - Thong ke doanh thu ban hang :)

let $hd := db:get("SeWa_XML", "HoaDon.xml")
//HoaDon

let $daThanhToan :=
  $hd[TrangThai = ("1", "Đã thanh toán")]

let $tongTien := sum($daThanhToan/TongTien)
let $giamGia := sum($daThanhToan/GiamGia)
let $doanhThu := $tongTien - $giamGia

return
  <ThongKeDoanhThu>
    <TongHoaDon>{count($hd)}</TongHoaDon>

    <HoaDonDaThanhToan>
      {count($daThanhToan)}
    </HoaDonDaThanhToan>

    <TongTienTruocGiamGia>
      {$tongTien}
    </TongTienTruocGiamGia>

    <TongGiamGia>{$giamGia}</TongGiamGia>

    <TongDoanhThu>{$doanhThu}</TongDoanhThu>

    <DoanhThuTrungBinh>
      {
        if (count($daThanhToan) > 0)
        then round($doanhThu div count($daThanhToan), 2)
        else 0
      }
    </DoanhThuTrungBinh>
  </ThongKeDoanhThu>