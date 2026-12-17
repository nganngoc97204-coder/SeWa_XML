
using System;
using System.IO;
using System.Xml;
using System.Xml.Xsl;

namespace SeWaFashion.Services
{
    public static class XmlTransformService
    {
        public static string ChuyenDoiSangHtml(
            string duongDanXml,
            string duongDanXslt,
            string duongDanHtml)
        {
            if (!File.Exists(duongDanXml))
            {
                throw new FileNotFoundException(
                    "Không tìm thấy file XML.");
            }

            if (!File.Exists(duongDanXslt))
            {
                throw new FileNotFoundException(
                    "Không tìm thấy file XSLT.");
            }

            string thuMuc = Path.GetDirectoryName(
                Path.GetFullPath(duongDanHtml));

            Directory.CreateDirectory(thuMuc);

            XslCompiledTransform transform =
                new XslCompiledTransform();

            XmlReaderSettings settings =
                new XmlReaderSettings();

            settings.DtdProcessing =
                DtdProcessing.Prohibit;

            settings.XmlResolver = null;

            using (XmlReader xsltReader =
                XmlReader.Create(
                    duongDanXslt, settings))
            {
                transform.Load(
                    xsltReader,
                    XsltSettings.Default,
                    null);
            }

            using (XmlReader xmlReader =
                XmlReader.Create(
                    duongDanXml, settings))
            using (XmlWriter writer =
                XmlWriter.Create(
                    duongDanHtml,
                    transform.OutputSettings))
            {
                transform.Transform(
                    xmlReader, writer);
            }

            return duongDanHtml;
        }
    }
}
