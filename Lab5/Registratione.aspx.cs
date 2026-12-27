using System;
using System.Collections.Generic;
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
            if (Page.IsValid)
            {
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text;
                string role = rbUser.Checked ? "User" : "Admin";

         
                // Display success message
                lblMessage.Text = $"Registration successful! Username: {username}, Role: {role}";
                lblMessage.CssClass = "message-label success-message";


                // Clear form fields
                txtUsername.Text = "";
                txtPassword.Text = "";
                txtConfirmPassword.Text = "";
                rbUser.Checked = false;
                rbAdmin.Checked = false;
            }
        }

        public void ValidateRole(object source, ServerValidateEventArgs args)
        {
            args.IsValid = rbUser.Checked || rbAdmin.Checked;
        }
    }
}