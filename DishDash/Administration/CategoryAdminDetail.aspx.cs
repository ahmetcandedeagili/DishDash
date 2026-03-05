using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class CategoryAdminDetail : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["CategoryID"];

            if (Page.IsPostBack == false)
            {
                if (!string.IsNullOrEmpty(id))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Categories WHERE CategoryID=@p1", connsqlclass.connection());
                    cmd.Parameters.AddWithValue("@p1", id);
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        txtCategoryName.Text = dr["CategoryName"].ToString();
                    }
                    dr.Close();
                    connsqlclass.connection().Close();
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(id))
            {
                SqlCommand cmd2 = new SqlCommand("UPDATE Tbl_Categories SET CategoryName=@p1 WHERE CategoryID=@p3", connsqlclass.connection());
                cmd2.Parameters.AddWithValue("@p1", txtCategoryName.Text.Trim());
                cmd2.Parameters.AddWithValue("@p3", id);

                cmd2.ExecuteNonQuery();
                connsqlclass.connection().Close();

                Response.Write("<script>alert('Category updated successfully!'); window.location='Categories.aspx';</script>");
            }
        }
    }
}