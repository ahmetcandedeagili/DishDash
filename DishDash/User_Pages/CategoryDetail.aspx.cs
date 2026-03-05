using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
namespace DishDash
{
    public partial class CategoryDetail : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        String categoryid = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            categoryid = Request.QueryString["CategoryID"];
            SqlCommand cmd = new SqlCommand("select * from Tbl_Meals where CategoryID=@p1", connsqlclass.connection());
            cmd.Parameters.AddWithValue("@p1", categoryid);
            SqlDataReader dr = cmd.ExecuteReader();
            DataList2.DataSource = dr;
            DataList2.DataBind();


        }
    }
}