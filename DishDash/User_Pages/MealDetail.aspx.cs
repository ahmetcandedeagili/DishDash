using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class MealDetail : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string mealId = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            mealId = Request.QueryString["MealID"];

            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(mealId))
                {
                    LoadMealName();
                    LoadComments();
                }
            }
        }

        private void LoadMealName()
        {
            SqlConnection conn = connsqlclass.connection();
            SqlCommand cmd = new SqlCommand("SELECT MealName FROM Tbl_Meals WHERE MealID=@p1", conn);
            cmd.Parameters.AddWithValue("@p1", mealId);
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                Label3.Text = dr[0].ToString();
            }
            dr.Close();
            conn.Close();
        }

        private void LoadComments()
        {
            SqlConnection conn = connsqlclass.connection();
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Comments WHERE MealID=@p1 AND CommentIsApproved=1", conn);
            cmd.Parameters.AddWithValue("@p1", mealId);
            SqlDataReader dr = cmd.ExecuteReader();

            DataList2.DataSource = dr;
            DataList2.DataBind();

            dr.Close();
            conn.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(TextBox1.Text) || string.IsNullOrEmpty(TextBox3.Text))
            {
                Response.Write("<script>alert('Please fill in all required fields!');</script>");
                return;
            }

            SqlConnection conn = connsqlclass.connection();
            SqlCommand cmd = new SqlCommand("INSERT INTO Tbl_Comments (CommentFullName, CommentMail, CommentText, MealID) VALUES (@p1, @p2, @p3, @p4)", conn);

            cmd.Parameters.AddWithValue("@p1", TextBox1.Text);
            cmd.Parameters.AddWithValue("@p2", TextBox2.Text);
            cmd.Parameters.AddWithValue("@p3", TextBox3.Text);
            cmd.Parameters.AddWithValue("@p4", mealId);

            cmd.ExecuteNonQuery();
            conn.Close();

            Response.Write("<script>alert('Your comment has been received and is awaiting approval!');</script>");

            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
        }
    }
}