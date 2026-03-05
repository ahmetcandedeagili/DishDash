using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace DishDash
{
    public partial class DailyMenu : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Load data only on initial page load to improve performance
            if (!IsPostBack)
            {
                LoadDailyMeal();
            }
        }

        private void LoadDailyMeal()
        {
            SqlConnection conn = connsqlclass.connection();

            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Meals WHERE MealStatus = 1", conn);
            SqlDataReader dr = cmd.ExecuteReader();

            DataList2.DataSource = dr;
            DataList2.DataBind();

            dr.Close();
            conn.Close();
        }

        protected void DataList2_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}