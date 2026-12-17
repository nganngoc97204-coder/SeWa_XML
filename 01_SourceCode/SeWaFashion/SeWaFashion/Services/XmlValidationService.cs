
using System;
using System.Collections.Generic;
using System.IO;
using System.Xml;
using System.Xml.Schema;

namespace SeWaFashion.Services
{
    public static class XmlValidationService
    {
        public static bool KiemTraXml(
            string duongDanXml,
            string duongDanXsd,
            out List<string> danhSachLoi)
        {
            List<string> loi = new List<string>();
            danhSachLoi = loi;

            try
            {
                // 1. Kiem tra file XML
                if (!File.Exists(duongDanXml))
                {
                    loi.Add("Không tìm thấy file XML.");
                    return false;
                }

                // 2. Kiem tra file XSD
                if (!File.Exists(duongDanXsd))
                {
                    loi.Add("Không tìm thấy file XSD.");
                    return false;
                }

                // 3. Cau hinh bo doc XML
                XmlReaderSettings settings =
                    new XmlReaderSettings();

                settings.ValidationType =
                    ValidationType.Schema;

                settings.DtdProcessing =
                    DtdProcessing.Prohibit;

                settings.XmlResolver = null;

                settings.Schemas.XmlResolver = null;

                // 4. Ghi nhan loi kiem tra
                settings.ValidationFlags |=
                    XmlSchemaValidationFlags
                        .ReportValidationWarnings;

                settings.ValidationEventHandler +=
                    (sender, e) =>
                    {
                        string mucDo =
                            e.Severity == XmlSeverityType.Error
                            ? "Lỗi"
                            : "Cảnh báo";

                        loi.Add(
                            mucDo
                            + " tại dòng "
                            + e.Exception.LineNumber
                            + ", cột "
                            + e.Exception.LinePosition
                            + ": "
                            + e.Message);
                    };

                // 5. Nap luoc do XSD
                settings.Schemas.Add(
                    null,
                    duongDanXsd);

                settings.Schemas.Compile();

                // 6. Doc va kiem tra toan bo XML
                using (XmlReader reader =
                    XmlReader.Create(
                        duongDanXml,
                        settings))
                {
                    while (reader.Read())
                    {
                        // Kiem tra tung nut XML
                    }
                }

                // 7. Tra ve ket qua
                return loi.Count == 0;
            }
            catch (XmlSchemaException ex)
            {
                loi.Add(
                    "Lỗi XSD tại dòng "
                    + ex.LineNumber
                    + ", cột "
                    + ex.LinePosition
                    + ": "
                    + ex.Message);

                return false;
            }
            catch (XmlException ex)
            {
                loi.Add(
                    "Lỗi cú pháp XML tại dòng "
                    + ex.LineNumber
                    + ", cột "
                    + ex.LinePosition
                    + ": "
                    + ex.Message);

                return false;
            }
            catch (Exception ex)
            {
                loi.Add("Lỗi hệ thống: " + ex.Message);
                return false;
            }
        }
    }
}
