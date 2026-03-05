using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class SuggestionDetail : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["SuggestionID"];

            if (!IsPostBack)
            {
                LoadCategories();
                if (!string.IsNullOrEmpty(id))
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_SuggestionRecipe WHERE SuggestionID=@p1", connsqlclass.connection());
                    cmd.Parameters.AddWithValue("@p1", id);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        txtMealName.Text = dr["SuggestionName"].ToString();
                        txtIngredients.Text = dr["SuggestionIngredients"].ToString();
                        txtInstructions.Text = dr["SuggestionInstructions"].ToString();
                        txtOwner.Text = dr["SuggestionOwner"].ToString();
                    }
                    dr.Close();
                    connsqlclass.connection().Close();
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

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            // 1. Önerilen tarifi asıl Yemekler (Tbl_Meals) tablosuna ekle
            SqlCommand cmdAdd = new SqlCommand("INSERT INTO Tbl_Meals (MealName, MealIngredients, MealInstructions, CategoryID) VALUES (@p1, @p2, @p3, @p4)", connsqlclass.connection());
            cmdAdd.Parameters.AddWithValue("@p1", txtMealName.Text.Trim());
            cmdAdd.Parameters.AddWithValue("@p2", txtIngredients.Text.Trim());
            cmdAdd.Parameters.AddWithValue("@p3", txtInstructions.Text.Trim());
            cmdAdd.Parameters.AddWithValue("@p4", ddlCategories.SelectedValue);
            cmdAdd.ExecuteNonQuery();
            connsqlclass.connection().Close();

            // 2. Kategori sayısını 1 artır
            SqlCommand cmdUpdateCount = new SqlCommand("UPDATE Tbl_Categories SET CategoryMealCount = CategoryMealCount + 1 WHERE CategoryID=@p1", connsqlclass.connection());
            cmdUpdateCount.Parameters.AddWithValue("@p1", ddlCategories.SelectedValue);
            cmdUpdateCount.ExecuteNonQuery();
            connsqlclass.connection().Close();

            // 3. İşlem bittiğinde öneriyi listeden silebiliriz veya durumunu değiştirebiliriz
            SqlCommand cmdDelete = new SqlCommand("DELETE FROM Tbl_SuggestionRecipe WHERE SuggestionID=@p1", connsqlclass.connection());
            cmdDelete.Parameters.AddWithValue("@p1", id);
            cmdDelete.ExecuteNonQuery();
            connsqlclass.connection().Close();

            Response.Write("<script>alert('Recipe has been approved and published!'); window.location='Suggestions.aspx';</script>");
        }
        protected void btnShowDetail_Click(object sender, EventArgs e)
        {
            PanelDetail.Visible = true;
        }

        protected void btnHideDetail_Click(object sender, EventArgs e)
        {
            PanelDetail.Visible = false;
        }
    }
}