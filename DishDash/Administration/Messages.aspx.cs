using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace DishDash
{
    public partial class Messages : System.Web.UI.Page
    {
        // Create an instance of the sqlclass to manage database connections
        sqlclass connsqlclass = new sqlclass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initially hide the message list panel
                PanelList.Visible = false; 
            }
            // Load messages from the database and bind to the DataList control
            LoadMessages();
        }

        private void LoadMessages()
        {
            try
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Messages WHERE MessageIsRead = 0", connsqlclass.connection());
                SqlDataReader dr = cmd.ExecuteReader();
                dlMessages.DataSource = dr;
                dlMessages.DataBind();
                dr.Close();
                connsqlclass.connection().Close();
            }
            catch (Exception)
            {
                // Handle exceptions (e.g., log the error, show a message to the user, etc.)
            }
        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            // Show the message list panel when the "Show Messages" button is clicked
            PanelList.Visible = true;
        }

        protected void btnHide_Click(object sender, EventArgs e)
        {
            // Hide the message list panel when the "Hide Messages" button is clicked
            PanelList.Visible = false;
        }
    }
}