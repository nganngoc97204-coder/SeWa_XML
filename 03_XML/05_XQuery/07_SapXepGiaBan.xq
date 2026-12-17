(: XQuery 07 - Sap xep bien the theo gia ban :)

let $sp := db:get("SeWa_XML", "SanPham.xml")
//SanPham

return
  <DanhSachGiaBan>
    {
      for $s in $sp
      for $b in $s//BienThe
      order by xs:decimal($b/GiaBan) descending
      return
        <BienThe MaSP="{$s/@MaSP}"
                 MaBT="{$b/@MaBT}">
          {$s/TenSP}
          {$b/KichThuoc}
          {$b/MauSac}
          {$b/GiaNhap}
          {$b/GiaBan}
          {$b/SoLuongTon}
        </BienThe>
    }
  </DanhSachGiaBan>