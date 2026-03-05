using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace DishDash
{
    public partial class Meals : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string action = "";
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["id"];
            action = Request.QueryString["action"];

            if (!IsPostBack)
            {
                PanelList.Visible = false;
                PanelAdd.Visible = false;
                LoadCategories();
            }

            if (action == "delete" && !string.IsNullOrEmpty(id))
            {
                SqlConnection conn = connsqlclass.connection();

        
                SqlCommand cmdSelect = new SqlCommand("SELECT MealImage FROM Tbl_Meals WHERE MealID=@p1", conn);
                cmdSelect.Parameters.AddWithValue("@p1", id);
                SqlDataReader dr = cmdSelect.ExecuteReader();

                string imagePathToDelete = "";
                if (dr.Read())
                {
                    imagePathToDelete = dr["MealImage"].ToString();
                }
                dr.Close();

                if (!string.IsNullOrEmpty(imagePathToDelete) && !imagePathToDelete.Contains("default-meal.png"))
                {
                    string physicalPath = Server.MapPath(imagePathToDelete);
                    if (File.Exists(physicalPath))
                    {
                        File.Delete(physicalPath);
                    }
                }

                SqlCommand cmdDelete = new SqlCommand("DELETE FROM Tbl_Meals WHERE MealID=@p1", conn);
                cmdDelete.Parameters.AddWithValue("@p1", id);
                cmdDelete.ExecuteNonQuery();

                conn.Close();

                Response.Redirect("Meals.aspx");
            }

            LoadMeals();
        }

        private void LoadCategories()
        {
            SqlConnection conn = connsqlclass.connection(); 
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Categories", conn);
            SqlDataReader dr = cmd.ExecuteReader();

            ddlCategories.DataTextField = "CategoryName";
            ddlCategories.DataValueField = "CategoryID";
            ddlCategories.DataSource = dr;
            ddlCategories.DataBind();

            dr.Close();
            conn.Close(); 
        }

        private void LoadMeals()
        {
            SqlConnection conn = connsqlclass.connection(); 
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Meals", conn);
            SqlDataReader dr = cmd.ExecuteReader();

            dlMeals.DataSource = dr;
            dlMeals.DataBind();

            dr.Close();
            conn.Close(); 
        }

        //Toggle Buttons
        protected void btnShowList_Click(object sender, EventArgs e) { PanelList.Visible = true; }
        protected void btnHideList_Click(object sender, EventArgs e) { PanelList.Visible = false; }
        protected void btnShowAdd_Click(object sender, EventArgs e) { PanelAdd.Visible = true; }
        protected void btnHideAdd_Click(object sender, EventArgs e) { PanelAdd.Visible = false; }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string imagePath = "~/images/default-meal.jpeg";

            if (FuMealImage.HasFile)
            {
                string extension = Path.GetExtension(FuMealImage.FileName).ToLower();
                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp" };

                if (Array.Exists(allowedExtensions, ext => ext == extension))
                {
                    if (FuMealImage.PostedFile.ContentLength <= 2097152) // Maximum 2MB
                    {
                        string newFileName = Guid.NewGuid().ToString() + extension;
                        string physicalPath = Server.MapPath("~/images/" + newFileName);

                        FuMealImage.SaveAs(physicalPath);
                        imagePath = "~/images/" + newFileName;
                    }
                    else
                    {
                        Response.Write("<script>alert('Error: Image size cannot exceed 2MB!');</script>");
                        return;
                    }
                }
                else
                {
                    Response.Write("<script>alert('Error: Only JPG, PNG, or WEBP formats are allowed!');</script>");
                    return;
                }
            }

            SqlConnection conn = connsqlclass.connection();
            SqlCommand cmd = new SqlCommand("INSERT INTO Tbl_Meals (MealName, MealIngredients, MealInstructions, CategoryID, MealImage) VALUES (@p1, @p2, @p3, @p4, @p5)", conn);

            cmd.Parameters.AddWithValue("@p1", txtMealName.Text);
            cmd.Parameters.AddWithValue("@p2", txtIngredients.Text);
            cmd.Parameters.AddWithValue("@p3", txtIngredients.Text);
            cmd.Parameters.AddWithValue("@p4", ddlCategories.SelectedValue);
            cmd.Parameters.AddWithValue("@p5", imagePath);

            cmd.ExecuteNonQuery();
            conn.Close();

            LoadMeals();

            Response.Write("<script>alert('Meal added successfully!');</script>");
        }
    }
}