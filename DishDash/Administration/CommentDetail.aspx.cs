using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class CommentDetail : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["CommentID"];

            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(id))
                {
                    // Yorum ve ilgili yemek adını getiren join sorgusu
                    SqlCommand cmd = new SqlCommand("SELECT CommentFullName, CommentMail, CommentText, MealName FROM Tbl_Comments INNER JOIN Tbl_Meals ON Tbl_Comments.MealID = Tbl_Meals.MealID WHERE CommentID=@p1", connsqlclass.connection());
                    cmd.Parameters.AddWithValue("@p1", id);
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        txtFullName.Text = dr["CommentFullName"].ToString();
                        txtMail.Text = dr["CommentMail"].ToString();
                        txtContent.Text = dr["CommentText"].ToString();
                        txtMeal.Text = dr["MealName"].ToString();
                    }
                    dr.Close();
                    connsqlclass.connection().Close();
                }
            }
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(id))
            {
                // Yorum içeriğini güncelle ve onay durumunu True (1) yap
                SqlCommand cmd = new SqlCommand("UPDATE Tbl_Comments SET CommentFullName=@p1,CommentMail=@p2, CommentText=@p3, CommentIsApproved=@p4 WHERE CommentID=@p5", connsqlclass.connection());
                cmd.Parameters.AddWithValue("@p1", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@p2", txtMail.Text.Trim());
                cmd.Parameters.AddWithValue("@p3", txtContent.Text.Trim());
                cmd.Parameters.AddWithValue("@p4", "True");
                cmd.Parameters.AddWithValue("@p5", id);

                cmd.ExecuteNonQuery();
                connsqlclass.connection().Close();

                Response.Write("<script>alert('Comment approved and published!'); window.location='Comments.aspx';</script>");
            }
        }
    }
}