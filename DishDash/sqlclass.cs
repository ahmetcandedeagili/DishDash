using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;


namespace DishDash
{
    public class sqlclass
    {
        public SqlConnection connection(){
            SqlConnection conn = new SqlConnection(@"Data Source=.\SQLEXPRESS;Initial Catalog=dbo_DishDash;
            Integrated Security=True;Encrypt=False");
            conn.Open();
            return conn;
        }


    }
}