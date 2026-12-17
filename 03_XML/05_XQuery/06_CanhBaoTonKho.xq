(: XQuery 06 - Canh bao bien the sap het hang :)

let $sp := db:get("SeWa_XML", "SanPham.xml")
//SanPham

let $nguong := 5

let $ds :=
  for $s in $sp
  for $b in $s//BienThe
  where $b/SoLuongTon <= $nguong
  order by xs:integer($b/SoLuongTon) ascending
  return
    <CanhBao MaSP="{$s/@MaSP}"
             MaBT="{$b/@MaBT}">
      {$s/TenSP}
      {$b/KichThuoc}
      {$b/MauSac}
      {$b/SoLuongTon}
      <MucCanhBao>
        {
          if ($b/SoLuongTon = 0)
          then "Hết hàng"
          else "Sắp hết hàng"
        }
      </MucCanhBao>
    </CanhBao>

return
  <BaoCaoCanhBaoTonKho>
    <NguongCanhBao>{$nguong}</NguongCanhBao>
    <TongCanhBao>{count($ds)}</TongCanhBao>
    <DanhSach>{$ds}</DanhSach>
  </BaoCaoCanhBaoTonKho>