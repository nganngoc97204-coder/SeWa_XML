using Microsoft.Data.SqlClient;
using System;
using System.IO;
using System.Xml;
using SeWaFashion.Services;
using SeWaFashion.Data;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace SeWaFashion
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
            cboLoaiDuLieu.SelectedIndex = 0;
            BoSungCongCuXml();
            ThietKeGiaoDienSeWa();
        }

        private void label1_Click(object sender, EventArgs e)
        {

        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }


        private void btnKiemTraKetNoi_Click(object sender, EventArgs e)
        {
            string message;

            bool ketQua = DatabaseHelper.TestConnection(out message);

            lblTrangThai.Text = message;

            if (ketQua)
            {
                lblTrangThai.ForeColor = Color.DarkGreen;

                MessageBox.Show(
                    message,
                    "SeWa - Thông báo",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Information
                );
            }
            else
            {
                lblTrangThai.ForeColor = Color.DarkRed;

                MessageBox.Show(
                    message,
                    "SeWa - Lỗi kết nối",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error
                );
            }
        }


        private void btnChonXml_Click(object sender, EventArgs e)
        {
            using (OpenFileDialog dialog = new OpenFileDialog())
            {
                dialog.Title = "Chọn tài liệu XML của SeWa";

                dialog.Filter =
                    "Tài liệu XML (*.xml)|*.xml";

                dialog.Multiselect = false;

                if (dialog.ShowDialog() == DialogResult.OK)
                {
                    txtDuongDanXml.Text = dialog.FileName;

                    rtbKetQuaXml.Clear();
                }
            }
        }


        private void btnDocXml_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtDuongDanXml.Text))
            {
                MessageBox.Show(
                    "Vui lòng chọn file XML trước!",
                    "SeWa - Thông báo",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Warning);

                return;
            }

            try
            {
                XmlDocument document =
                    XmlService.DocXml(txtDuongDanXml.Text);

                using (StringWriter textWriter = new StringWriter())
                {
                    XmlWriterSettings settings =
                        new XmlWriterSettings();

                    settings.Indent = true;
                    settings.OmitXmlDeclaration = true;

                    using (XmlWriter writer = XmlWriter.Create(
                        textWriter, settings))
                    {
                        document.Save(writer);
                    }

                    rtbKetQuaXml.Text = textWriter.ToString();
                }

                MessageBox.Show(
                    "Đọc tài liệu XML thành công!",
                    "SeWa - Thông báo",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Information);
            }
            catch (Exception ex)
            {
                rtbKetQuaXml.Clear();

                MessageBox.Show(
                    "Lỗi đọc XML: " + ex.Message,
                    "SeWa - Lỗi",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error);
            }
        }


        private void btnDemDanhMuc_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtDuongDanXml.Text))
            {
                MessageBox.Show(
                    "Vui lòng chọn file DanhMuc.xml!");

                return;
            }

            try
            {
                XmlDocument document =
                    XmlService.DocXml(txtDuongDanXml.Text);

                if (document.DocumentElement == null ||
                    document.DocumentElement.Name != "DanhSachDanhMuc")
                {
                    MessageBox.Show(
                        "Tài liệu được chọn không phải XML danh mục!",
                        "SeWa - Cảnh báo",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Warning);

                    return;
                }

                string xpath =
                    "count(/DanhSachDanhMuc/DanhMuc)";

                object ketQua = XmlService.TinhGiaTriXPath(
                    txtDuongDanXml.Text, xpath);

                rtbKetQuaXml.Text =
                    "KẾT QUẢ TRUY VẤN XPATH"
                    + Environment.NewLine
                    + "=============================="
                    + Environment.NewLine
                    + "Câu truy vấn: " + xpath
                    + Environment.NewLine
                    + "Tổng số danh mục: " + ketQua;
            }
            catch (Exception ex)
            {
                rtbKetQuaXml.Clear();

                MessageBox.Show(
                    "Lỗi truy vấn XPath: " + ex.Message,
                    "SeWa - Lỗi",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error);
            }
        }



        private void btnXuatXml_Click(object sender, EventArgs e)
        {
            if (cboLoaiDuLieu.SelectedIndex == -1)
            {
                MessageBox.Show(
                    "Vui lòng chọn loại dữ liệu cần xuất!",
                    "SeWa - Cảnh báo",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Warning);

                return;
            }

            try
            {
                XmlDocument document;
                string tenFile;

                switch (cboLoaiDuLieu.SelectedIndex)
                {
                    case 0:
                        document = XmlExportService.XuatDanhMuc();
                        tenFile = "DanhMuc.xml";
                        break;

                    case 1:
                        document = XmlExportService.XuatSanPham();
                        tenFile = "SanPham.xml";
                        break;

                    case 2:
                        document = XmlExportService.XuatKhachHang();
                        tenFile = "KhachHang.xml";
                        break;

                    case 3:
                        document = XmlExportService.XuatHoaDon();
                        tenFile = "HoaDon.xml";
                        break;

                    case 4:
                        document = XmlExportService.XuatPhieuNhap();
                        tenFile = "PhieuNhap.xml";
                        break;

                    default:
                        MessageBox.Show(
                            "Loại dữ liệu không hợp lệ!",
                            "SeWa - Cảnh báo",
                            MessageBoxButtons.OK,
                            MessageBoxIcon.Warning);

                        return;
                }

                using (SaveFileDialog dialog = new SaveFileDialog())
                {
                    dialog.Title = "Lưu tài liệu XML của SeWa";
                    dialog.Filter = "Tài liệu XML (*.xml)|*.xml";
                    dialog.FileName = tenFile;
                    dialog.DefaultExt = "xml";
                    dialog.AddExtension = true;
                    dialog.OverwritePrompt = true;

                    if (dialog.ShowDialog() != DialogResult.OK)
                    {
                        return;
                    }

                    XmlExportService.LuuFileXml(
                        document,
                        dialog.FileName);

                    txtDuongDanXml.Text = dialog.FileName;

                    rtbKetQuaXml.Text =
                        File.ReadAllText(dialog.FileName);

                    MessageBox.Show(
                        "Xuất dữ liệu XML thành công!"
                        + Environment.NewLine
                        + Environment.NewLine
                        + "Loại dữ liệu: "
                        + cboLoaiDuLieu.Text
                        + Environment.NewLine
                        + "Đường dẫn: "
                        + dialog.FileName,
                        "SeWa - Thông báo",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Information);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "Lỗi xuất XML: " + ex.Message,
                    "SeWa - Lỗi",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error);
            }
        }


        private void BoSungCongCuXml()
        {
            btnChonXml.Size = new Size(150, 35);

            btnDocXml.Location = new Point(29, 250);
            btnDocXml.Size = new Size(190, 40);

            btnDemDanhMuc.Location = new Point(229, 250);
            btnDemDanhMuc.Size = new Size(190, 40);

            Button xsd = new Button
            {
                Name = "btnKiemTraXsd",
                Text = "Kiểm tra XSD",
                Location = new Point(429, 250),
                Size = new Size(190, 40)
            };

            Button xslt = new Button
            {
                Name = "btnChuyenDoiXslt",
                Text = "Chuyển đổi XSLT",
                Location = new Point(629, 250),
                Size = new Size(190, 40)
            };

            xsd.Click += KiemTraXsd_Click;
            xslt.Click += ChuyenDoiXslt_Click;

            Controls.Add(xsd);
            Controls.Add(xslt);

            btnDocXml.BringToFront();
            btnDemDanhMuc.BringToFront();
            xsd.BringToFront();
            xslt.BringToFront();
        }

        private void ThietKeGiaoDienSeWa()
        {
            Color ink = Color.FromArgb(28, 28, 28);
            Color gold = Color.FromArgb(205, 177, 123);
            Color cream = Color.FromArgb(247, 244, 237);
            Color muted = Color.FromArgb(103, 84, 54);
            SuspendLayout();
            BackColor = cream;
            Font = new Font("Segoe UI", 10F);
            MinimumSize = new Size(820, 620);
            Button xsd = (Button)Controls["btnKiemTraXsd"];
            Button xslt = (Button)Controls["btnChuyenDoiXslt"];
            TableLayoutPanel root = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = 1, RowCount = 7, BackColor = cream, Padding = new Padding(24, 12, 24, 12) };
            root.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            foreach (int h in new[] { 78, 54, 78, 78, 32 }) root.RowStyles.Add(new RowStyle(SizeType.Absolute, h));
            root.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
            root.RowStyles.Add(new RowStyle(SizeType.Absolute, 86));
            Panel header = new Panel { Dock = DockStyle.Fill, BackColor = ink, Margin = new Padding(0, 0, 0, 8) };
            Label brand = new Label { Text = "SeWa", Font = new Font("Georgia", 25F), ForeColor = gold, AutoSize = true, Location = new Point(18, 5) };
            Label subtitle = new Label { Text = "HỆ THỐNG QUẢN LÝ BÁN HÀNG THỜI TRANG", ForeColor = Color.WhiteSmoke, AutoSize = true, Location = new Point(20, 47), Font = new Font("Segoe UI", 9F) };
            Label heading = new Label { Text = "QUẢN LÝ DỮ LIỆU XML", Dock = DockStyle.Right, Width = 270, TextAlign = ContentAlignment.MiddleCenter, ForeColor = gold, Font = new Font("Segoe UI", 12F, FontStyle.Bold) };
            header.Controls.Add(heading); header.Controls.Add(brand); header.Controls.Add(subtitle);
            root.Controls.Add(header, 0, 0);
            TableLayoutPanel status = TaoHangSeWa(2);
            status.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100)); status.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 190));
            status.BackColor = Color.White;
            lblTrangThai.AutoSize = false; lblTrangThai.TextAlign = ContentAlignment.MiddleLeft; lblTrangThai.ForeColor = muted; lblTrangThai.Dock = DockStyle.Fill; lblTrangThai.AutoEllipsis = true;
            status.Controls.Add(lblTrangThai, 0, 0); status.Controls.Add(btnKiemTraKetNoi, 1, 0);
            root.Controls.Add(status, 0, 1);
            TableLayoutPanel file = TaoNhomSeWa("01 / TỆP DỮ LIỆU XML", 2, muted);
            file.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100)); file.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 190));
            txtDuongDanXml.Dock = DockStyle.Fill; txtDuongDanXml.BackColor = Color.White; txtDuongDanXml.BorderStyle = BorderStyle.FixedSingle; txtDuongDanXml.Margin = new Padding(0, 9, 8, 0);
            file.Controls.Add(txtDuongDanXml, 0, 1); file.Controls.Add(btnChonXml, 1, 1); root.Controls.Add(file, 0, 2);
            TableLayoutPanel tools = TaoNhomSeWa("02 / XỬ LÝ DỮ LIỆU", 4, muted);
            for (int i = 0; i < 4; i++) tools.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 25));
            Button[] actions = { btnDocXml, btnDemDanhMuc, xsd, xslt };
            for (int i = 0; i < actions.Length; i++) tools.Controls.Add(actions[i], i, 1);
            root.Controls.Add(tools, 0, 3);
            root.Controls.Add(new Label { Text = "KẾT QUẢ XỬ LÝ", Dock = DockStyle.Fill, BackColor = Color.FromArgb(234, 227, 213), ForeColor = ink, Font = new Font("Segoe UI", 10F, FontStyle.Bold), TextAlign = ContentAlignment.MiddleLeft, Padding = new Padding(10, 0, 0, 0), Margin = new Padding(0) }, 0, 4);
            rtbKetQuaXml.Dock = DockStyle.Fill; rtbKetQuaXml.BackColor = Color.White; rtbKetQuaXml.ForeColor = ink; rtbKetQuaXml.BorderStyle = BorderStyle.FixedSingle; rtbKetQuaXml.Margin = new Padding(0); rtbKetQuaXml.Font = new Font("Consolas", 11F);
            root.Controls.Add(rtbKetQuaXml, 0, 5);
            TableLayoutPanel transfer = TaoNhomSeWa("03 / NHẬP VÀ XUẤT DỮ LIỆU", 4, muted);
            transfer.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 130)); transfer.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100)); transfer.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 190)); transfer.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, 190));
            lblLoaiDuLieu.AutoSize = false; lblLoaiDuLieu.Dock = DockStyle.Fill; lblLoaiDuLieu.TextAlign = ContentAlignment.MiddleLeft;
            cboLoaiDuLieu.Dock = DockStyle.Fill; cboLoaiDuLieu.Margin = new Padding(0, 9, 8, 0);
            transfer.Controls.Add(lblLoaiDuLieu, 0, 1); transfer.Controls.Add(cboLoaiDuLieu, 1, 1); transfer.Controls.Add(btnXuatXml, 2, 1); transfer.Controls.Add(btnImportXml, 3, 1); root.Controls.Add(transfer, 0, 6);
            foreach (Button b in new[] { btnKiemTraKetNoi, btnChonXml, btnDocXml, btnDemDanhMuc, xsd, xslt, btnXuatXml, btnImportXml })
            {
                bool primary = b == btnChonXml || b == btnXuatXml;
                b.Dock = DockStyle.Fill; b.Margin = new Padding(3, 5, 3, 5); b.FlatStyle = FlatStyle.Flat; b.FlatAppearance.BorderSize = 0;
                b.UseVisualStyleBackColor = false; b.BackColor = primary ? gold : ink; b.ForeColor = primary ? ink : Color.WhiteSmoke;
                b.Font = new Font("Segoe UI", 10F, FontStyle.Bold); b.Cursor = Cursors.Hand;
            }
            Controls.Add(root); root.BringToFront(); ResumeLayout(true);
        }

        private TableLayoutPanel TaoHangSeWa(int columns)
        {
            TableLayoutPanel panel = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = columns, RowCount = 1, Margin = new Padding(0, 0, 0, 5) };
            panel.RowStyles.Add(new RowStyle(SizeType.Percent, 100)); return panel;
        }

        private TableLayoutPanel TaoNhomSeWa(string title, int columns, Color color)
        {
            TableLayoutPanel panel = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = columns, RowCount = 2, Margin = new Padding(0, 5, 0, 3) };
            panel.RowStyles.Add(new RowStyle(SizeType.Absolute, 24)); panel.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
            Label label = new Label { Text = title, Dock = DockStyle.Fill, ForeColor = color, Font = new Font("Segoe UI", 10F, FontStyle.Bold), TextAlign = ContentAlignment.MiddleLeft };
            panel.Controls.Add(label, 0, 0); panel.SetColumnSpan(label, columns); return panel;
        }

        private string ChonTepQuyTac(string extension, string title)
        {
            using (OpenFileDialog dialog = new OpenFileDialog())
            {
                dialog.Title = title;
                dialog.Filter = extension.ToUpperInvariant() + " (*." + extension + ")|*." + extension;
                dialog.CheckFileExists = true;
                dialog.FileName = Path.GetFileNameWithoutExtension(txtDuongDanXml.Text) + "." + extension;
                string parent = Path.GetDirectoryName(Path.GetDirectoryName(txtDuongDanXml.Text));
                string folder = Path.Combine(parent, extension == "xsd" ? "02_XSD" : "03_XSLT");
                if (Directory.Exists(folder)) dialog.InitialDirectory = folder;
                return dialog.ShowDialog(this) == DialogResult.OK ? dialog.FileName : null;
            }
        }

        private bool CoXml()
        {
            if (File.Exists(txtDuongDanXml.Text)) return true;
            MessageBox.Show("Vui lòng chọn file XML trước!", "SeWa", MessageBoxButtons.OK, MessageBoxIcon.Warning);
            return false;
        }

        private void KiemTraXsd_Click(object sender, EventArgs e)
        {
            if (!CoXml()) return;
            try
            {
                string xsd = ChonTepQuyTac("xsd", "Chọn lược đồ XSD tương ứng");
                if (xsd == null) return;
                List<string> errors;
                bool valid = XmlService.KiemTraXsd(txtDuongDanXml.Text, xsd, out errors);
                string result = valid ? "XML HỢP LỆ THEO XSD" : "XML KHÔNG HỢP LỆ HOẶC CÓ CẢNH BÁO";
                rtbKetQuaXml.Text = result + "\r\nXML: " + txtDuongDanXml.Text + "\r\nXSD: " + xsd + "\r\n" + string.Join("\r\n", errors);
                MessageBox.Show(result, "SeWa - XSD", MessageBoxButtons.OK, valid ? MessageBoxIcon.Information : MessageBoxIcon.Warning);
            }
            catch (Exception ex) { MessageBox.Show(ex.Message, "SeWa - Lỗi XSD"); }
        }

        private void ChuyenDoiXslt_Click(object sender, EventArgs e)
        {
            if (!CoXml()) return;
            try
            {
                string xslt = ChonTepQuyTac("xslt", "Chọn mẫu XSLT tương ứng");
                if (xslt == null) return;
                using (SaveFileDialog dialog = new SaveFileDialog())
                {
                    dialog.Filter = "Báo cáo HTML (*.html)|*.html";
                    dialog.DefaultExt = "html";
                    dialog.AddExtension = true;
                    dialog.OverwritePrompt = true;
                    dialog.FileName = Path.GetFileNameWithoutExtension(txtDuongDanXml.Text) + ".html";
                    if (dialog.ShowDialog(this) != DialogResult.OK) return;
                    XmlService.ChuyenDoiXslt(txtDuongDanXml.Text, xslt, dialog.FileName);
                    rtbKetQuaXml.Text = "CHUYỂN ĐỔI XSLT THÀNH CÔNG\r\nXML: " + txtDuongDanXml.Text + "\r\nXSLT: " + xslt + "\r\nHTML: " + dialog.FileName;
                    if (MessageBox.Show("Đã tạo báo cáo HTML. Mở báo cáo ngay?", "SeWa - XSLT", MessageBoxButtons.YesNo, MessageBoxIcon.Information) == DialogResult.Yes)
                    {
                        System.Diagnostics.Process.Start(new System.Diagnostics.ProcessStartInfo(dialog.FileName) { UseShellExecute = true });
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show(ex.Message, "SeWa - Lỗi XSLT"); }
        }
        private void NhapXml_Click(object sender, EventArgs e)
        {
            if (!CoXml()) return;

            try
            {
                string xmlPath = txtDuongDanXml.Text;

                XmlDocument document = XmlService.DocXml(xmlPath);

                if (document.DocumentElement == null ||
                    document.DocumentElement.Name != "DanhSachDanhMuc")
                {
                    MessageBox.Show(
                        "Hiện tại chức năng nhập hỗ trợ XML danh mục!",
                        "SeWa - Cảnh báo",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Warning);

                    return;
                }

                string xsdPath = ChonTepQuyTac(
                    "xsd",
                    "Chọn file DanhMuc.xsd");

                if (xsdPath == null) return;

                List<string> errors;

                bool valid = XmlService.KiemTraXsd(
                    xmlPath,
                    xsdPath,
                    out errors);

                if (!valid)
                {
                    rtbKetQuaXml.Text =
                        "TỪ CHỐI NHẬP DỮ LIỆU XML\r\n"
                        + "============================\r\n"
                        + "File XML không hợp lệ theo XSD.\r\n"
                        + string.Join("\r\n", errors);

                    MessageBox.Show(
                        "XML không hợp lệ. Không nhập dữ liệu!",
                        "SeWa - Cảnh báo",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Warning);

                    return;
                }

                rtbKetQuaXml.Text =
                    "XML HỢP LỆ - SẴN SÀNG NHẬP DỮ LIỆU\r\n"
                    + "File: " + xmlPath;

                MessageBox.Show(
                    "XML hợp lệ. Chưa thực hiện ghi vào SQL Server.",
                    "SeWa - Nhập XML",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Information);
            }
            catch (Exception ex)
            {
                rtbKetQuaXml.Text = "LỖI NHẬP XML\r\n" + ex.Message;

                MessageBox.Show(
                    ex.Message,
                    "SeWa - Lỗi",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error);
            }
        }
        private void rtbKetQuaXml_TextChanged(object sender, EventArgs e)
        {

        }

        private void lblLoaiDuLieu_Click(object sender, EventArgs e)
        {

        }

        private void btnImportXml_Click(object sender, EventArgs e)
        {
            if (!CoXml()) return;

            try
            {
                string xmlPath = txtDuongDanXml.Text;

                XmlDocument document = XmlService.DocXml(xmlPath);

                // 1. Kiểm tra loại tài liệu XML
                if (document.DocumentElement == null ||
                    document.DocumentElement.Name != "DanhSachDanhMuc")
                {
                    MessageBox.Show(
                        "Chức năng nhập hiện hỗ trợ dữ liệu danh mục!",
                        "SeWa - Cảnh báo",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Warning);

                    return;
                }

                // 2. Chọn lược đồ XSD
                string xsdPath = ChonTepQuyTac(
                    "xsd",
                    "Chọn file DanhMuc.xsd");

                if (xsdPath == null) return;

                if (!string.Equals(
                    Path.GetFileName(xsdPath),
                    "DanhMuc.xsd",
                    StringComparison.OrdinalIgnoreCase))
                {
                    MessageBox.Show("Vui lòng chọn đúng DanhMuc.xsd!");
                    return;
                }

                // 3. Kiểm tra tính hợp lệ
                List<string> errors;

                bool valid = XmlService.KiemTraXsd(
                    xmlPath,
                    xsdPath,
                    out errors);

                if (!valid)
                {
                    rtbKetQuaXml.Text =
                        "TỪ CHỐI NHẬP DỮ LIỆU XML\r\n"
                        + "============================\r\n"
                        + "XML không hợp lệ theo XSD.\r\n"
                        + "Không có dữ liệu nào được ghi vào SQL Server.\r\n"
                        + string.Join("\r\n", errors);

                    MessageBox.Show(
                        "XML không hợp lệ. Đã từ chối nhập dữ liệu!",
                        "SeWa - Cảnh báo",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Warning);

                    return;
                }

                // 4. Lấy danh sách danh mục
                XmlNodeList nodes = document.SelectNodes(
                    "/DanhSachDanhMuc/DanhMuc");

                int tongSo = nodes.Count;
                int daThem = 0;
                int trungMa = 0;

                StringBuilder chiTiet = new StringBuilder();

                // 5. Kết nối SQL Server
                using (SqlConnection connection =
                    DatabaseHelper.GetConnection())
                {
                    connection.Open();

                    using (SqlTransaction transaction =
                        connection.BeginTransaction(
                            IsolationLevel.Serializable))
                    {
                        try
                        {
                            foreach (XmlNode node in nodes)
                            {
                                string maDM =
                                    node.Attributes["MaDM"].Value.Trim();

                                string tenDM =
                                    node["TenDM"].InnerText.Trim();

                                string moTa =
                                    node["MoTa"]?.InnerText ?? "";

                                string trangThaiText =
                                    node["TrangThai"].InnerText.Trim();

                                bool trangThai =
                                    XmlConvert.ToBoolean(trangThaiText);

                                // 6. Kiểm tra trùng mã
                                string sqlCheck =
                                    "SELECT COUNT(*) FROM dbo.DanhMuc "
                                    + "WHERE MaDM = @MaDM";

                                using (SqlCommand cmdCheck =
                                    new SqlCommand(
                                        sqlCheck,
                                        connection,
                                        transaction))
                                {
                                    cmdCheck.Parameters.AddWithValue(
                                        "@MaDM", maDM);

                                    int count = Convert.ToInt32(
                                        cmdCheck.ExecuteScalar());

                                    if (count > 0)
                                    {
                                        trungMa++;

                                        chiTiet.AppendLine(
                                            "[BỎ QUA] " + maDM
                                            + " - Trùng mã danh mục");

                                        continue;
                                    }
                                }

                                // 7. Thêm dữ liệu mới
                                string sqlInsert =
                                    @"INSERT INTO dbo.DanhMuc
                              (MaDM, TenDM, MoTa, TrangThai)
                              VALUES
                              (@MaDM, @TenDM, @MoTa, @TrangThai)";

                                using (SqlCommand cmdInsert =
                                    new SqlCommand(
                                        sqlInsert,
                                        connection,
                                        transaction))
                                {
                                    cmdInsert.Parameters.AddWithValue(
                                        "@MaDM", maDM);

                                    cmdInsert.Parameters.AddWithValue(
                                        "@TenDM", tenDM);

                                    cmdInsert.Parameters.AddWithValue(
                                        "@MoTa", moTa);

                                    cmdInsert.Parameters.Add(
                                        "@TrangThai",
                                        SqlDbType.Bit).Value = trangThai;

                                    cmdInsert.ExecuteNonQuery();

                                    daThem++;

                                    chiTiet.AppendLine(
                                        "[THÀNH CÔNG] "
                                        + maDM + " - " + tenDM);
                                }
                            }

                            transaction.Commit();
                        }
                        catch
                        {
                            transaction.Rollback();
                            throw;
                        }
                    }
                }

                // 8. Hiển thị kết quả
                rtbKetQuaXml.Text =
                    "KẾT QUẢ NHẬP DỮ LIỆU XML\r\n"
                    + "================================\r\n"
                    + "File: " + xmlPath + "\r\n"
                    + "Kiểm tra XSD: Hợp lệ\r\n"
                    + "Tổng số danh mục: " + tongSo + "\r\n"
                    + "Thêm thành công: " + daThem + "\r\n"
                    + "Bỏ qua do trùng mã: " + trungMa + "\r\n"
                    + "================================\r\n"
                    + chiTiet.ToString();

                MessageBox.Show(
                    "Đã xử lý nhập dữ liệu XML!\r\n\r\n"
                    + "Thêm thành công: " + daThem + "\r\n"
                    + "Bỏ qua do trùng mã: " + trungMa,
                    "SeWa - Nhập XML",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Information);
            }
            catch (Exception ex)
            {
                rtbKetQuaXml.Text =
                    "LỖI NHẬP DỮ LIỆU XML\r\n"
                    + "============================\r\n"
                    + ex.Message;

                MessageBox.Show(
                    "Lỗi nhập XML: " + ex.Message,
                    "SeWa - Lỗi",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error);
            }
        }
    }
}
