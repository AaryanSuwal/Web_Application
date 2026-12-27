using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace UserForm.Lab5
{
    public partial class Login : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void LoginBtn_Click(object sender, EventArgs e)
        {
            string username = usernameInput.Text;
            string password = passwordInput.Text;

            string connectionString = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
            const string query = "SELECT Type FROM dbo.users WHERE Username = @Username AND Password = @Password";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Username", username);
                    command.Parameters.AddWithValue("@Password", password);

                    connection.Open();
                    object userType = command.ExecuteScalar();

                    if (userType != null)
                    {
                        Session["Username"] = username;
                        Session["UserType"] = userType.ToString();

                        LabelMessage.ForeColor = System.Drawing.Color.Green;
                        LabelMessage.Text = "Login successful!, Welcome " + username;

                        string type = userType.ToString().ToLower();

                        if (type == "admin")
                        {
                            Response.Redirect("~/Lab5/Admin.aspx");
                        }
                        else if (type == "user")
                        {
                            Response.Redirect("~/Lab5/User.aspx");
                        }
                        else { LabelMessage.Text = "Unknown user type. Please contact support."; }
                    }
                    else
                    {
                        LabelMessage.ForeColor = System.Drawing.Color.Red;
                        LabelMessage.Text = "Invalid username or password. Please try again.";
                    }
                }


            }
        }
    }
}