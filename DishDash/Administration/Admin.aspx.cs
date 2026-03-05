using System;
using System.Data.SqlClient;

namespace DishDash
{
    public partial class Admin1 : System.Web.UI.Page
    {
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStatistics();
            }
        }

        private void LoadDashboardStatistics()
        {
            SqlConnection conn = connsqlclass.connection();

            try
            {
                string query = @"
                    SELECT 
                        (SELECT COUNT(*) FROM Tbl_Meals) AS TotalMeals,
                        (SELECT COUNT(*) FROM Tbl_Messages WHERE MessageIsRead = 0) AS UnreadMessages,
                        (SELECT COUNT(*) FROM Tbl_Comments WHERE CommentIsApproved = 0) AS PendingComments,
                        (SELECT COUNT(*) FROM Tbl_SuggestionRecipe WHERE SuggestionIsApproved = 0) AS PendingSuggestions";

                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblTotalMeals.Text = dr["TotalMeals"].ToString();
                    lblUnreadMessages.Text = dr["UnreadMessages"].ToString();
                    lblPendingComments.Text = dr["PendingComments"].ToString();
                    lblPendingSuggestions.Text = dr["PendingSuggestions"].ToString();
                }
                dr.Close();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Dashboard Error: " + ex.Message.Replace("'", "") + "');</script>");
            }
            finally
            {
                conn.Close();
            }
        }
    }
}