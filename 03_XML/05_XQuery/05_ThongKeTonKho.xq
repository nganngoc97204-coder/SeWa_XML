(: XQuery 05 - Thong ke so luong ton kho :)

let $sp := db:get("SeWa_XML", "SanPham.xml")
//SanPham

let $bt := $sp//BienThe

return
  <ThongKeTonKho>
    <TongSanPham>{count($sp)}</TongSanPham>
    <TongBienThe>{count($bt)}</TongBienThe>
    <TongTonKho>{sum($bt/SoLuongTon)}</TongTonKho>

    <DanhSach>
      {
        for $s in $sp
        let $ton := sum($s//BienThe/SoLuongTon)
        order by $ton descending
        return
          <SanPham MaSP="{$s/@MaSP}">
            {$s/TenSP}
            <SoBienThe>{count($s//BienThe)}</SoBienThe>
            <TongTonKho>{$ton}</TongTonKho>
          </SanPham>
      }
    </DanhSach>
  </ThongKeTonKho>