using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace DishDash
{
    public partial class DailyMenuAdmin : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategoryMenuBuilder();
            }
        }

        private void LoadCategoryMenuBuilder()
        {
            // Ana kategorileri çekip Repeater'a bağlıyoruz
            SqlConnection conn = connsqlclass.connection();
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Categories", conn);
            SqlDataReader dr = cmd.ExecuteReader();

            rptCategories.DataSource = dr;
            rptCategories.DataBind();

            dr.Close();
            conn.Close();
        }

        protected void rptCategories_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DropDownList ddl = (DropDownList)e.Item.FindControl("ddlMeals");
                HiddenField hf = (HiddenField)e.Item.FindControl("hfCategoryID");

                SqlConnection conn = connsqlclass.connection();
                SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Meals WHERE CategoryID = @CatID", conn);
                cmd.Parameters.AddWithValue("@CatID", hf.Value);
                SqlDataReader dr = cmd.ExecuteReader();

                ddl.DataTextField = "MealName";
                ddl.DataValueField = "MealID";
                ddl.DataSource = dr;
                ddl.DataBind();

                if (ddl.Items.Count == 0)
                {
                    ddl.Items.Insert(0, new ListItem("No meals in this category", "0"));
                    ddl.Enabled = false;
                }
                dr.Close();
                conn.Close();
            }
        }

        protected void btnSaveMenu_Click(object sender, EventArgs e)
        {
            SqlConnection conn = connsqlclass.connection();

            SqlCommand cmdReset = new SqlCommand("UPDATE Tbl_Meals SET MealStatus = 0", conn);
            cmdReset.ExecuteNonQuery();

            foreach (RepeaterItem item in rptCategories.Items)
            {
                DropDownList ddl = (DropDownList)item.FindControl("ddlMeals");

                if (ddl != null && ddl.SelectedValue != "0" && !string.IsNullOrEmpty(ddl.SelectedValue))
                {
                    SqlCommand cmdUpdate = new SqlCommand("UPDATE Tbl_Meals SET MealStatus = 1 WHERE MealID = @MealID", conn);
                    cmdUpdate.Parameters.AddWithValue("@MealID", ddl.SelectedValue);
                    cmdUpdate.ExecuteNonQuery();
                }
            }

            conn.Close();
            Response.Write("<script>alert('Daily Menu has been successfully updated and published!');</script>");
        }
    }
}