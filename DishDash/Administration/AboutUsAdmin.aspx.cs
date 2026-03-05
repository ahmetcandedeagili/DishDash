using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class AboutUsAdmin : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAboutContent();
            }
        }

        private void LoadAboutContent()
        {
            // Veritabanındaki Hakkımızda metnini çekiyoruz
            SqlCommand cmd = new SqlCommand("SELECT AboutUsText FROM Tbl_AboutUs", connsqlclass.connection());
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                txtAboutUs.Text = dr["AboutUsText"].ToString();
            }
            dr.Close();
            connsqlclass.connection().Close();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            // Metni güncelliyoruz (Tabloda tek satır olduğu için WHERE koşuluna gerek olmayabilir ama güvenli olsun diye eklenebilir)
            SqlCommand cmdUpdate = new SqlCommand("UPDATE Tbl_AboutUs SET AboutUsText = @p1", connsqlclass.connection());
            cmdUpdate.Parameters.AddWithValue("@p1", txtAboutUs.Text.Trim());

            cmdUpdate.ExecuteNonQuery();
            connsqlclass.connection().Close();

            // Kullanıcıya başarı mesajı gönder
            Response.Write("<script>alert('About Us content has been successfully updated!');</script>");
        }
    }
}