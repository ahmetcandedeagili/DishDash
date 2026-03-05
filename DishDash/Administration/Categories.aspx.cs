using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class Categories : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();
        string categoryId = "";
        string process = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                categoryId = Request.QueryString["CategoryID"];
                process = Request.QueryString["process"];

                // İlk açılışta panelleri gizli tutalım
                PanelList.Visible = false;
                PanelAdd.Visible = false;
            }

            // Delete logic
            if (process == "delete" && !string.IsNullOrEmpty(categoryId))
            {
                SqlCommand cmdDelete = new SqlCommand("DELETE FROM Tbl_Categories WHERE CategoryID=@p1", connsqlclass.connection());
                cmdDelete.Parameters.AddWithValue("@p1", categoryId);
                cmdDelete.ExecuteNonQuery();
                connsqlclass.connection().Close();
                Response.Redirect("Categories.aspx"); // Sayfayı yenileyerek listeyi güncelle
            }

            // Bind List
            LoadCategoryList();
        }

        private void LoadCategoryList()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Categories", connsqlclass.connection());
            SqlDataReader dr = cmd.ExecuteReader();
            dlCategories.DataSource = dr;
            dlCategories.DataBind();
            dr.Close();
            connsqlclass.connection().Close();
        }

        // TOGGLE EVENTS
        protected void btnShowList_Click(object sender, EventArgs e) { PanelList.Visible = true; }
        protected void btnHideList_Click(object sender, EventArgs e) { PanelList.Visible = false; }
        protected void btnShowAdd_Click(object sender, EventArgs e) { PanelAdd.Visible = true; }
        protected void btnHideAdd_Click(object sender, EventArgs e) { PanelAdd.Visible = false; }

        protected void btnAddCategory_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtCategoryName.Text.Trim()))
            {
                SqlCommand cmdAdd = new SqlCommand("INSERT INTO Tbl_Categories (CategoryName) VALUES (@p1)", connsqlclass.connection());
                cmdAdd.Parameters.AddWithValue("@p1", txtCategoryName.Text.Trim());
                cmdAdd.ExecuteNonQuery();
                connsqlclass.connection().Close();

                txtCategoryName.Text = ""; // Formu temizle
                LoadCategoryList(); // Listeyi güncelle
                Response.Write("<script>alert('Category added successfully!');</script>");
            }
        }
    }
}