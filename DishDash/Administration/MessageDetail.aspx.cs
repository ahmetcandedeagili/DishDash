using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class MessageDetail : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["MessageID"];

            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(id))
                {
                    SqlConnection conn = connsqlclass.connection();

                    SqlCommand cmdUpdate = new SqlCommand("UPDATE Tbl_Messages SET MessageIsRead = 1 WHERE MessageID=@p1", conn);
                    cmdUpdate.Parameters.AddWithValue("@p1", id);
                    cmdUpdate.ExecuteNonQuery();

                    
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Messages WHERE MessageID=@p1", conn);
                    cmd.Parameters.AddWithValue("@p1", id);
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        txtSender.Text = dr["MessageFullName"].ToString();
                        txtSubject.Text = dr["MessageTitle"].ToString();
                        txtMail.Text = dr["MessageMail"].ToString();
                        txtContent.Text = dr["MessageText"].ToString();
                    }

                    dr.Close();
                    conn.Close();
                }
            }
        }
    }
}