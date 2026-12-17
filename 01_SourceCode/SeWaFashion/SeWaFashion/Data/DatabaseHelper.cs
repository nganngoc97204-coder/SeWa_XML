
using System;
using Microsoft.Data.SqlClient;

namespace SeWaFashion.Data
{
    public static class DatabaseHelper
    {
        private static readonly string connectionString =
	@"Server=localhost;
              Database=QLThoiTrangSeWa;
              Integrated Security=True;
              Encrypt=True;
              TrustServerCertificate=True;
              Connect Timeout=15;";

        // Tạo đối tượng kết nối SQL Server
        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }

        // Kiểm tra kết nối cơ sở dữ liệu
        public static bool TestConnection(out string message)
        {
            try
            {
                using (SqlConnection connection = GetConnection())
                {
                    connection.Open();

                    message = "Kết nối SQL Server thành công!";
                    return true;
                }
            }
            catch (Exception ex)
            {
                message = "Lỗi kết nối: " + ex.Message;
                return false;
            }
        }
    }
}
