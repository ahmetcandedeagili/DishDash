using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class ArrangeMeal : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string mealId;

        protected void Page_Load(object sender, EventArgs e)
        {
            // URL'den MealID parametresini alıyoruz
            mealId = Request.QueryString["MealID"];

            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(mealId))
                {
                    LoadCategories();
                    LoadMealDetails(mealId);
                }
                else
                {
                    Response.Write("<script>alert('Error: Meal ID not found!');</script>");
                }
            }
        }

        private void LoadCategories()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Categories", connsqlclass.connection());
            SqlDataReader dr = cmd.ExecuteReader();
            ddlCategories.DataTextField = "CategoryName";
            ddlCategories.DataValueField = "CategoryID";
            ddlCategories.DataSource = dr;
            ddlCategories.DataBind();
            dr.Close();
            connsqlclass.connection().Close();
        }

        private void LoadMealDetails(string id)
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Meals WHERE MealID=@p1", connsqlclass.connection());
            cmd.Parameters.AddWithValue("@p1", id);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                txtMealName.Text = dr["MealName"].ToString();
                txtIngredients.Text = dr["MealIngredients"].ToString();
                txtInstructions.Text = dr["MealInstructions"].ToString();
                ddlCategories.SelectedValue = dr["CategoryID"].ToString();
            }
            dr.Close();
            connsqlclass.connection().Close();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(mealId))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Tbl_Meals SET MealName=@p1, MealIngredients=@p2, MealInstructions=@p3, CategoryID=@p4 WHERE MealID=@p5", connsqlclass.connection());
                cmd.Parameters.AddWithValue("@p1", txtMealName.Text.Trim());
                cmd.Parameters.AddWithValue("@p2", txtIngredients.Text.Trim());
                cmd.Parameters.AddWithValue("@p3", txtInstructions.Text.Trim());
                cmd.Parameters.AddWithValue("@p4", ddlCategories.SelectedValue);
                cmd.Parameters.AddWithValue("@p5", mealId);

                cmd.ExecuteNonQuery();
                connsqlclass.connection().Close();

                Response.Write("<script>alert('Meal has been successfully updated!');</script>");
            }
        }

        protected void btnSetDaily_Click(object sender, EventArgs e)
        {
            // Önce tüm yemeklerin durumunu 0 (pasif) yapıyoruz
            SqlCommand cmdReset = new SqlCommand("UPDATE Tbl_Meals SET MealStatus = 0", connsqlclass.connection());
            cmdReset.ExecuteNonQuery();
            connsqlclass.connection().Close();

            // Seçili yemeği günün yemeği (1) yapıyoruz
            SqlCommand cmdSet = new SqlCommand("UPDATE Tbl_Meals SET MealStatus = 1 WHERE MealID = @p1", connsqlclass.connection());
            cmdSet.Parameters.AddWithValue("@p1", mealId);
            cmdSet.ExecuteNonQuery();
            connsqlclass.connection().Close();

            Response.Write("<script>alert('This meal is now the Daily Meal!');</script>");
        }
    }
}