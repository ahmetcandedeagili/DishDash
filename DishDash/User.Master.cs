using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace DishDash
{
    public partial class User : System.Web.UI.MasterPage 
    {   
        protected void Page_Load(object sender, EventArgs e)
        {
        sqlclass connsqlclass = new sqlclass();
        SqlConnection conn = connsqlclass.connection();
        SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Categories", conn);
        SqlDataReader dr = cmd.ExecuteReader();
        dlCategories.DataSource = dr;
        dlCategories.DataBind();
        conn.Close();
        }
    }
     
    
}