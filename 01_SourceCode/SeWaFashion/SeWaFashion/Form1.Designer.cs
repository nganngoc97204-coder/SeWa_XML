namespace SeWaFashion
{
    partial class Form1
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.btnKiemTraKetNoi = new System.Windows.Forms.Button();
            this.lblTrangThai = new System.Windows.Forms.Label();
            this.btnChonXml = new System.Windows.Forms.Button();
            this.btnDocXml = new System.Windows.Forms.Button();
            this.btnDemDanhMuc = new System.Windows.Forms.Button();
            this.txtDuongDanXml = new System.Windows.Forms.TextBox();
            this.rtbKetQuaXml = new System.Windows.Forms.RichTextBox();
            this.lblLoaiDuLieu = new System.Windows.Forms.Label();
            this.cboLoaiDuLieu = new System.Windows.Forms.ComboBox();
            this.btnXuatXml = new System.Windows.Forms.Button();
            this.btnImportXml = new System.Windows.Forms.Button();
            this.SuspendLayout();
            // 
            // btnKiemTraKetNoi
            // 
            this.btnKiemTraKetNoi.Location = new System.Drawing.Point(193, 66);
            this.btnKiemTraKetNoi.Name = "btnKiemTraKetNoi";
            this.btnKiemTraKetNoi.Size = new System.Drawing.Size(220, 45);
            this.btnKiemTraKetNoi.TabIndex = 0;
            this.btnKiemTraKetNoi.Text = "Kiểm tra kết nối";
            this.btnKiemTraKetNoi.UseVisualStyleBackColor = true;
            this.btnKiemTraKetNoi.Click += new System.EventHandler(this.btnKiemTraKetNoi_Click);
            // 
            // lblTrangThai
            // 
            this.lblTrangThai.AutoSize = true;
            this.lblTrangThai.Location = new System.Drawing.Point(237, 140);
            this.lblTrangThai.Name = "lblTrangThai";
            this.lblTrangThai.Size = new System.Drawing.Size(130, 16);
            this.lblTrangThai.TabIndex = 1;
            this.lblTrangThai.Text = "Chưa kiểm tra kết nối";
            this.lblTrangThai.Click += new System.EventHandler(this.label1_Click);
            // 
            // btnChonXml
            // 
            this.btnChonXml.Location = new System.Drawing.Point(765, 196);
            this.btnChonXml.Name = "btnChonXml";
            this.btnChonXml.Size = new System.Drawing.Size(75, 23);
            this.btnChonXml.TabIndex = 2;
            this.btnChonXml.Text = "Chọn file XML";
            this.btnChonXml.UseVisualStyleBackColor = true;
            this.btnChonXml.Click += new System.EventHandler(this.btnChonXml_Click);
            // 
            // btnDocXml
            // 
            this.btnDocXml.Location = new System.Drawing.Point(193, 263);
            this.btnDocXml.Name = "btnDocXml";
            this.btnDocXml.Size = new System.Drawing.Size(75, 23);
            this.btnDocXml.TabIndex = 3;
            this.btnDocXml.Text = "Đọc dữ liệu XML";
            this.btnDocXml.UseVisualStyleBackColor = true;
            this.btnDocXml.Click += new System.EventHandler(this.btnDocXml_Click);
            // 
            // btnDemDanhMuc
            // 
            this.btnDemDanhMuc.Location = new System.Drawing.Point(274, 263);
            this.btnDemDanhMuc.Name = "btnDemDanhMuc";
            this.btnDemDanhMuc.Size = new System.Drawing.Size(123, 23);
            this.btnDemDanhMuc.TabIndex = 4;
            this.btnDemDanhMuc.Text = "Đếm danh mục";
            this.btnDemDanhMuc.UseVisualStyleBackColor = true;
            this.btnDemDanhMuc.Click += new System.EventHandler(this.btnDemDanhMuc_Click);
            // 
            // txtDuongDanXml
            // 
            this.txtDuongDanXml.Location = new System.Drawing.Point(29, 196);
            this.txtDuongDanXml.Name = "txtDuongDanXml";
            this.txtDuongDanXml.ReadOnly = true;
            this.txtDuongDanXml.Size = new System.Drawing.Size(700, 22);
            this.txtDuongDanXml.TabIndex = 5;
            // 
            // rtbKetQuaXml
            // 
            this.rtbKetQuaXml.Font = new System.Drawing.Font("Consolas", 10F);
            this.rtbKetQuaXml.Location = new System.Drawing.Point(12, 384);
            this.rtbKetQuaXml.Name = "rtbKetQuaXml";
            this.rtbKetQuaXml.ReadOnly = true;
            this.rtbKetQuaXml.Size = new System.Drawing.Size(850, 300);
            this.rtbKetQuaXml.TabIndex = 6;
            this.rtbKetQuaXml.Text = "";
            this.rtbKetQuaXml.WordWrap = false;
            this.rtbKetQuaXml.TextChanged += new System.EventHandler(this.rtbKetQuaXml_TextChanged);
            // 
            // lblLoaiDuLieu
            // 
            this.lblLoaiDuLieu.AutoSize = true;
            this.lblLoaiDuLieu.Location = new System.Drawing.Point(41, 714);
            this.lblLoaiDuLieu.Name = "lblLoaiDuLieu";
            this.lblLoaiDuLieu.Size = new System.Drawing.Size(105, 16);
            this.lblLoaiDuLieu.TabIndex = 7;
            this.lblLoaiDuLieu.Text = "Loại dữ liệu xuất:";
            this.lblLoaiDuLieu.Click += new System.EventHandler(this.lblLoaiDuLieu_Click);
            // 
            // cboLoaiDuLieu
            // 
            this.cboLoaiDuLieu.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cboLoaiDuLieu.FormattingEnabled = true;
            this.cboLoaiDuLieu.Items.AddRange(new object[] {
            "Danh mục",
            "Sản phẩm",
            "Khách hàng",
            "Hóa đơn",
            "Phiếu nhập"});
            this.cboLoaiDuLieu.Location = new System.Drawing.Point(213, 714);
            this.cboLoaiDuLieu.Name = "cboLoaiDuLieu";
            this.cboLoaiDuLieu.Size = new System.Drawing.Size(200, 24);
            this.cboLoaiDuLieu.TabIndex = 8;
            // 
            // btnXuatXml
            // 
            this.btnXuatXml.Location = new System.Drawing.Point(485, 705);
            this.btnXuatXml.Name = "btnXuatXml";
            this.btnXuatXml.Size = new System.Drawing.Size(160, 35);
            this.btnXuatXml.TabIndex = 9;
            this.btnXuatXml.Text = "Xuất dữ liệu XML";
            this.btnXuatXml.UseVisualStyleBackColor = true;
            this.btnXuatXml.Click += new System.EventHandler(this.btnXuatXml_Click);
            // 
            // btnImportXml
            // 
            this.btnImportXml.Cursor = System.Windows.Forms.Cursors.Hand;
            this.btnImportXml.Font = new System.Drawing.Font("Segoe UI", 10F);
            this.btnImportXml.Location = new System.Drawing.Point(713, 711);
            this.btnImportXml.Name = "btnImportXml";
            this.btnImportXml.Size = new System.Drawing.Size(200, 40);
            this.btnImportXml.TabIndex = 10;
            this.btnImportXml.Text = "Nhập dữ liệu XML";
            this.btnImportXml.UseVisualStyleBackColor = true;
            this.btnImportXml.Click += new System.EventHandler(this.btnImportXml_Click);
            // 
            // Form1
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(1508, 833);
            this.Controls.Add(this.btnImportXml);
            this.Controls.Add(this.btnXuatXml);
            this.Controls.Add(this.cboLoaiDuLieu);
            this.Controls.Add(this.lblLoaiDuLieu);
            this.Controls.Add(this.rtbKetQuaXml);
            this.Controls.Add(this.txtDuongDanXml);
            this.Controls.Add(this.btnDemDanhMuc);
            this.Controls.Add(this.btnDocXml);
            this.Controls.Add(this.btnChonXml);
            this.Controls.Add(this.lblTrangThai);
            this.Controls.Add(this.btnKiemTraKetNoi);
            this.Name = "Form1";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "SeWa - Quản lý dữ liệu XML";
            this.WindowState = System.Windows.Forms.FormWindowState.Maximized;
            this.Load += new System.EventHandler(this.Form1_Load);
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Button btnKiemTraKetNoi;
        private System.Windows.Forms.Label lblTrangThai;
        private System.Windows.Forms.Button btnChonXml;
        private System.Windows.Forms.Button btnDocXml;
        private System.Windows.Forms.Button btnDemDanhMuc;
        private System.Windows.Forms.TextBox txtDuongDanXml;
        private System.Windows.Forms.RichTextBox rtbKetQuaXml;
        private System.Windows.Forms.Label lblLoaiDuLieu;
        private System.Windows.Forms.ComboBox cboLoaiDuLieu;
        private System.Windows.Forms.Button btnXuatXml;
        private System.Windows.Forms.Button btnImportXml;
    }
}

