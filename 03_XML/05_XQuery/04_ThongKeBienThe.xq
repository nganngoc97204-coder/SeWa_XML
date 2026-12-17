(: XQuery 04 - Thong ke bien the theo san pham :)

let $sp := db:get("SeWa_XML", "SanPham.xml")
//SanPham

return
  <ThongKeBienThe>
    <TongSanPham>{count($sp)}</TongSanPham>
    <TongBienThe>
      {count($sp//BienThe)}
    </TongBienThe>

    <DanhSach>
      {
        for $s in $sp
        let $bt := $s/DanhSachBienThe/BienThe
        order by count($bt) descending
        return
          <SanPham>
            {$s/@*}
            {$s/TenSP}
            <SoBienThe>{count($bt)}</SoBienThe>
          </SanPham>
      }
    </DanhSach>
  </ThongKeBienThe>