(: XQuery 10 - Top 5 khach hang tich diem :)

let $kh := db:get("SeWa_XML", "KhachHang.xml")
//KhachHang

let $ds :=
  for $k in $kh
  order by xs:decimal($k/DiemTichLuy) descending
  return $k

return
  <Top5KhachHang>
    {
      for $k at $stt in subsequence($ds, 1, 5)
      return
        <KhachHang XepHang="{$stt}">
          {$k/@*}
          {$k/*}
        </KhachHang>
    }
  </Top5KhachHang>