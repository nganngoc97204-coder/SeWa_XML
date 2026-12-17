(: XQuery 15 - Bao cao tong hop kinh doanh SeWa :)

let $dm := db:get("SeWa_XML", "DanhMuc.xml")
//DanhMuc

let $sp := db:get("SeWa_XML", "SanPham.xml")
//SanPham

let $bt := $sp//BienThe

let $kh := db:get("SeWa_XML", "KhachHang.xml")
//KhachHang

let $hd := db:get("SeWa_XML", "HoaDon.xml")
//HoaDon

let $pn := db:get("SeWa_XML", "PhieuNhap.xml")
//PhieuNhap

let $hdDaThanhToan :=
  $hd[TrangThai = ("1", "Đã thanh toán")]

let $tongTien := sum($hdDaThanhToan/TongTien)
let $giamGia := sum($hdDaThanhToan/GiamGia)
let $doanhThu := $tongTien - $giamGia

return
  <BaoCaoTongHop HeThong="SeWa">

    <ThongTinBaoCao>
      <TenBaoCao>
        Báo cáo tổng hợp hoạt động kinh doanh
      </TenBaoCao>
      <NgayLap>{current-date()}</NgayLap>
    </ThongTinBaoCao>

    <QuanLyDanhMuc>
      <TongDanhMuc>{count($dm)}</TongDanhMuc>
      <DangHoatDong>
        {count($dm[TrangThai = 1])}
      </DangHoatDong>
      <NgungHoatDong>
        {count($dm[TrangThai = 0])}
      </NgungHoatDong>
    </QuanLyDanhMuc>

    <QuanLySanPham>
      <TongSanPham>{count($sp)}</TongSanPham>
      <TongBienThe>{count($bt)}</TongBienThe>
      <TongTonKho>
        {sum($bt/SoLuongTon)}
      </TongTonKho>
      <SapHetHang>
        {count($bt[SoLuongTon <= 5])}
      </SapHetHang>
    </QuanLySanPham>

    <QuanLyKhachHang>
      <TongKhachHang>{count($kh)}</TongKhachHang>
      <TongDiemTichLuy>
        {sum($kh/DiemTichLuy)}
      </TongDiemTichLuy>
      <DiemTrungBinh>
        {
          if (exists($kh/DiemTichLuy))
          then avg($kh/DiemTichLuy)
          else 0
        }
      </DiemTrungBinh>
      <KhachHangThanThiet>
        {count($kh[DiemTichLuy >= 100])}
      </KhachHangThanThiet>
    </QuanLyKhachHang>

    <QuanLyBanHang>
      <TongHoaDon>{count($hd)}</TongHoaDon>
      <DaThanhToan>
        {count($hdDaThanhToan)}
      </DaThanhToan>
      <TongTienTruocGiamGia>
        {$tongTien}
      </TongTienTruocGiamGia>
      <TongGiamGia>{$giamGia}</TongGiamGia>
      <TongDoanhThu>{$doanhThu}</TongDoanhThu>
    </QuanLyBanHang>

    <QuanLyNhapHang>
      <TongPhieuNhap>{count($pn)}</TongPhieuNhap>
      <TongSoLuongNhap>
        {sum($pn//SoLuong)}
      </TongSoLuongNhap>
      <TongGiaTriNhap>
        {sum($pn/TongTien)}
      </TongGiaTriNhap>
    </QuanLyNhapHang>

  </BaoCaoTongHop>