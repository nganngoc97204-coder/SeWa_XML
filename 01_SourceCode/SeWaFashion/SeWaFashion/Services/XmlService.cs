
using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Xml;
using System.Xml.Schema;
using System.Xml.XPath;
using System.Xml.Xsl;

namespace SeWaFashion.Services
{
    public static class XmlService
    {
        // 1. Cấu hình đọc XML an toàn
        private static XmlReaderSettings TaoCauHinhDoc()
        {
            XmlReaderSettings settings = new XmlReaderSettings();

            settings.DtdProcessing = DtdProcessing.Prohibit;
            settings.XmlResolver = null;

            return settings;
        }

        // 2. Đọc tài liệu XML
        public static XmlDocument DocXml(string duongDan)
        {
            if (!File.Exists(duongDan))
            {
                throw new FileNotFoundException(
                    "Không tìm thấy file XML.", duongDan);
            }

            XmlDocument document = new XmlDocument();
            document.XmlResolver = null;

            using (XmlReader reader = XmlReader.Create(
                duongDan, TaoCauHinhDoc()))
            {
                document.Load(reader);
            }

            return document;
        }

        // 3. Lưu tài liệu XML
        public static void LuuXml(
            XmlDocument document, string duongDan)
        {
            string thuMuc = Path.GetDirectoryName(
                Path.GetFullPath(duongDan));

            if (!string.IsNullOrEmpty(thuMuc))
            {
                Directory.CreateDirectory(thuMuc);
            }

            XmlWriterSettings settings = new XmlWriterSettings();

            settings.Indent = true;
            settings.Encoding = new UTF8Encoding(false);

            using (XmlWriter writer = XmlWriter.Create(
                duongDan, settings))
            {
                document.Save(writer);
            }
        }

        // 4. Kiểm tra XML bằng XSD
        public static bool KiemTraXsd(
            string duongDanXml,
            string duongDanXsd,
            out List<string> danhSachLoi)
        {
            List<string> loi = new List<string>();

            try
            {
                XmlReaderSettings settings = TaoCauHinhDoc();

                settings.ValidationType = ValidationType.Schema;
                settings.Schemas.XmlResolver = null;

                using (XmlReader schemaReader = XmlReader.Create(
                    duongDanXsd, TaoCauHinhDoc()))
                {
                    settings.Schemas.Add(null, schemaReader);
                }

                settings.ValidationFlags |=
                    XmlSchemaValidationFlags.ReportValidationWarnings;

                settings.ValidationEventHandler +=
                    delegate (object sender, ValidationEventArgs e)
                    {
                        loi.Add(e.Severity + ": " + e.Message);
                    };

                using (XmlReader reader = XmlReader.Create(
                    duongDanXml, settings))
                {
                    while (reader.Read())
                    {
                        // Đọc toàn bộ để kiểm tra dữ liệu.
                    }
                }
            }
            catch (Exception ex)
            {
                loi.Add(ex.Message);
            }

            danhSachLoi = loi;

            return loi.Count == 0;
        }

        // 5. Truy vấn XML bằng XPath
        public static XmlNodeList TruyVanXPath(
            string duongDanXml, string xpath)
        {
            XmlDocument document = DocXml(duongDanXml);

            return document.SelectNodes(xpath);
        }

        // 6. Thực thi XPath trả về một giá trị
        public static object TinhGiaTriXPath(
            string duongDanXml, string xpath)
        {
            XmlDocument document = DocXml(duongDanXml);

            XPathNavigator navigator =
                document.CreateNavigator();

            return navigator.Evaluate(xpath);
        }

        // 7. Chuyển đổi XML bằng XSLT
        public static void ChuyenDoiXslt(
            string duongDanXml,
            string duongDanXslt,
            string duongDanHtml)
        {
            XslCompiledTransform transform =
                new XslCompiledTransform();

            using (XmlReader stylesheet = XmlReader.Create(
                duongDanXslt, TaoCauHinhDoc()))
            {
                transform.Load(
                    stylesheet,
                    XsltSettings.Default,
                    null);
            }

            string thuMuc = Path.GetDirectoryName(
                Path.GetFullPath(duongDanHtml));

            if (!string.IsNullOrEmpty(thuMuc))
            {
                Directory.CreateDirectory(thuMuc);
            }

            using (XmlReader reader = XmlReader.Create(
                duongDanXml, TaoCauHinhDoc()))
            {
                using (XmlWriter writer = XmlWriter.Create(
                    duongDanHtml, transform.OutputSettings))
                {
                    transform.Transform(reader, writer);
                }
            }
        }
    }
}
