using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
namespace DishDash
{
    public partial class Contact : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void BtnMesajGönder_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("insert into Tbl_Messages (MessageFullName,MessageTitle,MessageMail,MessageText) values (@p1,@p2,@p3,@p4)", connsqlclass.connection());
            cmd.Parameters.AddWithValue("@p1", MessageFullname.Text);
            cmd.Parameters.AddWithValue("@p2", MessageTitle.Text);
            cmd.Parameters.AddWithValue("@p3", MessageMail.Text);
            cmd.Parameters.AddWithValue("@p4", MessageText.Text);
            cmd.ExecuteNonQuery();
            connsqlclass.connection().Close();
            Response.Write("<script>alert('Your message has been sent successfully!');</script>"); ;

        }
    }
}