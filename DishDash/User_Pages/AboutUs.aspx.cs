using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class AboutUs : System.Web.UI.Page
    {
        // SQL bağlantı sınıfını çağırıyoruz
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Sayfa yüklendiğinde veritabanındaki metni çekiyoruz
            try
            {
                // Tablo ismi: Tbl_AboutUs, Kolon: AboutUsText
                SqlCommand cmd = new SqlCommand("SELECT AboutUsText FROM Tbl_AboutUs", connsqlclass.connection());
                SqlDataReader dr = cmd.ExecuteReader();

                dlAboutContent.DataSource = dr;
                dlAboutContent.DataBind();

                // Kaynakları serbest bırakıyoruz
                dr.Close();
                connsqlclass.connection().Close();
            }
            catch (Exception)
            {
                // Hata durumunda boş dönmesin diye loglanabilir
            }
        }
    }
}