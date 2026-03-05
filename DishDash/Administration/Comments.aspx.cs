using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class Comments : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            
            string action = Request.QueryString["action"];
            string id = Request.QueryString["CommentID"];

            
            if (action == "delete" && !string.IsNullOrEmpty(id))
            {
                SqlCommand cmdDelete = new SqlCommand("DELETE FROM Tbl_Comments WHERE CommentID=@p1", connsqlclass.connection());
                cmdDelete.Parameters.AddWithValue("@p1", id);
                cmdDelete.ExecuteNonQuery();
                connsqlclass.connection().Close();

                Response.Redirect("Comments.aspx");
            }

            if (!IsPostBack)
            {
                PanelApproved.Visible = false;
                PanelPending.Visible = false;
            }

            LoadComments();
        }

        private void LoadComments()
        {
            SqlCommand cmdApproved = new SqlCommand("SELECT * FROM Tbl_Comments WHERE CommentIsApproved = 1", connsqlclass.connection());
            SqlDataReader dr1 = cmdApproved.ExecuteReader();
            dlApproved.DataSource = dr1;
            dlApproved.DataBind();
            dr1.Close();
            connsqlclass.connection().Close();

            SqlCommand cmdPending = new SqlCommand("SELECT * FROM Tbl_Comments WHERE CommentIsApproved = 0", connsqlclass.connection());
            SqlDataReader dr2 = cmdPending.ExecuteReader();
            dlPending.DataSource = dr2;
            dlPending.DataBind();
            dr2.Close();
            connsqlclass.connection().Close();
        }

        // TOGGLE PANEL EVENTS
        protected void btnShowApproved_Click(object sender, EventArgs e) { PanelApproved.Visible = true; }
        protected void btnHideApproved_Click(object sender, EventArgs e) { PanelApproved.Visible = false; }
        protected void btnShowPending_Click(object sender, EventArgs e) { PanelPending.Visible = true; }
        protected void btnHidePending_Click(object sender, EventArgs e) { PanelPending.Visible = false; }
    }
}