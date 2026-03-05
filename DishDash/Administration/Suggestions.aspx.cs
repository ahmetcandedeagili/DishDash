using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class Suggestions : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PanelList.Visible = false; // Sayfa ilk açıldığında liste kapalı gelsin
            }

            LoadSuggestions();
        }

        private void LoadSuggestions()
        {
            try
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_SuggestionRecipe", connsqlclass.connection());
                SqlDataReader dr = cmd.ExecuteReader();

                dlSuggestions.DataSource = dr;
                dlSuggestions.DataBind();

                dr.Close();
                connsqlclass.connection().Close();
            }
            catch (Exception ex)
            {
               throw(ex);
            }
        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            PanelList.Visible = true;
        }

        protected void btnHide_Click(object sender, EventArgs e)
        {
            PanelList.Visible = false;
        }
    }
}