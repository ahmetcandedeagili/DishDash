using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace DishDash
{
    public partial class SuggestRecipe : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Sayfa ilk defa yükleniyorsa kategorileri çek (PostBack kontrolü çok önemlidir)
            if (!IsPostBack)
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Categories", connsqlclass.connection());
                SqlDataReader dr = cmd.ExecuteReader();

                DdlCategories.DataTextField = "CategoryName";
                DdlCategories.DataValueField = "CategoryID"; // Veritabanına bu ID'yi kaydedeceğiz
                DdlCategories.DataSource = dr;
                DdlCategories.DataBind();

                dr.Close();
                connsqlclass.connection().Close();
            }
        }

        protected void BtnSuggestRecipe_Click(object sender, EventArgs e)
        {
            SqlConnection connection = connsqlclass.connection();

            // INSERT sorgusuna CategoryID (@p7) eklendi. MessageIsApproved zaten veritabanında default 0.
            SqlCommand cmd = new SqlCommand("INSERT INTO Tbl_SuggestionRecipe (SuggestionName, SuggestionIngredients, SuggestionInstructions, SuggestionPictures, SuggestionOwner, SuggestionOwnerMail, CategoryID) VALUES (@p1, @p2, @p3, @p4, @p5, @p6, @p7)", connection);

            cmd.Parameters.AddWithValue("@p1", TxtRecipeName.Text);
            cmd.Parameters.AddWithValue("@p2", TxtIngredients.Text);
            cmd.Parameters.AddWithValue("@p3", TxtInstructions.Text);
            cmd.Parameters.AddWithValue("@p4", FuRecipeImage.FileName);
            cmd.Parameters.AddWithValue("@p5", TxtAuthor.Text);
            cmd.Parameters.AddWithValue("@p6", TxtEmail.Text);
            cmd.Parameters.AddWithValue("@p7", DdlCategories.SelectedValue); // Seçilen kategorinin ID'si

            cmd.ExecuteNonQuery();
            connection.Close();

            Response.Write("<script>alert('Your recipe has been successfully submitted! Thank you.');</script>");

            ClearForm();
        }

        private void ClearForm()
        {
            TxtRecipeName.Text = "";
            TxtIngredients.Text = "";
            TxtInstructions.Text = "";
            TxtAuthor.Text = "";
            TxtEmail.Text = "";
            DdlCategories.SelectedIndex = 0; // Dropdown'ı ilk sıfırla
        }
    }
}