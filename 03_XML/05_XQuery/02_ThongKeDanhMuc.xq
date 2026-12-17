(: XQuery 02 - Thong ke trang thai danh muc :)

let $dm := db:get("SeWa_XML", "DanhMuc.xml")
//DanhMuc

return
  <ThongKeDanhMuc>
    <TongDanhMuc>{count($dm)}</TongDanhMuc>
    <DangHoatDong>
      {count($dm[TrangThai = 1])}
    </DangHoatDong>
    <NgungHoatDong>
      {count($dm[TrangThai = 0])}
    </NgungHoatDong>
    <DanhSach>
      {
        for $d in $dm
        order by $d/TenDM
        return
          <DanhMuc MaDM="{$d/@MaDM}">
            {$d/TenDM}
            <TrangThai>
              {
                if ($d/TrangThai = 1)
                then "Đang hoạt động"
                else "Ngừng hoạt động"
              }
            </TrangThai>
          </DanhMuc>
      }
    </DanhSach>
  </ThongKeDanhMuc>