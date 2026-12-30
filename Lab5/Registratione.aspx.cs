using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace UserForm.Lab5
{
    public partial class Registratione : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            string email = txtEmail.Text.Trim();
            string role = rbUser.Checked ? "User" : "Admin";

            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
            const string query = "INSERT INTO dbo.users (Username, Password, Email, Type) VALUES (@Username, @Password, @Email, @Type);";

            using (SqlConnection connection = new SqlConnection(connectionString))
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Username", username);
                    command.Parameters.AddWithValue("@Password", password);
                    command.Parameters.AddWithValue("@Email", email);
                    command.Parameters.AddWithValue("@Type", role);
                    connection.Open();
                    command.ExecuteNonQuery();
                }

            lblMessage.Text = $"Registration successful! Username: {username}, Role: {role}, Email: {email}";
            RefreshBtn_Click(sender, e);

        }

        public void ValidateRole(object source, ServerValidateEventArgs args)
        {
            args.IsValid = rbUser.Checked || rbAdmin.Checked;
        }

        protected void RefreshBtn_Click(object sender, EventArgs e)
        {
            GridView1.DataBind();

        }
    }
}