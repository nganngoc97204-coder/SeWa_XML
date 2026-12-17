(: XQuery 08 - Tinh gia tri hang ton kho :)

let $bt := db:get("SeWa_XML", "SanPham.xml")
//BienThe

let $tongGiaNhap :=
  sum(
    for $b in $bt
    return
      xs:decimal($b/GiaNhap)
      * xs:integer($b/SoLuongTon)
  )

let $tongGiaBan :=
  sum(
    for $b in $bt
    return
      xs:decimal($b/GiaBan)
      * xs:integer($b/SoLuongTon)
  )

return
  <BaoCaoGiaTriTonKho>
    <TongBienThe>{count($bt)}</TongBienThe>
    <TongSoLuong>{sum($bt/SoLuongTon)}</TongSoLuong>

    <GiaTriTheoGiaNhap>
      {$tongGiaNhap}
    </GiaTriTheoGiaNhap>

    <GiaTriTheoGiaBan>
      {$tongGiaBan}
    </GiaTriTheoGiaBan>

    <LoiNhuanGopDuKien>
      {$tongGiaBan - $tongGiaNhap}
    </LoiNhuanGopDuKien>
  </BaoCaoGiaTriTonKho>