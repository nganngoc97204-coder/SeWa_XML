(: XQuery 01 - Thong ke tong quan he thong SeWa :)

let $dm := db:get("SeWa_XML", "DanhMuc.xml")
let $sp := db:get("SeWa_XML", "SanPham.xml")
let $kh := db:get("SeWa_XML", "KhachHang.xml")
let $hd := db:get("SeWa_XML", "HoaDon.xml")
let $pn := db:get("SeWa_XML", "PhieuNhap.xml")

return
  <ThongKeTongQuan>
    <TongDanhMuc>{count($dm//DanhMuc)}</TongDanhMuc>
    <TongSanPham>{count($sp//SanPham)}</TongSanPham>
    <TongBienThe>{count($sp//BienThe)}</TongBienThe>
    <TongKhachHang>{count($kh//KhachHang)}</TongKhachHang>
    <TongHoaDon>{count($hd//HoaDon)}</TongHoaDon>
    <TongPhieuNhap>{count($pn//PhieuNhap)}</TongPhieuNhap>
  </ThongKeTongQuan>